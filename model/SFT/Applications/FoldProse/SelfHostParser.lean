import SFT.Applications.FoldProse.SelfHostBackend
import SFT.Applications.FoldProse.CheckerSoundness

/-!
# FoldProse Layer 12i: Self-Hosted Compiler Parser Equivalence (`SelfHostParser`)

Proves with **zero axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`)
that Stage 2 of the self-hosted FoldProse compiler (all 33 parser functions from `tok_is_word`
through `parse_program`) produces the **exact** `encProgram ast` matching `Parser.parseTokens ts = Except.ok ast`
across ALL valid token streams, and preserves the `ProgNoNul` invariant (`ToksNoNul ts → ProgNoNul ast`).
-/

namespace SFT.Applications.FoldProse.SelfHostParser

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Parser
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.CheckerSoundness
open SFT.Applications.FoldProse.CodecSoundness
open SFT.Applications.FoldProse.ProseSoundness
open SFT.Applications.FoldProse.SelfHostCompiler
open SFT.Applications.FoldProse.SelfHostCore
open SFT.Applications.FoldProse.SelfHostBackend

/-! ### 1. NUL-Free Token Streams & Preservation (`parseTokens_preserves_noNul`) -/

def TokNoNul : Token → Prop
  | .tText s => AllNonNulChars (SFT.Host.Text.chars s)
  | .tWord _ => True
  | .tCount _ => True
  | .tDot => True
  | .tComma => True
  | .tLParen => True
  | .tRParen => True
  | .tAposS => True

def ToksNoNul : List Token → Prop
  | [] => True
  | t :: rest => TokNoNul t ∧ ToksNoNul rest

private theorem toksNoNul_tail {t : Token} {rest : List Token} (h : ToksNoNul (t :: rest)) :
    ToksNoNul rest := h.2

private theorem expectWord_noNul {w : String} {ts rest : List Token}
    (hts : ToksNoNul ts) (h : expectWord w ts = Except.ok rest) : ToksNoNul rest := by
  cases ts with
  | nil => cases h
  | cons t r =>
    change (if isWordTok w t = true then Except.ok r else _) = Except.ok rest at h
    apply bool_cases_sh (isWordTok w t)
    · intro ht; rw [ht, ite_true_sh] at h; cases h; exact hts.2
    · intro hf; rw [hf, ite_false_sh] at h; cases h

private theorem expectDot_noNul {ts rest : List Token}
    (hts : ToksNoNul ts) (h : expectDot ts = Except.ok rest) : ToksNoNul rest := by
  cases ts with
  | nil => cases h
  | cons t r =>
    cases t with
    | tDot => cases h; exact hts.2
    | tWord _ => cases h | tCount _ => cases h | tText _ => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem expectRParen_noNul {ts rest : List Token}
    (hts : ToksNoNul ts) (h : expectRParen ts = Except.ok rest) : ToksNoNul rest := by
  cases ts with
  | nil => cases h
  | cons t r =>
    cases t with
    | tRParen => cases h; exact hts.2
    | tWord _ => cases h | tCount _ => cases h | tText _ => cases h
    | tDot => cases h | tComma => cases h | tLParen => cases h | tAposS => cases h

private theorem expectIdent_noNul {ts rest : List Token} {s : String}
    (hts : ToksNoNul ts) (h : expectIdent ts = Except.ok (s, rest)) : ToksNoNul rest := by
  cases ts with
  | nil => cases h
  | cons t r =>
    cases t with
    | tWord _ => cases h; exact hts.2
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem expectCountTok_noNul {ts rest : List Token} {c : Count}
    (hts : ToksNoNul ts) (h : expectCountTok ts = Except.ok (c, rest)) : ToksNoNul rest := by
  cases ts with
  | nil => cases h
  | cons t r =>
    cases t with
    | tCount _ => cases h; exact hts.2
    | tWord _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem prod_eta {α β : Type} : ∀ (p : α × β), p = (p.1, p.2)
  | (_, _) => rfl

private theorem strEq_eq_true_iff (a b : String) : strEq a b = true ↔ a = b :=
  ⟨strEq_eq, fun h => by cases h; exact strEq_refl_val a⟩

private theorem evStmts_single_next {env io s env1 io1} (h : EvStmt env io s (.next env1 io1)) :
    EvStmts env io [s] (.next env1 io1) :=
  evStmts_cons_next h (evStmts_nil env1 io1)

private theorem envTrim_eq_len {n : Nat} {e : Env} (h : e.length = n) : envTrim n e = e := by
  rw [← h]; exact envTrim_same e

private theorem envTrim_cons_len {n : Nat} {x : String × SFTVal} {e : Env} (h : e.length = n) :
    envTrim n (x :: e) = e := by
  rw [← h]; exact envTrim_cons e x

private theorem envTrim_prefix_len {n : Nat} (pre : Env) {e : Env} (h : e.length = n) :
    envTrim n (pre ++ e) = e := by
  rw [← h]; exact envTrim_prefix pre e

private theorem envTrim_0 {n : Nat} {e : Env} (h : e.length = n) : envTrim n e = e :=
  envTrim_eq_len h
private theorem envTrim_0c {n : Nat} {a} {e : Env} (h : (a :: e).length = n) : envTrim n (a :: e) = a :: e :=
  envTrim_eq_len h
private theorem envTrim_1 {n : Nat} {a} {e : Env} (h : e.length = n) : envTrim n (a :: e) = e :=
  envTrim_cons_len h
private theorem envTrim_2 {n : Nat} {a b} {e : Env} (h : e.length = n) : envTrim n (a :: b :: e) = e :=
  envTrim_prefix_len [a, b] h
private theorem envTrim_3 {n : Nat} {a b c} {e : Env} (h : e.length = n) : envTrim n (a :: b :: c :: e) = e :=
  envTrim_prefix_len [a, b, c] h
private theorem envTrim_4 {n : Nat} {a b c d} {e : Env} (h : e.length = n) : envTrim n (a :: b :: c :: d :: e) = e :=
  envTrim_prefix_len [a, b, c, d] h
private theorem envTrim_5 {n : Nat} {a b c d f} {e : Env} (h : e.length = n) : envTrim n (a :: b :: c :: d :: f :: e) = e :=
  envTrim_prefix_len [a, b, c, d, f] h
private theorem envTrim_6 {n : Nat} {a b c d f g} {e : Env} (h : e.length = n) : envTrim n (a :: b :: c :: d :: f :: g :: e) = e :=
  envTrim_prefix_len [a, b, c, d, f, g] h

private theorem evStmt_check_next_eq {env io sc cn vn pay arms io1 binders body env1 env2 envOut io2}
    (hsc : EvExpr env io sc (.vChoice cn vn pay) io1)
    (hlk : lookupArm arms vn = some (binders, body))
    (hbm : envBindMany env binders pay = Except.ok env1)
    (hb : EvStmts env1 io1 body (.next env2 io2))
    (htrim : envTrim env.length env2 = envOut) :
    EvStmt env io (.sCheck sc arms) (.next envOut io2) := by
  rw [← htrim]; exact evStmt_check_next hsc hlk hbm hb

private theorem evStmt_if_false_trim {env io c tb eb io1 env2 envOut io2}
    (hc : EvExpr env io c (.vBool false) io1)
    (he : EvStmts env io1 eb (.next env2 io2))
    (htrim : envTrim env.length env2 = envOut) :
    EvStmt env io (.sIf c tb eb) (.next envOut io2) := by
  rw [← htrim]; exact evStmt_if_false_next hc he

private theorem evStmt_if_true_trim {env io c tb eb io1 env2 envOut io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.next env2 io2))
    (htrim : envTrim env.length env2 = envOut) :
    EvStmt env io (.sIf c tb eb) (.next envOut io2) := by
  rw [← htrim]; exact evStmt_if_true_next hc ht

private theorem parseTypeAux_noNul (fuel : Nat) :
    ∀ {ts rest : List Token} {ty : FType}, ToksNoNul ts → parseTypeAux fuel ts = Except.ok (ty, rest) → ToksNoNul rest := by
  induction fuel with
  | zero => intro _ _ _ _ h; cases h
  | succ f ih =>
    intro ts rest ty hts h
    cases ts with
    | nil => cases h
    | cons t r =>
      cases t with
      | tCount _ => cases h | tText _ => cases h | tDot => cases h
      | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
      | tWord s =>
        change (if strEq s "Count" = true then Except.ok (.tCount, r)
          else if strEq s "Part" = true then Except.ok (.tPart, r)
          else if strEq s "Ratio" = true then Except.ok (.tRatio, r)
          else if strEq s "Scalar" = true then Except.ok (.tScalar, r)
          else if strEq s "Bool" = true then Except.ok (.tBool, r)
          else if strEq s "Text" = true then Except.ok (.tText, r)
          else if strEq s "List" = true then
            match expectWord "of" r with | Except.error e => Except.error e | Except.ok r1 => match parseTypeAux f r1 with | Except.error e => Except.error e | Except.ok (inner, r2) => Except.ok (.tList inner, r2)
          else Except.ok (.tRecord s, r)) = Except.ok (ty, rest) at h
        apply bool_cases_sh (strEq s "Count")
        · intro h1; rw [h1, ite_true_sh] at h; cases h; exact hts.2
        · intro h1; rw [h1, ite_false_sh] at h
          apply bool_cases_sh (strEq s "Part")
          · intro h2; rw [h2, ite_true_sh] at h; cases h; exact hts.2
          · intro h2; rw [h2, ite_false_sh] at h
            apply bool_cases_sh (strEq s "Ratio")
            · intro h3; rw [h3, ite_true_sh] at h; cases h; exact hts.2
            · intro h3; rw [h3, ite_false_sh] at h
              apply bool_cases_sh (strEq s "Scalar")
              · intro h4; rw [h4, ite_true_sh] at h; cases h; exact hts.2
              · intro h4; rw [h4, ite_false_sh] at h
                apply bool_cases_sh (strEq s "Bool")
                · intro h5; rw [h5, ite_true_sh] at h; cases h; exact hts.2
                · intro h5; rw [h5, ite_false_sh] at h
                  apply bool_cases_sh (strEq s "Text")
                  · intro h6; rw [h6, ite_true_sh] at h; cases h; exact hts.2
                  · intro h6; rw [h6, ite_false_sh] at h
                    apply bool_cases_sh (strEq s "List")
                    · intro h7; rw [h7, ite_true_sh] at h
                      cases hof : expectWord "of" r with | error _ => rw [hof] at h; cases h | ok r1 =>
                        rw [hof] at h; (try dsimp only at h); (try dsimp only at h)
                        cases hi : parseTypeAux f r1 with | error _ => rw [hi] at h; cases h | ok p =>
                          rw [hi, prod_eta p] at h; cases h; exact ih (expectWord_noNul hts.2 hof) hi
                    · intro h7; rw [h7, ite_false_sh] at h; cases h; exact hts.2

private theorem exprListNoNul_append : ∀ {a b : List Expr}, ExprListNoNul a → ExprListNoNul b → ExprListNoNul (a ++ b)
  | [], _, _, hb => hb
  | _ :: _, _, ha, hb => ⟨ha.1, exprListNoNul_append ha.2 hb⟩

private theorem exprListNoNul_reverse : ∀ {xs : List Expr}, ExprListNoNul xs → ExprListNoNul xs.reverse
  | [], _ => trivial
  | x :: xs, h => by rw [list_reverse_cons]; exact exprListNoNul_append (exprListNoNul_reverse h.2) ⟨h.1, trivial⟩

private theorem fieldExprsNoNul_append : ∀ {a b : List (String × Expr)}, FieldExprsNoNul a → FieldExprsNoNul b → FieldExprsNoNul (a ++ b)
  | [], _, _, hb => hb
  | (_, _) :: _, _, ha, hb => ⟨ha.1, fieldExprsNoNul_append ha.2 hb⟩

private theorem fieldExprsNoNul_reverse : ∀ {xs : List (String × Expr)}, FieldExprsNoNul xs → FieldExprsNoNul xs.reverse
  | [], _ => trivial
  | (k, e) :: xs, h => by rw [list_reverse_cons]; exact fieldExprsNoNul_append (fieldExprsNoNul_reverse h.2) ⟨h.1, trivial⟩

private theorem stmtsNoNul_append : ∀ {a b : List Stmt}, StmtsNoNul a → StmtsNoNul b → StmtsNoNul (a ++ b)
  | [], _, _, hb => hb
  | _ :: _, _, ha, hb => ⟨ha.1, stmtsNoNul_append ha.2 hb⟩

private theorem stmtsNoNul_reverse : ∀ {xs : List Stmt}, StmtsNoNul xs → StmtsNoNul xs.reverse
  | [], _ => trivial
  | x :: xs, h => by rw [list_reverse_cons]; exact stmtsNoNul_append (stmtsNoNul_reverse h.2) ⟨h.1, trivial⟩

private theorem checkArmsNoNul_append : ∀ {a b : List (String × List String × List Stmt)},
    CheckArmsNoNul a → CheckArmsNoNul b → CheckArmsNoNul (a ++ b)
  | [], _, _, hb => hb
  | (_, _, _) :: _, _, ha, hb => ⟨ha.1, checkArmsNoNul_append ha.2 hb⟩

private theorem checkArmsNoNul_reverse : ∀ {xs : List (String × List String × List Stmt)},
    CheckArmsNoNul xs → CheckArmsNoNul xs.reverse
  | [], _ => trivial
  | (_, _, _) :: xs, h => by rw [list_reverse_cons]; exact checkArmsNoNul_append (checkArmsNoNul_reverse h.2) ⟨h.1, trivial⟩

private theorem fnsNoNul_append : ∀ {a b : List FnDef}, FnsNoNul a → FnsNoNul b → FnsNoNul (a ++ b)
  | [], _, _, hb => hb
  | _ :: _, _, ha, hb => ⟨ha.1, fnsNoNul_append ha.2 hb⟩

private theorem fnsNoNul_reverse : ∀ {xs : List FnDef}, FnsNoNul xs → FnsNoNul xs.reverse
  | [], _ => trivial
  | x :: xs, h => by rw [list_reverse_cons]; exact fnsNoNul_append (fnsNoNul_reverse h.2) ⟨h.1, trivial⟩

private theorem parseMulOp_noNul {ts r : List Token} {op : BinOp}
    (hts : ToksNoNul ts) (h : parseMulOp? ts = some (op, r)) : ToksNoNul r := by
  cases ts with
  | nil => cases h
  | cons t rest =>
    cases t with
    | tWord s =>
      change (if strEq s "times" = true then some (.bMul, rest) else if strEq s "divided_by" = true then some (.bDiv, rest) else if strEq s "quotient_by" = true then some (.bQuo, rest) else if strEq s "held_remainder_by" = true then some (.bHeldRem, rest) else none) = some (op, r) at h
      apply bool_cases_sh (strEq s "times"); · intro h1; rw [h1, ite_true_sh] at h; cases h; exact hts.2
      intro h1; rw [h1, ite_false_sh] at h
      apply bool_cases_sh (strEq s "divided_by"); · intro h2; rw [h2, ite_true_sh] at h; cases h; exact hts.2
      intro h2; rw [h2, ite_false_sh] at h
      apply bool_cases_sh (strEq s "quotient_by"); · intro h3; rw [h3, ite_true_sh] at h; cases h; exact hts.2
      intro h3; rw [h3, ite_false_sh] at h
      apply bool_cases_sh (strEq s "held_remainder_by"); · intro h4; rw [h4, ite_true_sh] at h; cases h; exact hts.2
      intro h4; rw [h4, ite_false_sh] at h; cases h
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem parseAddOp_noNul {ts r : List Token} {op : BinOp}
    (hts : ToksNoNul ts) (h : parseAddOp? ts = some (op, r)) : ToksNoNul r := by
  cases ts with
  | nil => cases h
  | cons t rest =>
    cases t with
    | tWord s =>
      change (if strEq s "plus" = true then some (.bAdd, rest) else if strEq s "minus" = true then some (.bSub, rest) else if strEq s "joined_with" = true then some (.bJoin, rest) else none) = some (op, r) at h
      apply bool_cases_sh (strEq s "plus"); · intro h1; rw [h1, ite_true_sh] at h; cases h; exact hts.2
      intro h1; rw [h1, ite_false_sh] at h
      apply bool_cases_sh (strEq s "minus"); · intro h2; rw [h2, ite_true_sh] at h; cases h; exact hts.2
      intro h2; rw [h2, ite_false_sh] at h
      apply bool_cases_sh (strEq s "joined_with"); · intro h3; rw [h3, ite_true_sh] at h; cases h; exact hts.2
      intro h3; rw [h3, ite_false_sh] at h; cases h
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem parseCmpOp_noNul {ts r : List Token} {op : BinOp}
    (hts : ToksNoNul ts) (h : parseCmpOp? ts = some (op, r)) : ToksNoNul r := by
  cases ts with
  | nil => cases h
  | cons t rest =>
    cases t with
    | tWord s =>
      change (if strEq s "equals" = true then some (.bEq, rest) else if strEq s "differs_from" = true then some (.bNeq, rest) else if strEq s "is_below" = true then some (.bLt, rest) else if strEq s "is_above" = true then some (.bGt, rest) else if strEq s "is_at_most" = true then some (.bLe, rest) else if strEq s "is_at_least" = true then some (.bGe, rest) else if strEq s "is_multiple_of" = true then some (.bIsMultiple, rest) else none) = some (op, r) at h
      apply bool_cases_sh (strEq s "equals"); · intro h1; rw [h1, ite_true_sh] at h; cases h; exact hts.2
      intro h1; rw [h1, ite_false_sh] at h
      apply bool_cases_sh (strEq s "differs_from"); · intro h2; rw [h2, ite_true_sh] at h; cases h; exact hts.2
      intro h2; rw [h2, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_below"); · intro h3; rw [h3, ite_true_sh] at h; cases h; exact hts.2
      intro h3; rw [h3, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_above"); · intro h4; rw [h4, ite_true_sh] at h; cases h; exact hts.2
      intro h4; rw [h4, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_at_most"); · intro h5; rw [h5, ite_true_sh] at h; cases h; exact hts.2
      intro h5; rw [h5, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_at_least"); · intro h6; rw [h6, ite_true_sh] at h; cases h; exact hts.2
      intro h6; rw [h6, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_multiple_of"); · intro h7; rw [h7, ite_true_sh] at h; cases h; exact hts.2
      intro h7; rw [h7, ite_false_sh] at h; cases h
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private def ExprNoNulProp (fuel : Nat) : Prop :=
  (∀ ts e r, ToksNoNul ts → parseExprAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parseOrAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ lhs ts e r, ExprNoNul lhs → ToksNoNul ts → parseOrTail fuel lhs ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parseAndAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ lhs ts e r, ExprNoNul lhs → ToksNoNul ts → parseAndTail fuel lhs ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parseCmpAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parseAddAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ lhs ts e r, ExprNoNul lhs → ToksNoNul ts → parseAddTail fuel lhs ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parseMulAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ lhs ts e r, ExprNoNul lhs → ToksNoNul ts → parseMulTail fuel lhs ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parseUnaryAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parsePostfixAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ base ts e r, ExprNoNul base → ToksNoNul ts → parsePostfixTail fuel base ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts e r, ToksNoNul ts → parseAtomAux fuel ts = Except.ok (e, r) → ExprNoNul e ∧ ToksNoNul r) ∧
  (∀ ts acc es r, ToksNoNul ts → ExprListNoNul acc → parseAndExprList fuel ts acc = Except.ok (es, r) → ExprListNoNul es ∧ ToksNoNul r) ∧
  (∀ ts acc fs r, ToksNoNul ts → FieldExprsNoNul acc → parseRecordArgs fuel ts acc = Except.ok (fs, r) → FieldExprsNoNul fs ∧ ToksNoNul r)

private theorem parseExpr_noNul_mutual (fuel : Nat) : ExprNoNulProp fuel := by
  induction fuel with
  | zero =>
    refine ⟨fun _ _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h), fun _ _ _ _ _ _ h => (by cases h),
      fun _ _ _ _ h => (by cases h), fun _ _ _ _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h),
      fun _ _ _ _ h => (by cases h), fun _ _ _ _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h),
      fun _ _ _ _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h),
      fun _ _ _ _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h), fun _ _ _ _ _ _ h => (by cases h),
      fun _ _ _ _ _ _ h => (by cases h)⟩
  | succ f ih =>
    rcases ih with ⟨ihE, ihOr, ihOrT, ihAnd, ihAndT, ihCmp, ihAdd, ihAddT, ihMul, ihMulT, ihUn, ihPost, ihPostT, ihAtom, ihAndL, ihRec⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro ts e r hts h; exact ihOr ts e r hts h
    · intro ts e r hts h
      change (match parseAndAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseOrTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseAndAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hl, hr⟩ := ihAnd ts p.1 p.2 hts h1; exact ihOrT p.1 p.2 e r hl hr h
    · intro lhs ts e r hl hts h
      cases ts with
      | nil => cases h; exact ⟨hl, trivial⟩
      | cons t r1 =>
        cases t with
        | tCount _ => cases h; exact ⟨hl, hts⟩ | tText _ => cases h; exact ⟨hl, hts⟩
        | tDot => cases h; exact ⟨hl, hts⟩ | tComma => cases h; exact ⟨hl, hts⟩
        | tLParen => cases h; exact ⟨hl, hts⟩ | tRParen => cases h; exact ⟨hl, hts⟩ | tAposS => cases h; exact ⟨hl, hts⟩
        | tWord s =>
          change (if strEq s "or_else" = true then match parseAndAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseOrTail f (.eBin .bOr lhs rhs) r2 else Except.ok (lhs, .tWord s :: r1)) = Except.ok (e, r) at h
          apply bool_cases_sh (strEq s "or_else")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseAndAux f r1 with | error _ => rw [h1] at h; cases h | ok p =>
              rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hrhs, hr2⟩ := ihAnd r1 p.1 p.2 hts.2 h1
              exact ihOrT (.eBin .bOr lhs p.1) p.2 e r ⟨hl, hrhs⟩ hr2 h
          · intro hf; rw [hf, ite_false_sh] at h; cases h; exact ⟨hl, hts⟩
    · intro ts e r hts h
      change (match parseCmpAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseAndTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseCmpAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hl, hr⟩ := ihCmp ts p.1 p.2 hts h1; exact ihAndT p.1 p.2 e r hl hr h
    · intro lhs ts e r hl hts h
      cases ts with
      | nil => cases h; exact ⟨hl, trivial⟩
      | cons t r1 =>
        cases t with
        | tCount _ => cases h; exact ⟨hl, hts⟩ | tText _ => cases h; exact ⟨hl, hts⟩
        | tDot => cases h; exact ⟨hl, hts⟩ | tComma => cases h; exact ⟨hl, hts⟩
        | tLParen => cases h; exact ⟨hl, hts⟩ | tRParen => cases h; exact ⟨hl, hts⟩ | tAposS => cases h; exact ⟨hl, hts⟩
        | tWord s =>
          change (if strEq s "and_also" = true then match parseCmpAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseAndTail f (.eBin .bAnd lhs rhs) r2 else Except.ok (lhs, .tWord s :: r1)) = Except.ok (e, r) at h
          apply bool_cases_sh (strEq s "and_also")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseCmpAux f r1 with | error _ => rw [h1] at h; cases h | ok p =>
              rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hrhs, hr2⟩ := ihCmp r1 p.1 p.2 hts.2 h1
              exact ihAndT (.eBin .bAnd lhs p.1) p.2 e r ⟨hl, hrhs⟩ hr2 h
          · intro hf; rw [hf, ite_false_sh] at h; cases h; exact ⟨hl, hts⟩
    · intro ts e r hts h
      change (match parseAddAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => match parseCmpOp? rest with | none => Except.ok (lhs, rest) | some (op, r1) => match parseAddAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => Except.ok (.eBin op lhs rhs, r2)) = Except.ok (e, r) at h
      cases h1 : parseAddAux f ts with | error _ => rw [h1] at h; cases h | ok p1 =>
        rw [h1, prod_eta p1] at h; (try dsimp only at h); have ⟨hl, hr1⟩ := ihAdd ts p1.1 p1.2 hts h1
        cases hop : parseCmpOp? p1.2 with
        | none => rw [hop] at h; cases h; exact ⟨hl, hr1⟩
        | some opR =>
          rw [hop, prod_eta opR] at h; (try dsimp only at h)
          cases h2 : parseAddAux f opR.2 with | error _ => rw [h2] at h; cases h | ok p2 =>
            rw [h2, prod_eta p2] at h; cases h
            have ⟨hrhs, hr2⟩ := ihAdd opR.2 p2.1 p2.2 (parseCmpOp_noNul hr1 hop) h2
            exact ⟨⟨hl, hrhs⟩, hr2⟩
    · intro ts e r hts h
      change (match parseMulAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseAddTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseMulAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hl, hr⟩ := ihMul ts p.1 p.2 hts h1; exact ihAddT p.1 p.2 e r hl hr h
    · intro lhs ts e r hl hts h
      change (match parseAddOp? ts with | none => Except.ok (lhs, ts) | some (op, r1) => match parseMulAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseAddTail f (.eBin op lhs rhs) r2) = Except.ok (e, r) at h
      cases hop : parseAddOp? ts with
      | none => rw [hop] at h; cases h; exact ⟨hl, hts⟩
      | some opR =>
        rw [hop, prod_eta opR] at h; (try dsimp only at h)
        cases h1 : parseMulAux f opR.2 with | error _ => rw [h1] at h; cases h | ok p =>
          rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hrhs, hr2⟩ := ihMul opR.2 p.1 p.2 (parseAddOp_noNul hts hop) h1
          exact ihAddT (.eBin opR.1 lhs p.1) p.2 e r ⟨hl, hrhs⟩ hr2 h
    · intro ts e r hts h
      change (match parseUnaryAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseMulTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseUnaryAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hl, hr⟩ := ihUn ts p.1 p.2 hts h1; exact ihMulT p.1 p.2 e r hl hr h
    · intro lhs ts e r hl hts h
      change (match parseMulOp? ts with | none => Except.ok (lhs, ts) | some (op, r1) => match parseUnaryAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseMulTail f (.eBin op lhs rhs) r2) = Except.ok (e, r) at h
      cases hop : parseMulOp? ts with
      | none => rw [hop] at h; cases h; exact ⟨hl, hts⟩
      | some opR =>
        rw [hop, prod_eta opR] at h; (try dsimp only at h)
        cases h1 : parseUnaryAux f opR.2 with | error _ => rw [h1] at h; cases h | ok p =>
          rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hrhs, hr2⟩ := ihUn opR.2 p.1 p.2 (parseMulOp_noNul hts hop) h1
          exact ihMulT (.eBin opR.1 lhs p.1) p.2 e r ⟨hl, hrhs⟩ hr2 h
    · intro ts e r hts h
      cases ts with
      | nil => cases h
      | cons t rest =>
        cases t with
        | tDot => cases h | tComma => cases h | tRParen => cases h | tAposS => cases h
        | tCount c => exact ihPost (.tCount c :: rest) e r hts h
        | tText s => exact ihPost (.tText s :: rest) e r hts h
        | tLParen => exact ihPost (.tLParen :: rest) e r hts h
        | tWord s =>
          unfold parseUnaryAux at h; (try dsimp only at h)
          cases hu : parseUnaryWord? s with
          | none => rw [hu] at h; exact ihPost (.tWord s :: rest) e r hts h
          | some p =>
            rw [hu, prod_eta p] at h; (try dsimp only at h)
            cases hp2 : p.2 with
            | true =>
              rw [hp2, ite_true_sh] at h
              cases hof : expectWord "of" rest with | error _ => rw [hof] at h; cases h | ok r1 =>
                rw [hof] at h; (try dsimp only at h); (try dsimp only at h)
                cases ha : parseUnaryAux f r1 with | error _ => rw [ha] at h; cases h | ok q =>
                  rw [ha, prod_eta q] at h; cases h; exact ihUn r1 q.1 q.2 (expectWord_noNul hts.2 hof) ha
            | false =>
              rw [hp2, ite_false_sh] at h
              cases ha : parseUnaryAux f rest with | error _ => rw [ha] at h; cases h | ok q =>
                rw [ha, prod_eta q] at h; cases h; exact ihUn rest q.1 q.2 hts.2 ha
    · intro ts e r hts h
      change (match parseAtomAux f ts with | Except.error e => Except.error e | Except.ok (base, rest) => parsePostfixTail f base rest) = Except.ok (e, r) at h
      cases h1 : parseAtomAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hb, hr⟩ := ihAtom ts p.1 p.2 hts h1; exact ihPostT p.1 p.2 e r hb hr h
    · intro base ts e r hb hts h
      cases ts with
      | nil => cases h; exact ⟨hb, trivial⟩
      | cons t r1 =>
        cases t with
        | tWord _ => cases h; exact ⟨hb, hts⟩ | tCount _ => cases h; exact ⟨hb, hts⟩
        | tText _ => cases h; exact ⟨hb, hts⟩ | tDot => cases h; exact ⟨hb, hts⟩
        | tComma => cases h; exact ⟨hb, hts⟩ | tLParen => cases h; exact ⟨hb, hts⟩ | tRParen => cases h; exact ⟨hb, hts⟩
        | tAposS =>
          change (match expectIdent r1 with | Except.error e => Except.error e | Except.ok (fname, r2) => parsePostfixTail f (.eField base fname) r2) = Except.ok (e, r) at h
          cases hi : expectIdent r1 with | error _ => rw [hi] at h; cases h | ok p =>
            rw [hi, prod_eta p] at h; (try dsimp only at h); exact ihPostT (.eField base p.1) p.2 e r hb (expectIdent_noNul hts.2 hi) h
    · intro ts e r hts h
      cases ts with
      | nil => cases h
      | cons t rest =>
        cases t with
        | tDot => cases h | tComma => cases h | tRParen => cases h | tAposS => cases h
        | tCount c => cases h; exact ⟨trivial, hts.2⟩
        | tText s => cases h; exact ⟨hts.1, hts.2⟩
        | tLParen =>
          change (match parseExprAux f rest with | Except.error e => Except.error e | Except.ok (inner, r1) => match expectRParen r1 with | Except.error e => Except.error e | Except.ok r2 => Except.ok (inner, r2)) = Except.ok (e, r) at h
          cases h1 : parseExprAux f rest with | error _ => rw [h1] at h; cases h | ok p =>
            rw [h1, prod_eta p] at h; (try dsimp only at h)
            cases h2 : expectRParen p.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
              rw [h2] at h; (try dsimp only at h); cases h
              have ⟨he, hr1⟩ := ihE rest p.1 p.2 hts.2 h1
              exact ⟨he, expectRParen_noNul hr1 h2⟩
        | tWord s =>
          change (if strEq s "true" = true then Except.ok (.eBool true, rest)
            else if strEq s "false" = true then Except.ok (.eBool false, rest)
            else if strEq s "empty_one" = true then Except.ok (.eEmptyOne, rest)
            else if strEq s "read_line" = true then Except.ok (.eReadLine, rest)
            else if strEq s "read_source" = true then Except.ok (.eReadSource, rest)
            else if strEq s "part" = true then match expectCountTok rest with | Except.error e => Except.error e | Except.ok (c1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match expectCountTok r2 with | Except.error e => Except.error e | Except.ok (c2, r3) => match partFromCounts c1 c2 with | Except.error e => Except.error e | Except.ok p => Except.ok (.ePart p, r3)
            else if strEq s "ratio" = true then match expectCountTok rest with | Except.error e => Except.error e | Except.ok (c1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match expectCountTok r2 with | Except.error e => Except.error e | Except.ok (c2, r3) => Except.ok (.eRatio (ratioFromCounts c1 c2), r3)
            else if strEq s "empty" = true then match expectWord "list" rest with | Except.error e => Except.error e | Except.ok r1 => match expectWord "of" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseTypeAux (f + 1) r2 with | Except.error e => Except.error e | Except.ok (ty, r3) => Except.ok (.eEmptyList ty, r3)
            else if strEq s "a" = true then match expectWord "new" rest with | Except.error e => Except.error e | Except.ok r1 => match expectIdent r1 with | Except.error e => Except.error e | Except.ok (rn, r2) => match expectWord "with" r2 with | Except.error e => Except.error e | Except.ok r3 => match parseRecordArgs f r3 [] with | Except.error e => Except.error e | Except.ok (fa, r4) => Except.ok (.eRecord rn fa, r4)
            else if strEq s "choice" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (cn, r1) => match expectIdent r1 with | Except.error e => Except.error e | Except.ok (vn, r2) => match r2 with | .tWord w :: r3 => if strEq w "with" then match parseAndExprList f r3 [] with | Except.error e => Except.error e | Except.ok (args, r4) => Except.ok (.eChoice cn vn args, r4) else Except.ok (.eChoice cn vn [], r2) | [] => Except.ok (.eChoice cn vn [], []) | .tCount _ :: _ => Except.ok (.eChoice cn vn [], r2) | .tText _ :: _ => Except.ok (.eChoice cn vn [], r2) | .tDot :: _ => Except.ok (.eChoice cn vn [], r2) | .tComma :: _ => Except.ok (.eChoice cn vn [], r2) | .tLParen :: _ => Except.ok (.eChoice cn vn [], r2) | .tRParen :: _ => Except.ok (.eChoice cn vn [], r2) | .tAposS :: _ => Except.ok (.eChoice cn vn [], r2)
            else if strEq s "call" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (fn, r1) => match r1 with | .tWord w :: r2 => if strEq w "with" then match parseAndExprList f r2 [] with | Except.error e => Except.error e | Except.ok (args, r3) => Except.ok (.eCall fn args, r3) else Except.ok (.eCall fn [], r1) | [] => Except.ok (.eCall fn [], []) | .tCount _ :: _ => Except.ok (.eCall fn [], r1) | .tText _ :: _ => Except.ok (.eCall fn [], r1) | .tDot :: _ => Except.ok (.eCall fn [], r1) | .tComma :: _ => Except.ok (.eCall fn [], r1) | .tLParen :: _ => Except.ok (.eCall fn [], r1) | .tRParen :: _ => Except.ok (.eCall fn [], r1) | .tAposS :: _ => Except.ok (.eCall fn [], r1)
            else if strEq s "field" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (fn, r1) => match expectWord "of" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (tg, r3) => Except.ok (.eField tg fn, r3)
            else if strEq s "take" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (sm, r1) => match expectWord "from" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (lg, r3) => Except.ok (.eBin .bTake lg sm, r3)
            else if strEq s "make_part" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bMakePart e1 e2, r3)
            else if strEq s "make_ratio" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bMakeRatio e1 e2, r3)
            else if strEq s "text_has" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bTextHas e1 e2, r3)
            else if strEq s "char_code" = true then match expectWord "of" rest with | Except.error e => Except.error e | Except.ok r0 => match parseUnaryAux f r0 with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bCharCode e1 e2, r3)
            else if strEq s "text_slice" = true then match expectWord "of" rest with | Except.error e => Except.error e | Except.ok r0 => match parseUnaryAux f r0 with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "from" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => match expectWord "for" r3 with | Except.error e => Except.error e | Except.ok r4 => match parseUnaryAux f r4 with | Except.error e => Except.error e | Except.ok (e3, r5) => Except.ok (.eTextSlice e1 e2 e3, r5)
            else if strEq s "list_has" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bListHas e1 e2, r3)
            else if strEq s "item" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (pos, r1) => match expectWord "of" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (xs, r3) => Except.ok (.eBin .bListGet xs pos, r3)
            else if strEq s "list_push" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (xs, r1) => match expectWord "with" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (v, r3) => Except.ok (.eBin .bListPush xs v, r3)
            else if strEq s "list_prepend" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (xs, r1) => match expectWord "with" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (v, r3) => Except.ok (.eBin .bListPrepend xs v, r3)
            else if strEq s "list_set" = true then match parseUnaryAux f rest with | Except.error e => Except.error e | Except.ok (xs, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux f r2 with | Except.error e => Except.error e | Except.ok (pos, r3) => match expectWord "to" r3 with | Except.error e => Except.error e | Except.ok r4 => match parseUnaryAux f r4 with | Except.error e => Except.error e | Except.ok (v, r5) => Except.ok (.eListSet xs pos v, r5)
            else Except.ok (.eVar s, rest)) = Except.ok (e, r) at h
          apply bool_cases_sh (strEq s "true"); · intro ht; rw [ht, ite_true_sh] at h; cases h; exact ⟨trivial, hts.2⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "false"); · intro ht; rw [ht, ite_true_sh] at h; cases h; exact ⟨trivial, hts.2⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "empty_one"); · intro ht; rw [ht, ite_true_sh] at h; cases h; exact ⟨trivial, hts.2⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "read_line"); · intro ht; rw [ht, ite_true_sh] at h; cases h; exact ⟨trivial, hts.2⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "read_source"); · intro ht; rw [ht, ite_true_sh] at h; cases h; exact ⟨trivial, hts.2⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "part")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectCountTok rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : expectCountTok r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : partFromCounts p1.1 p3.1 with | error _ => rw [h4] at h; cases h | ok pv =>
                    rw [h4] at h; (try dsimp only at h); cases h; exact ⟨trivial, expectCountTok_noNul (expectWord_noNul (expectCountTok_noNul hts.2 h1) h2) h3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "ratio")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectCountTok rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : expectCountTok r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h; exact ⟨trivial, expectCountTok_noNul (expectWord_noNul (expectCountTok_noNul hts.2 h1) h2) h3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "empty")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectWord "list" rest with | error _ => rw [h1] at h; cases h | ok r1 =>
              rw [h1] at h; (try dsimp only at h); cases h2 : expectWord "of" r1 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseTypeAux (f + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h; exact ⟨trivial, parseTypeAux_noNul (f + 1) (expectWord_noNul (expectWord_noNul hts.2 h1) h2) h3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "a")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectWord "new" rest with | error _ => rw [h1] at h; cases h | ok r1 =>
              rw [h1] at h; (try dsimp only at h); cases h2 : expectIdent r1 with | error _ => rw [h2] at h; cases h | ok p2 =>
                rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectWord "with" p2.2 with | error _ => rw [h3] at h; cases h | ok r3 =>
                  rw [h3] at h; (try dsimp only at h); cases h4 : parseRecordArgs f r3 [] with | error _ => rw [h4] at h; cases h | ok p4 =>
                    rw [h4, prod_eta p4] at h; cases h
                    exact ihRec r3 [] p4.1 p4.2 (expectWord_noNul (expectIdent_noNul (expectWord_noNul hts.2 h1) h2) h3) trivial h4
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "choice")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectIdent p1.2 with | error _ => rw [h2] at h; cases h | ok p2 =>
                rw [h2, prod_eta p2] at h; (try dsimp only at h); have hr2 := expectIdent_noNul (expectIdent_noNul hts.2 h1) h2
                cases hr2' : p2.2 with
                | nil => rw [hr2'] at h; cases h; exact ⟨trivial, trivial⟩
                | cons t2 r3 =>
                  rw [hr2'] at h hr2; (try dsimp only at h)
                  cases t2 with
                  | tCount _ => cases h; exact ⟨trivial, hr2⟩ | tText _ => cases h; exact ⟨trivial, hr2⟩
                  | tDot => cases h; exact ⟨trivial, hr2⟩ | tComma => cases h; exact ⟨trivial, hr2⟩
                  | tLParen => cases h; exact ⟨trivial, hr2⟩ | tRParen => cases h; exact ⟨trivial, hr2⟩ | tAposS => cases h; exact ⟨trivial, hr2⟩
                  | tWord w =>
                    (try dsimp only at h)
                    apply bool_cases_sh (strEq w "with")
                    · intro hw; rw [hw, ite_true_sh] at h
                      cases h3 : parseAndExprList f r3 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                        rw [h3, prod_eta p3] at h; cases h; exact ihAndL r3 [] p3.1 p3.2 hr2.2 trivial h3
                    · intro hw; rw [hw, ite_false_sh] at h; cases h; exact ⟨trivial, hr2⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "call")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); have hr1 := expectIdent_noNul hts.2 h1
              cases hr1' : p1.2 with
              | nil => rw [hr1'] at h; cases h; exact ⟨trivial, trivial⟩
              | cons t1 r2 =>
                rw [hr1'] at h hr1; (try dsimp only at h)
                cases t1 with
                | tCount _ => cases h; exact ⟨trivial, hr1⟩ | tText _ => cases h; exact ⟨trivial, hr1⟩
                | tDot => cases h; exact ⟨trivial, hr1⟩ | tComma => cases h; exact ⟨trivial, hr1⟩
                | tLParen => cases h; exact ⟨trivial, hr1⟩ | tRParen => cases h; exact ⟨trivial, hr1⟩ | tAposS => cases h; exact ⟨trivial, hr1⟩
                | tWord w =>
                  (try dsimp only at h)
                  apply bool_cases_sh (strEq w "with")
                  · intro hw; rw [hw, ite_true_sh] at h
                    cases h2 : parseAndExprList f r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
                      rw [h2, prod_eta p2] at h; cases h; exact ihAndL r2 [] p2.1 p2.2 hr1.2 trivial h2
                  · intro hw; rw [hw, ite_false_sh] at h; cases h; exact ⟨trivial, hr1⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "field")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "of" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h; exact ihUn r2 p3.1 p3.2 (expectWord_noNul (expectIdent_noNul hts.2 h1) h2) h3
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "take")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "from" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨hsm, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨hlg, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨hlg, hsm⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "make_part")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨he1, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨he1, he2⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "make_ratio")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨he1, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨he1, he2⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "text_has")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨he1, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨he1, he2⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "char_code")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h0 : expectWord "of" rest with | error _ => rw [h0] at h; cases h | ok r0 =>
              rw [h0] at h; (try dsimp only at h); cases h1 : parseUnaryAux f r0 with | error _ => rw [h1] at h; cases h | ok p1 =>
                rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                  rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                    rw [h3, prod_eta p3] at h; cases h
                    have ⟨he1, hr1⟩ := ihUn r0 p1.1 p1.2 (expectWord_noNul hts.2 h0) h1
                    have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                    exact ⟨⟨he1, he2⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "text_slice")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h0 : expectWord "of" rest with | error _ => rw [h0] at h; cases h | ok r0 =>
              rw [h0] at h; (try dsimp only at h); cases h1 : parseUnaryAux f r0 with | error _ => rw [h1] at h; cases h | ok p1 =>
                rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "from" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                  rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                    rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "for" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                      rw [h4] at h; (try dsimp only at h); cases h5 : parseUnaryAux f r4 with | error _ => rw [h5] at h; cases h | ok p5 =>
                        rw [h5, prod_eta p5] at h; cases h
                        have ⟨he1, hr1⟩ := ihUn r0 p1.1 p1.2 (expectWord_noNul hts.2 h0) h1
                        have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                        have ⟨he3, hr5⟩ := ihUn r4 p5.1 p5.2 (expectWord_noNul hr3 h4) h5
                        exact ⟨⟨he1, he2, he3⟩, hr5⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "list_has")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨he1, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨he1, he2⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "item")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "of" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨hp, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨hxs, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨hxs, hp⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "list_push")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "with" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨he1, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨he1, he2⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "list_prepend")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "with" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; cases h
                  have ⟨he1, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                  have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                  exact ⟨⟨he1, he2⟩, hr3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq s "list_set")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseUnaryAux f rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux f r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "to" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h5 : parseUnaryAux f r4 with | error _ => rw [h5] at h; cases h | ok p5 =>
                      rw [h5, prod_eta p5] at h; cases h
                      have ⟨he1, hr1⟩ := ihUn rest p1.1 p1.2 hts.2 h1
                      have ⟨he2, hr3⟩ := ihUn r2 p3.1 p3.2 (expectWord_noNul hr1 h2) h3
                      have ⟨he3, hr5⟩ := ihUn r4 p5.1 p5.2 (expectWord_noNul hr3 h4) h5
                      exact ⟨⟨he1, he2, he3⟩, hr5⟩
          intro hf; rw [hf, ite_false_sh] at h; cases h; exact ⟨trivial, hts.2⟩
    · intro ts acc es r hts hacc h
      change (match parseUnaryAux f ts with | Except.error e => Except.error e | Except.ok (e, r1) => match r1 with | .tWord w :: r2 => if strEq w "and" then parseAndExprList f r2 (e :: acc) else Except.ok ((e :: acc).reverse, r1) | [] => Except.ok ((e :: acc).reverse, []) | .tCount _ :: _ => Except.ok ((e :: acc).reverse, r1) | .tText _ :: _ => Except.ok ((e :: acc).reverse, r1) | .tDot :: _ => Except.ok ((e :: acc).reverse, r1) | .tComma :: _ => Except.ok ((e :: acc).reverse, r1) | .tLParen :: _ => Except.ok ((e :: acc).reverse, r1) | .tRParen :: _ => Except.ok ((e :: acc).reverse, r1) | .tAposS :: _ => Except.ok ((e :: acc).reverse, r1)) = Except.ok (es, r) at h
      cases h1 : parseUnaryAux f ts with | error _ => rw [h1] at h; cases h | ok p1 =>
        rw [h1, prod_eta p1] at h; (try dsimp only at h); have ⟨he, hr1⟩ := ihUn ts p1.1 p1.2 hts h1
        cases hr1' : p1.2 with
        | nil => rw [hr1'] at h; cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, trivial⟩
        | cons t1 r2 =>
          rw [hr1'] at h hr1; (try dsimp only at h)
          cases t1 with
          | tCount _ => cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
          | tText _ => cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
          | tDot => cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
          | tComma => cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
          | tLParen => cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
          | tRParen => cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
          | tAposS => cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
          | tWord w =>
            (try dsimp only at h)
            apply bool_cases_sh (strEq w "and")
            · intro hw; rw [hw, ite_true_sh] at h; exact ihAndL r2 (p1.1 :: acc) es r hr1.2 ⟨he, hacc⟩ h
            · intro hw; rw [hw, ite_false_sh] at h; cases h; exact ⟨exprListNoNul_reverse ⟨he, hacc⟩, hr1⟩
    · intro ts acc fs r hts hacc h
      change (match expectIdent ts with | Except.error e => Except.error e | Except.ok (fn, r1) => match parseUnaryAux f r1 with | Except.error e => Except.error e | Except.ok (fv, r2) => match r2 with | .tComma :: r3 => (match r3 with | .tWord w :: r4 => if strEq w "and" then parseRecordArgs f r4 ((fn, fv) :: acc) else parseRecordArgs f r3 ((fn, fv) :: acc) | [] => Except.error _ | .tCount _ :: _ => parseRecordArgs f r3 ((fn, fv) :: acc) | .tText _ :: _ => parseRecordArgs f r3 ((fn, fv) :: acc) | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _) | .tWord w :: r3 => if strEq w "and" then parseRecordArgs f r3 ((fn, fv) :: acc) else Except.ok (((fn, fv) :: acc).reverse, r2) | [] => Except.ok (((fn, fv) :: acc).reverse, []) | .tCount _ :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tText _ :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tDot :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tLParen :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tRParen :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tAposS :: _ => Except.ok (((fn, fv) :: acc).reverse, r2)) = Except.ok (fs, r) at h
      cases h1 : expectIdent ts with | error _ => rw [h1] at h; cases h | ok p1 =>
        rw [h1, prod_eta p1] at h; (try dsimp only at h)
        cases h2 : parseUnaryAux f p1.2 with | error _ => rw [h2] at h; cases h | ok p2 =>
          rw [h2, prod_eta p2] at h; (try dsimp only at h)
          have ⟨hfv, hr2⟩ := ihUn p1.2 p2.1 p2.2 (expectIdent_noNul hts h1) h2
          cases hr2' : p2.2 with
          | nil => rw [hr2'] at h; cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, trivial⟩
          | cons t2 r3 =>
            rw [hr2'] at h hr2; (try dsimp only at h)
            cases t2 with
            | tCount _ => cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, hr2⟩
            | tText _ => cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, hr2⟩
            | tDot => cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, hr2⟩
            | tLParen => cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, hr2⟩
            | tRParen => cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, hr2⟩
            | tAposS => cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, hr2⟩
            | tWord w =>
              (try dsimp only at h)
              apply bool_cases_sh (strEq w "and")
              · intro hw; rw [hw, ite_true_sh] at h; exact ihRec r3 ((p1.1, p2.1) :: acc) fs r hr2.2 ⟨hfv, hacc⟩ h
              · intro hw; rw [hw, ite_false_sh] at h; cases h; exact ⟨fieldExprsNoNul_reverse ⟨hfv, hacc⟩, hr2⟩
            | tComma =>
              (try dsimp only at h)
              cases hr3' : r3 with
              | nil => rw [hr3'] at h; cases h
              | cons t3 r4 =>
                rw [hr3'] at h hr2; (try dsimp only at h)
                cases t3 with
                | tDot => cases h | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
                | tCount c => exact ihRec (.tCount c :: r4) ((p1.1, p2.1) :: acc) fs r hr2.2 ⟨hfv, hacc⟩ h
                | tText s => exact ihRec (.tText s :: r4) ((p1.1, p2.1) :: acc) fs r hr2.2 ⟨hfv, hacc⟩ h
                | tWord w =>
                  (try dsimp only at h)
                  apply bool_cases_sh (strEq w "and")
                  · intro hw; rw [hw, ite_true_sh] at h; exact ihRec r4 ((p1.1, p2.1) :: acc) fs r hr2.2.2 ⟨hfv, hacc⟩ h
                  · intro hw; rw [hw, ite_false_sh] at h; exact ihRec (.tWord w :: r4) ((p1.1, p2.1) :: acc) fs r hr2.2 ⟨hfv, hacc⟩ h

private theorem parseBinderList_noNul (fuel : Nat) :
    ∀ {ts r : List Token} {acc bs : List String}, ToksNoNul ts → parseBinderList fuel ts acc = Except.ok (bs, r) → ToksNoNul r := by
  induction fuel with
  | zero => intro _ _ _ _ _ h; cases h
  | succ f ih =>
    intro ts r acc bs hts h
    change (match expectIdent ts with | Except.error e => Except.error e | Except.ok (b, r1) => match r1 with | .tWord w :: r2 => if strEq w "and" then parseBinderList f r2 (b :: acc) else Except.ok ((b :: acc).reverse, r1) | [] => Except.ok ((b :: acc).reverse, []) | .tCount _ :: _ => Except.ok ((b :: acc).reverse, r1) | .tText _ :: _ => Except.ok ((b :: acc).reverse, r1) | .tDot :: _ => Except.ok ((b :: acc).reverse, r1) | .tComma :: _ => Except.ok ((b :: acc).reverse, r1) | .tLParen :: _ => Except.ok ((b :: acc).reverse, r1) | .tRParen :: _ => Except.ok ((b :: acc).reverse, r1) | .tAposS :: _ => Except.ok ((b :: acc).reverse, r1)) = Except.ok (bs, r) at h
    cases h1 : expectIdent ts with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); have hr1 := expectIdent_noNul hts h1
      cases hr1' : p1.2 with
      | nil => rw [hr1'] at h; cases h; exact trivial
      | cons t1 r2 =>
        rw [hr1'] at h hr1; (try dsimp only at h)
        cases t1 with
        | tCount _ => cases h; exact hr1 | tText _ => cases h; exact hr1 | tDot => cases h; exact hr1
        | tComma => cases h; exact hr1 | tLParen => cases h; exact hr1 | tRParen => cases h; exact hr1 | tAposS => cases h; exact hr1
        | tWord w =>
          (try dsimp only at h)
          apply bool_cases_sh (strEq w "and")
          · intro hw; rw [hw, ite_true_sh] at h; exact ih hr1.2 h
          · intro hw; rw [hw, ite_false_sh] at h; cases h; exact hr1

private def StmtNoNulProp (fuel : Nat) : Prop :=
  (∀ ts acc ss r, ToksNoNul ts → StmtsNoNul acc → parseStmtsAux fuel ts acc = Except.ok (ss, r) → StmtsNoNul ss ∧ ToksNoNul r) ∧
  (∀ ts s r, ToksNoNul ts → parseStmtAux fuel ts = Except.ok (s, r) → StmtNoNul s ∧ ToksNoNul r) ∧
  (∀ ts acc arms r, ToksNoNul ts → CheckArmsNoNul acc → parseCheckArms fuel ts acc = Except.ok (arms, r) → CheckArmsNoNul arms ∧ ToksNoNul r)

private theorem parseStmt_noNul_mutual (fuel : Nat) : StmtNoNulProp fuel := by
  induction fuel with
  | zero =>
    exact ⟨fun _ _ _ _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h), fun _ _ _ _ _ _ h => (by cases h)⟩
  | succ f ih =>
    rcases ih with ⟨ihSs, ihS, ihArms⟩
    have hE := (parseExpr_noNul_mutual (f + 1)).1
    refine ⟨?_, ?_, ?_⟩
    · intro ts acc ss r hts hacc h
      change (if isBlockEndTok ts = true then Except.ok (acc.reverse, ts) else match parseStmtAux f ts with | Except.error e => Except.error e | Except.ok (st, rest) => parseStmtsAux f rest (st :: acc)) = Except.ok (ss, r) at h
      apply bool_cases_sh (isBlockEndTok ts)
      · intro ht; rw [ht, ite_true_sh] at h; cases h; exact ⟨stmtsNoNul_reverse hacc, hts⟩
      · intro hf; rw [hf, ite_false_sh] at h
        cases h1 : parseStmtAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
          rw [h1, prod_eta p] at h; (try dsimp only at h); have ⟨hst, hr⟩ := ihS ts p.1 p.2 hts h1; exact ihSs p.2 (p.1 :: acc) ss r hr ⟨hst, hacc⟩ h
    · intro ts s r hts h
      cases ts with
      | nil => cases h
      | cons t rest =>
        cases t with
        | tCount _ => cases h | tText _ => cases h | tDot => cases h
        | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
        | tWord kw =>
          change (if strEq kw "Let" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (v, r1) => match expectWord "be" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseExprAux (f + 1) r2 with | Except.error e => Except.error e | Except.ok (e, r3) => match expectDot r3 with | Except.error err => Except.error err | Except.ok r4 => Except.ok (.sLet v e, r4)
            else if strEq kw "Set" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (v, r1) => match expectWord "to" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseExprAux (f + 1) r2 with | Except.error e => Except.error e | Except.ok (e, r3) => match expectDot r3 with | Except.error err => Except.error err | Except.ok r4 => Except.ok (.sSet v e, r4)
            else if strEq kw "Say" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (e, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => Except.ok (.sSay e, r2)
            else if strEq kw "Give" = true then match expectWord "back" rest with | Except.error e => Except.error e | Except.ok r1 => match parseExprAux (f + 1) r1 with | Except.error e => Except.error e | Except.ok (e, r2) => match expectDot r2 with | Except.error err => Except.error err | Except.ok r3 => Except.ok (.sReturn e, r3)
            else if strEq kw "If" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (cond, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => match parseStmtsAux f r2 [] with | Except.error err => Except.error err | Except.ok (tb, r3) => match r3 with | .tWord w :: r4 => if strEq w "Otherwise" then match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => match parseStmtsAux f r5 [] with | Except.error err => Except.error err | Except.ok (eb, r6) => match expectWord "Done" r6 with | Except.error err => Except.error err | Except.ok r7 => match expectDot r7 with | Except.error err => Except.error err | Except.ok r8 => Except.ok (.sIf cond tb eb, r8) else if strEq w "Done" then match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => Except.ok (.sIf cond tb [], r5) else Except.error _ | [] => Except.error _ | .tCount _ :: _ => Except.error _ | .tText _ :: _ => Except.error _ | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _
            else if strEq kw "While" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (cond, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => match parseStmtsAux f r2 [] with | Except.error err => Except.error err | Except.ok (bd, r3) => match expectWord "Done" r3 with | Except.error err => Except.error err | Except.ok r4 => match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => Except.ok (.sWhile cond bd, r5)
            else if strEq kw "Check" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (sc, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => match parseCheckArms f r2 [] with | Except.error err => Except.error err | Except.ok (arms, r3) => match expectWord "Done" r3 with | Except.error err => Except.error err | Except.ok r4 => match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => Except.ok (.sCheck sc arms, r5)
            else Except.error _) = Except.ok (s, r) at h
          apply bool_cases_sh (strEq kw "Let")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "be" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseExprAux (f + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectDot p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h
                    have ⟨he, hr3⟩ := hE r2 p3.1 p3.2 (expectWord_noNul (expectIdent_noNul hts.2 h1) h2) h3
                    exact ⟨he, expectDot_noNul hr3 h4⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq kw "Set")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "to" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseExprAux (f + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectDot p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h
                    have ⟨he, hr3⟩ := hE r2 p3.1 p3.2 (expectWord_noNul (expectIdent_noNul hts.2 h1) h2) h3
                    exact ⟨he, expectDot_noNul hr3 h4⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq kw "Say")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h; have ⟨he, hr1⟩ := hE rest p1.1 p1.2 hts.2 h1; exact ⟨he, expectDot_noNul hr1 h2⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq kw "Give")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectWord "back" rest with | error _ => rw [h1] at h; cases h | ok r1 =>
              rw [h1] at h; (try dsimp only at h); cases h2 : parseExprAux (f + 1) r1 with | error _ => rw [h2] at h; cases h | ok p2 =>
                rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectDot p2.2 with | error _ => rw [h3] at h; cases h | ok r3 =>
                  rw [h3] at h; (try dsimp only at h); cases h; have ⟨he, hr2⟩ := hE r1 p2.1 p2.2 (expectWord_noNul hts.2 h1) h2; exact ⟨he, expectDot_noNul hr2 h3⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq kw "If")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseStmtsAux f r2 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h)
                  have ⟨hc, hr1⟩ := hE rest p1.1 p1.2 hts.2 h1
                  have ⟨htb, hr3⟩ := ihSs r2 [] p3.1 p3.2 (expectDot_noNul hr1 h2) trivial h3
                  cases hr3' : p3.2 with
                  | nil => rw [hr3'] at h; cases h
                  | cons t3 r4 =>
                    rw [hr3'] at h hr3; (try dsimp only at h)
                    cases t3 with
                    | tCount _ => cases h | tText _ => cases h | tDot => cases h
                    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
                    | tWord w =>
                      (try dsimp only at h)
                      apply bool_cases_sh (strEq w "Otherwise")
                      · intro hw; rw [hw, ite_true_sh] at h
                        cases h4 : expectDot r4 with | error _ => rw [h4] at h; cases h | ok r5 =>
                          rw [h4] at h; (try dsimp only at h); cases h5 : parseStmtsAux f r5 [] with | error _ => rw [h5] at h; cases h | ok p5 =>
                            rw [h5, prod_eta p5] at h; (try dsimp only at h); cases h6 : expectWord "Done" p5.2 with | error _ => rw [h6] at h; cases h | ok r7 =>
                              rw [h6] at h; (try dsimp only at h); cases h7 : expectDot r7 with | error _ => rw [h7] at h; cases h | ok r8 =>
                                rw [h7] at h; (try dsimp only at h); cases h
                                have ⟨heb, hr6⟩ := ihSs r5 [] p5.1 p5.2 (expectDot_noNul hr3.2 h4) trivial h5
                                exact ⟨⟨hc, htb, heb⟩, expectDot_noNul (expectWord_noNul hr6 h6) h7⟩
                      · intro hw; rw [hw, ite_false_sh] at h
                        apply bool_cases_sh (strEq w "Done")
                        · intro hd; rw [hd, ite_true_sh] at h
                          cases h4 : expectDot r4 with | error _ => rw [h4] at h; cases h | ok r5 =>
                            rw [h4] at h; (try dsimp only at h); cases h; exact ⟨⟨hc, htb, trivial⟩, expectDot_noNul hr3.2 h4⟩
                        · intro hd; rw [hd, ite_false_sh] at h; cases h
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq kw "While")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseStmtsAux f r2 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "Done" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h5 : expectDot r4 with | error _ => rw [h5] at h; cases h | ok r5 =>
                      rw [h5] at h; (try dsimp only at h); cases h
                      have ⟨hc, hr1⟩ := hE rest p1.1 p1.2 hts.2 h1
                      have ⟨hbd, hr3⟩ := ihSs r2 [] p3.1 p3.2 (expectDot_noNul hr1 h2) trivial h3
                      exact ⟨⟨hc, hbd⟩, expectDot_noNul (expectWord_noNul hr3 h4) h5⟩
          intro hf; rw [hf, ite_false_sh] at h
          apply bool_cases_sh (strEq kw "Check")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseCheckArms f r2 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "Done" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h5 : expectDot r4 with | error _ => rw [h5] at h; cases h | ok r5 =>
                      rw [h5] at h; (try dsimp only at h); cases h
                      have ⟨hsc, hr1⟩ := hE rest p1.1 p1.2 hts.2 h1
                      have ⟨ha, hr3⟩ := ihArms r2 [] p3.1 p3.2 (expectDot_noNul hr1 h2) trivial h3
                      exact ⟨⟨hsc, ha⟩, expectDot_noNul (expectWord_noNul hr3 h4) h5⟩
          intro hf; rw [hf, ite_false_sh] at h; cases h
    · intro ts acc arms r hts hacc h
      cases ts with
      | nil => cases h; exact ⟨checkArmsNoNul_reverse hacc, trivial⟩
      | cons t rest =>
        cases t with
        | tCount _ => cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩
        | tText _ => cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩
        | tDot => cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩
        | tComma => cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩
        | tLParen => cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩
        | tRParen => cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩
        | tAposS => cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩
        | tWord w =>
          unfold parseCheckArms at h; (try dsimp only at h)
          apply bool_cases_sh (strEq w "When")
          · intro hw; rw [hw, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); have hr1 := expectIdent_noNul hts.2 h1
              cases hr1' : p1.2 with
              | nil => rw [hr1'] at h; cases h
              | cons t1 r2 =>
                rw [hr1'] at h hr1; (try dsimp only at h)
                cases t1 with
                | tCount _ => cases h | tText _ => cases h | tComma => cases h
                | tLParen => cases h | tRParen => cases h | tAposS => cases h
                | tDot =>
                  (try dsimp only at h)
                  cases h2 : parseStmtsAux f r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
                    rw [h2, prod_eta p2] at h; (try dsimp only at h); have ⟨hbd, hr3⟩ := ihSs r2 [] p2.1 p2.2 hr1.2 trivial h2
                    exact ihArms p2.2 ((p1.1, [], p2.1) :: acc) arms r hr3 ⟨hbd, hacc⟩ h
                | tWord w2 =>
                  (try dsimp only at h)
                  apply bool_cases_sh (strEq w2 "with")
                  · intro hw2; rw [hw2, ite_true_sh] at h
                    cases h2 : parseBinderList (f + 1) r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
                      rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectDot p2.2 with | error _ => rw [h3] at h; cases h | ok r4 =>
                        rw [h3] at h; (try dsimp only at h); cases h4 : parseStmtsAux f r4 [] with | error _ => rw [h4] at h; cases h | ok p4 =>
                          rw [h4, prod_eta p4] at h; (try dsimp only at h)
                          have ⟨hbd, hr5⟩ := ihSs r4 [] p4.1 p4.2 (expectDot_noNul (parseBinderList_noNul (f + 1) hr1.2 h2) h3) trivial h4
                          exact ihArms p4.2 ((p1.1, p2.1, p4.1) :: acc) arms r hr5 ⟨hbd, hacc⟩ h
                  · intro hw2; rw [hw2, ite_false_sh] at h; cases h
          · intro hw; rw [hw, ite_false_sh] at h; cases h; exact ⟨checkArmsNoNul_reverse hacc, hts⟩

private theorem parseFieldDecls_noNul (fuel : Nat) :
    ∀ {ts r : List Token} {acc fs : List (String × FType)}, ToksNoNul ts → parseFieldDecls fuel ts acc = Except.ok (fs, r) → ToksNoNul r := by
  induction fuel with
  | zero => intro _ _ _ _ _ h; cases h
  | succ f ih =>
    intro ts r acc fs hts h
    change (match expectIdent ts with | Except.error e => Except.error e | Except.ok (fn, r1) => match expectWord "as" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseTypeAux (f + 1) r2 with | Except.error e => Except.error e | Except.ok (fty, r3) => match r3 with | .tComma :: r4 => (match r4 with | .tWord w :: r5 => if strEq w "or" then Except.ok (((fn, fty) :: acc).reverse, r3) else if strEq w "and" then parseFieldDecls f r5 ((fn, fty) :: acc) else parseFieldDecls f r4 ((fn, fty) :: acc) | [] => Except.error _ | .tCount _ :: _ => Except.error _ | .tText _ :: _ => Except.error _ | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _) | .tWord w :: r4 => if strEq w "and" then parseFieldDecls f r4 ((fn, fty) :: acc) else Except.ok (((fn, fty) :: acc).reverse, r3) | [] => Except.ok (((fn, fty) :: acc).reverse, []) | .tCount _ :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tText _ :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tDot :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tLParen :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tRParen :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tAposS :: _ => Except.ok (((fn, fty) :: acc).reverse, r3)) = Except.ok (fs, r) at h
    cases h1 : expectIdent ts with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "as" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseTypeAux (f + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; (try dsimp only at h); have hr3 := parseTypeAux_noNul (f + 1) (expectWord_noNul (expectIdent_noNul hts h1) h2) h3
          cases hr3' : p3.2 with
          | nil => rw [hr3'] at h; cases h; exact trivial
          | cons t3 r4 =>
            rw [hr3'] at h hr3; (try dsimp only at h)
            cases t3 with
            | tCount _ => cases h; exact hr3 | tText _ => cases h; exact hr3 | tDot => cases h; exact hr3
            | tLParen => cases h; exact hr3 | tRParen => cases h; exact hr3 | tAposS => cases h; exact hr3
            | tWord w =>
              (try dsimp only at h)
              apply bool_cases_sh (strEq w "and")
              · intro hw; rw [hw, ite_true_sh] at h; exact ih hr3.2 h
              · intro hw; rw [hw, ite_false_sh] at h; cases h; exact hr3
            | tComma =>
              (try dsimp only at h)
              cases hr4' : r4 with
              | nil => rw [hr4'] at h; cases h
              | cons t4 r5 =>
                rw [hr4'] at h hr3; (try dsimp only at h)
                cases t4 with
                | tCount _ => cases h | tText _ => cases h | tDot => cases h | tComma => cases h
                | tLParen => cases h | tRParen => cases h | tAposS => cases h
                | tWord w =>
                  (try dsimp only at h)
                  apply bool_cases_sh (strEq w "or")
                  · intro ho; rw [ho, ite_true_sh] at h; cases h; exact hr3
                  · intro ho; rw [ho, ite_false_sh] at h
                    apply bool_cases_sh (strEq w "and")
                    · intro ha; rw [ha, ite_true_sh] at h; exact ih hr3.2.2 h
                    · intro ha; rw [ha, ite_false_sh] at h; exact ih hr3.2 h

private def parseVariantPay (f : Nat) (r1 : List Token) : Except String (List (String × FType) × List Token) :=
  match r1 with
  | .tWord w :: r2 => if strEq w "with" then parseFieldDecls (f + 1) r2 [] else Except.ok ([], r1)
  | [] => Except.ok ([], [])
  | .tCount _ :: _ => Except.ok ([], r1) | .tText _ :: _ => Except.ok ([], r1) | .tDot :: _ => Except.ok ([], r1)
  | .tComma :: _ => Except.ok ([], r1) | .tLParen :: _ => Except.ok ([], r1) | .tRParen :: _ => Except.ok ([], r1) | .tAposS :: _ => Except.ok ([], r1)

private theorem parseVariantDecls_step (f : Nat) (ts : List Token) (acc : List VariantDef) :
    parseVariantDecls (f + 1) ts acc =
      match expectIdent ts with
      | Except.error e => Except.error e
      | Except.ok (vname, r1) =>
        match parseVariantPay f r1 with
        | Except.error e => Except.error e
        | Except.ok (pay, r2) =>
          let vd : VariantDef := ⟨vname, pay⟩
          match r2 with
          | .tComma :: r3 =>
            match r3 with
            | .tWord w :: r4 =>
              if strEq w "or" then parseVariantDecls f r4 (vd :: acc)
              else parseVariantDecls f r3 (vd :: acc)
            | [] => Except.error "unexpected end after ',' in choice"
            | .tCount _ :: _ => Except.error "expected variant after ','"
            | .tText _ :: _ => Except.error "expected variant after ','"
            | .tDot :: _ => Except.error "expected variant after ','"
            | .tComma :: _ => Except.error "expected variant after ','"
            | .tLParen :: _ => Except.error "expected variant after ','"
            | .tRParen :: _ => Except.error "expected variant after ','"
            | .tAposS :: _ => Except.error "expected variant after ','"
          | .tWord w :: r3 =>
            if strEq w "or" then parseVariantDecls f r3 (vd :: acc)
            else Except.ok ((vd :: acc).reverse, r2)
          | [] => Except.ok ((vd :: acc).reverse, [])
          | .tCount _ :: _ => Except.ok ((vd :: acc).reverse, r2)
          | .tText _ :: _ => Except.ok ((vd :: acc).reverse, r2)
          | .tDot :: _ => Except.ok ((vd :: acc).reverse, r2)
          | .tLParen :: _ => Except.ok ((vd :: acc).reverse, r2)
          | .tRParen :: _ => Except.ok ((vd :: acc).reverse, r2)
          | .tAposS :: _ => Except.ok ((vd :: acc).reverse, r2) := by
  cases ts with
  | nil => rfl
  | cons t r =>
    cases t with
    | tCount _ => rfl | tText _ => rfl | tDot => rfl | tComma => rfl | tLParen => rfl | tRParen => rfl | tAposS => rfl
    | tWord s =>
      cases r with
      | nil => rfl
      | cons t1 r1 => cases t1 <;> rfl

private theorem parseVariantDecls_noNul (fuel : Nat) :
    ∀ {ts r : List Token} {acc vs : List VariantDef}, ToksNoNul ts → parseVariantDecls fuel ts acc = Except.ok (vs, r) → ToksNoNul r := by
  induction fuel with
  | zero => intro _ _ _ _ _ h; cases h
  | succ f ih =>
    intro ts r acc vs hts h
    rw [parseVariantDecls_step] at h
    cases h1 : expectIdent ts with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); have hr1 := expectIdent_noNul hts h1
      have hpay : ∀ (pay : List (String × FType)) (r2 : List Token),
          parseVariantPay f p1.2 = Except.ok (pay, r2) → ToksNoNul r2 := by
        intro pay r2 hp
        unfold parseVariantPay at hp
        cases hr1' : p1.2 with
        | nil => rw [hr1'] at hp; cases hp; exact trivial
        | cons t1 r2' =>
          rw [hr1'] at hp hr1
          cases t1 with
          | tCount _ => cases hp; exact hr1 | tText _ => cases hp; exact hr1 | tDot => cases hp; exact hr1
          | tComma => cases hp; exact hr1 | tLParen => cases hp; exact hr1 | tRParen => cases hp; exact hr1 | tAposS => cases hp; exact hr1
          | tWord w =>
            (try dsimp only at hp)
            apply bool_cases_sh (strEq w "with")
            · intro hw; rw [hw, ite_true_sh] at hp; exact parseFieldDecls_noNul (f + 1) hr1.2 hp
            · intro hw; rw [hw, ite_false_sh] at hp; cases hp; exact hr1
      cases hp : parseVariantPay f p1.2 with
      | error _ => rw [hp] at h; cases h
      | ok p2 =>
        rw [hp, prod_eta p2] at h; (try dsimp only at h); have hr2 := hpay p2.1 p2.2 hp
        cases hr2' : p2.2 with
        | nil => rw [hr2'] at h; cases h; exact trivial
        | cons t2 r3 =>
          rw [hr2'] at h hr2; (try dsimp only at h)
          cases t2 with
          | tCount _ => cases h; exact hr2 | tText _ => cases h; exact hr2 | tDot => cases h; exact hr2
          | tLParen => cases h; exact hr2 | tRParen => cases h; exact hr2 | tAposS => cases h; exact hr2
          | tWord w =>
            (try dsimp only at h)
            apply bool_cases_sh (strEq w "or")
            · intro hw; rw [hw, ite_true_sh] at h; exact ih hr2.2 h
            · intro hw; rw [hw, ite_false_sh] at h; cases h; exact hr2
          | tComma =>
            (try dsimp only at h)
            cases hr3' : r3 with
            | nil => rw [hr3'] at h; cases h
            | cons t3 r4 =>
              rw [hr3'] at h hr2; (try dsimp only at h)
              cases t3 with
              | tCount _ => cases h | tText _ => cases h | tDot => cases h | tComma => cases h
              | tLParen => cases h | tRParen => cases h | tAposS => cases h
              | tWord w =>
                (try dsimp only at h)
                apply bool_cases_sh (strEq w "or")
                · intro ho; rw [ho, ite_true_sh] at h; exact ih hr2.2.2 h
                · intro ho; rw [ho, ite_false_sh] at h; exact ih hr2.2 h

private theorem parseProgramAux_noNul (fuel : Nat) :
    ∀ ts recs chs fns p, ToksNoNul ts → FnsNoNul fns → parseProgramAux fuel ts recs chs fns = Except.ok p → ProgNoNul p := by
  induction fuel with
  | zero =>
    intro ts recs chs fns p _ hfns h
    cases ts with
    | nil => cases h; exact fnsNoNul_reverse hfns
    | cons _ _ => cases h
  | succ f ih =>
    intro ts recs chs fns p hts hfns h
    cases ts with
    | nil => cases h; exact fnsNoNul_reverse hfns
    | cons t rest =>
      cases t with
      | tCount _ => cases h | tText _ => cases h | tDot => cases h
      | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
      | tWord s =>
        change (if (strEq s "A" || strEq s "An") = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (tn, r1) => match r1 with | .tWord w :: r2 => if strEq w "has" then match parseFieldDecls (f + 1) r2 [] with | Except.error e => Except.error e | Except.ok (fs, r3) => match expectDot r3 with | Except.error e => Except.error e | Except.ok r4 => parseProgramAux f r4 (⟨tn, fs⟩ :: recs) chs fns else if strEq w "can" then match expectWord "be" r2 with | Except.error e => Except.error e | Except.ok r3 => match parseVariantDecls (f + 1) r3 [] with | Except.error e => Except.error e | Except.ok (vs, r4) => match expectDot r4 with | Except.error e => Except.error e | Except.ok r5 => parseProgramAux f r5 recs (⟨tn, vs⟩ :: chs) fns else Except.error _ | [] => Except.error _ | .tCount _ :: _ => Except.error _ | .tText _ :: _ => Except.error _ | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _
          else if strEq s "To" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (fn, r1) => match (match r1 with | .tWord w :: r2 => if strEq w "with" then parseFieldDecls (f + 1) r2 [] else Except.ok ([], r1) | [] => Except.ok ([], []) | .tCount _ :: _ => Except.ok ([], r1) | .tText _ :: _ => Except.ok ([], r1) | .tDot :: _ => Except.ok ([], r1) | .tComma :: _ => Except.ok ([], r1) | .tLParen :: _ => Except.ok ([], r1) | .tRParen :: _ => Except.ok ([], r1) | .tAposS :: _ => Except.ok ([], r1)) with | Except.error e => Except.error e | Except.ok (ps, r2) => match expectWord "returning" r2 with | Except.error e => Except.error e | Except.ok r3 => match parseTypeAux (f + 1) r3 with | Except.error e => Except.error e | Except.ok (rt, r4) => match expectDot r4 with | Except.error e => Except.error e | Except.ok r5 => match parseStmtsAux (f + 1) r5 [] with | Except.error e => Except.error e | Except.ok (bd, r6) => match expectWord "Done" r6 with | Except.error e => Except.error e | Except.ok r7 => match expectDot r7 with | Except.error e => Except.error e | Except.ok r8 => parseProgramAux f r8 recs chs (⟨fn, ps, rt, bd⟩ :: fns)
          else Except.error _) = Except.ok p at h
        apply bool_cases_sh (strEq s "A" || strEq s "An")
        · intro ha; rw [ha, ite_true_sh] at h
          cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
            rw [h1, prod_eta p1] at h; (try dsimp only at h); have hr1 := expectIdent_noNul hts.2 h1
            cases hr1' : p1.2 with
            | nil => rw [hr1'] at h; cases h
            | cons t1 r2 =>
              rw [hr1'] at h hr1; (try dsimp only at h)
              cases t1 with
              | tCount _ => cases h | tText _ => cases h | tDot => cases h | tComma => cases h
              | tLParen => cases h | tRParen => cases h | tAposS => cases h
              | tWord w =>
                (try dsimp only at h)
                apply bool_cases_sh (strEq w "has")
                · intro hh; rw [hh, ite_true_sh] at h
                  cases h2 : parseFieldDecls (f + 1) r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
                    rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectDot p2.2 with | error _ => rw [h3] at h; cases h | ok r4 =>
                      rw [h3] at h; (try dsimp only at h); (try dsimp only at h); exact ih r4 (⟨p1.1, p2.1⟩ :: recs) chs fns p (expectDot_noNul (parseFieldDecls_noNul (f + 1) hr1.2 h2) h3) hfns h
                · intro hh; rw [hh, ite_false_sh] at h
                  apply bool_cases_sh (strEq w "can")
                  · intro hc; rw [hc, ite_true_sh] at h
                    cases h2 : expectWord "be" r2 with | error _ => rw [h2] at h; cases h | ok r3 =>
                      rw [h2] at h; (try dsimp only at h); cases h3 : parseVariantDecls (f + 1) r3 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                        rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectDot p3.2 with | error _ => rw [h4] at h; cases h | ok r5 =>
                          rw [h4] at h; (try dsimp only at h); (try dsimp only at h); exact ih r5 recs (⟨p1.1, p3.1⟩ :: chs) fns p (expectDot_noNul (parseVariantDecls_noNul (f + 1) (expectWord_noNul hr1.2 h2) h3) h4) hfns h
                  · intro hc; rw [hc, ite_false_sh] at h; cases h
        · intro ha; rw [ha, ite_false_sh] at h
          apply bool_cases_sh (strEq s "To")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); have hr1 := expectIdent_noNul hts.2 h1
              have hps : ∀ (ps : List (String × FType)) (r2 : List Token),
                  (match p1.2 with | .tWord w :: r2' => if strEq w "with" then parseFieldDecls (f + 1) r2' [] else Except.ok ([], p1.2) | [] => Except.ok ([], []) | .tCount _ :: _ => Except.ok ([], p1.2) | .tText _ :: _ => Except.ok ([], p1.2) | .tDot :: _ => Except.ok ([], p1.2) | .tComma :: _ => Except.ok ([], p1.2) | .tLParen :: _ => Except.ok ([], p1.2) | .tRParen :: _ => Except.ok ([], p1.2) | .tAposS :: _ => Except.ok ([], p1.2)) = Except.ok (ps, r2) → ToksNoNul r2 := by
                intro ps r2 hp
                cases hr1' : p1.2 with
                | nil => rw [hr1'] at hp; cases hp; exact trivial
                | cons t1 r2' =>
                  rw [hr1'] at hp hr1
                  cases t1 with
                  | tCount _ => cases hp; exact hr1 | tText _ => cases hp; exact hr1 | tDot => cases hp; exact hr1
                  | tComma => cases hp; exact hr1 | tLParen => cases hp; exact hr1 | tRParen => cases hp; exact hr1 | tAposS => cases hp; exact hr1
                  | tWord w =>
                    (try dsimp only at hp)
                    apply bool_cases_sh (strEq w "with")
                    · intro hw; rw [hw, ite_true_sh] at hp; exact parseFieldDecls_noNul (f + 1) hr1.2 hp
                    · intro hw; rw [hw, ite_false_sh] at hp; cases hp; exact hr1
              cases hp : (match p1.2 with | .tWord w :: r2' => if strEq w "with" then parseFieldDecls (f + 1) r2' [] else Except.ok ([], p1.2) | [] => Except.ok ([], []) | .tCount _ :: _ => Except.ok ([], p1.2) | .tText _ :: _ => Except.ok ([], p1.2) | .tDot :: _ => Except.ok ([], p1.2) | .tComma :: _ => Except.ok ([], p1.2) | .tLParen :: _ => Except.ok ([], p1.2) | .tRParen :: _ => Except.ok ([], p1.2) | .tAposS :: _ => Except.ok ([], p1.2)) with
              | error _ => rw [hp] at h; cases h
              | ok p2 =>
                rw [hp, prod_eta p2] at h; (try dsimp only at h)
                cases h3 : expectWord "returning" p2.2 with | error _ => rw [h3] at h; cases h | ok r3 =>
                  rw [h3] at h; (try dsimp only at h); cases h4 : parseTypeAux (f + 1) r3 with | error _ => rw [h4] at h; cases h | ok p4 =>
                    rw [h4, prod_eta p4] at h; (try dsimp only at h); cases h5 : expectDot p4.2 with | error _ => rw [h5] at h; cases h | ok r5 =>
                      rw [h5] at h; (try dsimp only at h); cases h6 : parseStmtsAux (f + 1) r5 [] with | error _ => rw [h6] at h; cases h | ok p6 =>
                        rw [h6, prod_eta p6] at h; (try dsimp only at h); cases h7 : expectWord "Done" p6.2 with | error _ => rw [h7] at h; cases h | ok r7 =>
                          rw [h7] at h; (try dsimp only at h); cases h8 : expectDot r7 with | error _ => rw [h8] at h; cases h | ok r8 =>
                            rw [h8] at h; (try dsimp only at h); (try dsimp only at h)
                            have hr5 := expectDot_noNul (parseTypeAux_noNul (f + 1) (expectWord_noNul (hps p2.1 p2.2 hp) h3) h4) h5
                            have ⟨hbd, hr6⟩ := (parseStmt_noNul_mutual (f + 1)).1 r5 [] p6.1 p6.2 hr5 trivial h6
                            exact ih r8 recs chs (⟨p1.1, p2.1, p4.1, p6.1⟩ :: fns) p (expectDot_noNul (expectWord_noNul hr6 h7) h8) ⟨hbd, hfns⟩ h
          · intro ht; rw [ht, ite_false_sh] at h; cases h

theorem parseTokens_preserves_noNul (ts : List Token) (p : Program)
    (hts : ToksNoNul ts) (h : parseTokens ts = Except.ok p) : ProgNoNul p :=
  parseProgramAux_noNul (ts.length * 4 + 16) ts [] [] [] p hts trivial h

/-! ### 2. Fast `lookupFn` Receipts & Encoding / Value Helpers -/

private theorem lk_tok_is_word : lookupFn selfHostFns "tok_is_word" = some fn_tok_is_word := lkFn_tok_is_word
private theorem lk_expect_word : lookupFn selfHostFns "expect_word" = some fn_expect_word := lkFn_expect_word
private theorem lk_expect_dot : lookupFn selfHostFns "expect_dot" = some fn_expect_dot := lkFn_expect_dot
private theorem lk_expect_rparen : lookupFn selfHostFns "expect_rparen" = some fn_expect_rparen := lkFn_expect_rparen
private theorem lk_expect_ident : lookupFn selfHostFns "expect_ident" = some fn_expect_ident := lkFn_expect_ident
private theorem lk_expect_count : lookupFn selfHostFns "expect_count" = some fn_expect_count := lkFn_expect_count
private theorem lk_parse_type : lookupFn selfHostFns "parse_type" = some fn_parse_type := lkFn_parse_type
private theorem lk_unary_tag_of : lookupFn selfHostFns "unary_tag_of" = some fn_unary_tag_of := lkFn_unary_tag_of
private theorem lk_unary_needs_of : lookupFn selfHostFns "unary_needs_of" = some fn_unary_needs_of := lkFn_unary_needs_of
private theorem lk_mul_tag_of : lookupFn selfHostFns "mul_tag_of" = some fn_mul_tag_of := lkFn_mul_tag_of
private theorem lk_add_tag_of : lookupFn selfHostFns "add_tag_of" = some fn_add_tag_of := lkFn_add_tag_of
private theorem lk_cmp_tag_of : lookupFn selfHostFns "cmp_tag_of" = some fn_cmp_tag_of := lkFn_cmp_tag_of
private theorem lk_peek_word : lookupFn selfHostFns "peek_word" = some fn_peek_word := lkFn_peek_word
private theorem lk_parse_expr : lookupFn selfHostFns "parse_expr" = some fn_parse_expr := lkFn_parse_expr
private theorem lk_parse_or : lookupFn selfHostFns "parse_or" = some fn_parse_or := lkFn_parse_or
private theorem lk_parse_and : lookupFn selfHostFns "parse_and" = some fn_parse_and := lkFn_parse_and
private theorem lk_parse_cmp : lookupFn selfHostFns "parse_cmp" = some fn_parse_cmp := lkFn_parse_cmp
private theorem lk_parse_add : lookupFn selfHostFns "parse_add" = some fn_parse_add := lkFn_parse_add
private theorem lk_parse_mul : lookupFn selfHostFns "parse_mul" = some fn_parse_mul := lkFn_parse_mul
private theorem lk_parse_unary : lookupFn selfHostFns "parse_unary" = some fn_parse_unary := lkFn_parse_unary
private theorem lk_parse_postfix : lookupFn selfHostFns "parse_postfix" = some fn_parse_postfix := lkFn_parse_postfix
private theorem lk_parse_and_expr_list : lookupFn selfHostFns "parse_and_expr_list" = some fn_parse_and_expr_list := lkFn_parse_and_expr_list
private theorem lk_parse_record_args : lookupFn selfHostFns "parse_record_args" = some fn_parse_record_args := lkFn_parse_record_args
private theorem lk_parse_atom : lookupFn selfHostFns "parse_atom" = some fn_parse_atom := lkFn_parse_atom
private theorem lk_parse_word_atom : lookupFn selfHostFns "parse_word_atom" = some fn_parse_word_atom := lkFn_parse_word_atom
private theorem lk_parse_prefix_bin : lookupFn selfHostFns "parse_prefix_bin" = some fn_parse_prefix_bin := lkFn_parse_prefix_bin
private theorem lk_parse_binders : lookupFn selfHostFns "parse_binders" = some fn_parse_binders := lkFn_parse_binders
private theorem lk_parse_stmts : lookupFn selfHostFns "parse_stmts" = some fn_parse_stmts := lkFn_parse_stmts
private theorem lk_parse_check_arms : lookupFn selfHostFns "parse_check_arms" = some fn_parse_check_arms := lkFn_parse_check_arms
private theorem lk_parse_stmt : lookupFn selfHostFns "parse_stmt" = some fn_parse_stmt := lkFn_parse_stmt
private theorem lk_parse_field_decls : lookupFn selfHostFns "parse_field_decls" = some fn_parse_field_decls := lkFn_parse_field_decls
private theorem lk_parse_variants : lookupFn selfHostFns "parse_variants" = some fn_parse_variants := lkFn_parse_variants
private theorem lk_parse_program : lookupFn selfHostFns "parse_program" = some fn_parse_program := lkFn_parse_program

private theorem encExprList_eq_map : ∀ es : List Expr, encExprList es = es.map encExpr
  | [] => rfl
  | e :: rest => congrArg (List.cons (encExpr e)) (encExprList_eq_map rest)

private theorem encExprList_reverse (es : List Expr) :
    (encExprList es).reverse = encExprList es.reverse := by
  rw [encExprList_eq_map, encExprList_eq_map, list_map_reverse]

private def encFieldExpr (p : String × Expr) : SFTVal :=
  .vRecord "FieldExpr" [("name", .vText p.1), ("val", encExpr p.2)]

private theorem encFieldExprs_eq_map : ∀ fs : List (String × Expr), encFieldExprs fs = fs.map encFieldExpr
  | [] => rfl
  | (k, e) :: rest => congrArg (List.cons (encFieldExpr (k, e))) (encFieldExprs_eq_map rest)

private theorem encFieldExprs_reverse (fs : List (String × Expr)) :
    (encFieldExprs fs).reverse = encFieldExprs fs.reverse := by
  rw [encFieldExprs_eq_map, encFieldExprs_eq_map, list_map_reverse]

private theorem encStmts_eq_map : ∀ ss : List Stmt, encStmts ss = ss.map encStmt
  | [] => rfl
  | s :: rest => congrArg (List.cons (encStmt s)) (encStmts_eq_map rest)

private theorem encStmts_reverse (ss : List Stmt) :
    (encStmts ss).reverse = encStmts ss.reverse := by
  rw [encStmts_eq_map, encStmts_eq_map, list_map_reverse]

private def encCheckArm (a : String × List String × List Stmt) : SFTVal :=
  .vRecord "CheckArm" [("variant", .vText a.1), ("binders", .vList (a.2.1.map .vText)), ("body", .vList (encStmts a.2.2))]

private theorem encCheckArms_eq_map : ∀ arms : List (String × List String × List Stmt),
    encCheckArms arms = arms.map encCheckArm
  | [] => rfl
  | (vn, bs, bd) :: rest => congrArg (List.cons (encCheckArm (vn, bs, bd))) (encCheckArms_eq_map rest)

private theorem encCheckArms_reverse (arms : List (String × List String × List Stmt)) :
    (encCheckArms arms).reverse = encCheckArms arms.reverse := by
  rw [encCheckArms_eq_map, encCheckArms_eq_map, list_map_reverse]

private theorem textEmpty_false_of_strEq (s k : String)
    (hk : decide (k.toByteArray.size = 0) = false) (h : strEq s k = true) :
    decide (s.toByteArray.size = 0) = false := by
  have heq : s = k := (strEq_eq_true_iff s k).mp h
  cases heq; exact hk

private theorem partFromCounts_ok_gt_false {c1 c2 : Count} {p : Part}
    (h : partFromCounts c1 c2 = Except.ok p) : decide (c2.val < c1.val) = false := by
  unfold partFromCounts at h
  cases hd : decide (c1.val ≤ c2.val) with
  | false => rw [dite_eq_right (of_decide_eq_false hd)] at h; cases h
  | true => exact decide_eq_false (Nat.not_lt_of_ge (of_decide_eq_true hd))

private theorem unOpTag_nonEmpty (op : UnOp) : decide ((unOpTag op).toByteArray.size = 0) = false := by
  cases op <;> rfl

private theorem binOpTag_nonEmpty (op : BinOp) : decide ((binOpTag op).toByteArray.size = 0) = false := by
  cases op <;> rfl

/-! ### 3. Leaf Token, Tag, & Type Parser Equivalence -/

private def peekWordSpec : List Token → String
  | .tWord s :: _ => s
  | [] => ""
  | .tCount _ :: _ => ""
  | .tText _ :: _ => ""
  | .tDot :: _ => ""
  | .tComma :: _ => ""
  | .tLParen :: _ => ""
  | .tRParen :: _ => ""
  | .tAposS :: _ => ""

private theorem ev_tok_is_word (tok : Token) (target : String) :
    EvPureCall "tok_is_word" [encTok tok, .vText target] (.vBool (isWordTok target tok)) := fun io => by
  refine evCall_of_body lk_tok_is_word rfl (evStmts_pure ?_)
  cases tok <;> rfl

private theorem ev_expect_word (target : String) (ts rest : List Token)
    (h : expectWord target ts = Except.ok rest) :
    EvPureCall "expect_word" [.vText target, encToks ts] (.vChoice "RestRes" "RestOk" [encToks rest]) := fun io => by
  cases ts with
  | nil => cases h
  | cons tok r =>
    change (if isWordTok target tok = true then Except.ok r else _) = Except.ok rest at h
    apply bool_cases_sh (isWordTok target tok)
    · intro ht
      rw [ht, ite_true_sh] at h; cases h
      refine evCall_of_body lk_expect_word rfl ?_
      refine evStmts_skip_if (evExpr_pure rfl) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (by rw [← ht]; exact ev_tok_is_word tok target io)) (evStmts_pure rfl))
    · intro hf; rw [hf, ite_false_sh] at h; cases h

private theorem ev_expect_dot (ts rest : List Token) (h : expectDot ts = Except.ok rest) :
    EvPureCall "expect_dot" [encToks ts] (.vChoice "RestRes" "RestOk" [encToks rest]) := fun io => by
  cases ts with
  | nil => cases h
  | cons tok r =>
    cases tok with
    | tDot => cases h; exact evCall_of_body lk_expect_dot rfl (evStmts_pure rfl)
    | tWord _ => cases h | tCount _ => cases h | tText _ => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem ev_expect_rparen (ts rest : List Token) (h : expectRParen ts = Except.ok rest) :
    EvPureCall "expect_rparen" [encToks ts] (.vChoice "RestRes" "RestOk" [encToks rest]) := fun io => by
  cases ts with
  | nil => cases h
  | cons tok r =>
    cases tok with
    | tRParen => cases h; exact evCall_of_body lk_expect_rparen rfl (evStmts_pure rfl)
    | tWord _ => cases h | tCount _ => cases h | tText _ => cases h
    | tDot => cases h | tComma => cases h | tLParen => cases h | tAposS => cases h

private theorem ev_expect_ident (ts : List Token) (s : String) (rest : List Token)
    (h : expectIdent ts = Except.ok (s, rest)) :
    EvPureCall "expect_ident" [encToks ts] (.vChoice "IdentRes" "IdentOk" [.vText s, encToks rest]) := fun io => by
  cases ts with
  | nil => cases h
  | cons tok r =>
    cases tok with
    | tWord w => cases h; exact evCall_of_body lk_expect_ident rfl (evStmts_pure rfl)
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem ev_expect_count (ts : List Token) (c : Count) (rest : List Token)
    (h : expectCountTok ts = Except.ok (c, rest)) :
    EvPureCall "expect_count" [encToks ts] (.vChoice "CountRes" "CountOk" [.vCount c, encToks rest]) := fun io => by
  cases ts with
  | nil => cases h
  | cons tok r =>
    cases tok with
    | tCount v => cases h; exact evCall_of_body lk_expect_count rfl (evStmts_pure rfl)
    | tWord _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h

private theorem ev_peek_word (ts : List Token) :
    EvPureCall "peek_word" [encToks ts] (.vText (peekWordSpec ts)) := fun io => by
  refine evCall_of_body lk_peek_word rfl (evStmts_pure ?_)
  cases ts with
  | nil => rfl
  | cons tok _ => cases tok <;> rfl

private theorem ev_parse_type (fuel : Nat) :
    ∀ (ts : List Token) (ty : FType) (rest : List Token),
      parseTypeAux fuel ts = Except.ok (ty, rest) →
      EvPureCall "parse_type" [encToks ts] (.vChoice "TypeRes" "TypeOk" [encFType ty, encToks rest]) := by
  induction fuel with
  | zero => intro _ _ _ h; cases h
  | succ f ih =>
    intro ts ty rest h io
    cases ts with
    | nil => cases h
    | cons t r =>
      cases t with
      | tCount _ => cases h | tText _ => cases h | tDot => cases h
      | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
      | tWord s =>
        change (if strEq s "Count" = true then Except.ok (.tCount, r)
          else if strEq s "Part" = true then Except.ok (.tPart, r)
          else if strEq s "Ratio" = true then Except.ok (.tRatio, r)
          else if strEq s "Scalar" = true then Except.ok (.tScalar, r)
          else if strEq s "Bool" = true then Except.ok (.tBool, r)
          else if strEq s "Text" = true then Except.ok (.tText, r)
          else if strEq s "List" = true then
            match expectWord "of" r with | Except.error e => Except.error e | Except.ok r1 => match parseTypeAux f r1 with | Except.error e => Except.error e | Except.ok (inner, r2) => Except.ok (.tList inner, r2)
          else Except.ok (.tRecord s, r)) = Except.ok (ty, rest) at h
        refine evCall_of_body lk_parse_type rfl ?_
        refine evStmts_skip_if (evExpr_pure rfl) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident (.tWord s :: r) s r rfl io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        apply bool_cases_sh (strEq s "Count")
        · intro h1; rw [h1, ite_true_sh] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Count"), io) = _; rw [h1])) (evStmts_pure rfl))
        intro h1; rw [h1, ite_false_sh] at h
        refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Count"), io) = _; rw [h1])) ?_
        apply bool_cases_sh (strEq s "Part")
        · intro h2; rw [h2, ite_true_sh] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Part"), io) = _; rw [h2])) (evStmts_pure rfl))
        intro h2; rw [h2, ite_false_sh] at h
        refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Part"), io) = _; rw [h2])) ?_
        apply bool_cases_sh (strEq s "Ratio")
        · intro h3; rw [h3, ite_true_sh] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Ratio"), io) = _; rw [h3])) (evStmts_pure rfl))
        intro h3; rw [h3, ite_false_sh] at h
        refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Ratio"), io) = _; rw [h3])) ?_
        apply bool_cases_sh (strEq s "Scalar")
        · intro h4; rw [h4, ite_true_sh] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Scalar"), io) = _; rw [h4])) (evStmts_pure rfl))
        intro h4; rw [h4, ite_false_sh] at h
        refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Scalar"), io) = _; rw [h4])) ?_
        apply bool_cases_sh (strEq s "Bool")
        · intro h5; rw [h5, ite_true_sh] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Bool"), io) = _; rw [h5])) (evStmts_pure rfl))
        intro h5; rw [h5, ite_false_sh] at h
        refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Bool"), io) = _; rw [h5])) ?_
        apply bool_cases_sh (strEq s "Text")
        · intro h6; rw [h6, ite_true_sh] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Text"), io) = _; rw [h6])) (evStmts_pure rfl))
        intro h6; rw [h6, ite_false_sh] at h
        refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "Text"), io) = _; rw [h6])) ?_
        apply bool_cases_sh (strEq s "List")
        · intro h7; rw [h7, ite_true_sh] at h
          cases hof : expectWord "of" r with | error _ => rw [hof] at h; cases h | ok r1 =>
            rw [hof] at h; (try dsimp only at h); (try dsimp only at h)
            cases hi : parseTypeAux f r1 with | error _ => rw [hi] at h; cases h | ok p =>
              rw [hi, prod_eta p] at h; cases h
              refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "List"), io) = _; rw [h7])) ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "of" r r1 hof io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ih r1 p.1 p.2 hi io))) ?_
              exact evStmts_pure rfl
        · intro h7; rw [h7, ite_false_sh] at h; cases h
          refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "List"), io) = _; rw [h7])) ?_
          exact evStmts_pure rfl

private theorem ev_unary_tag_of (w : String) :
    EvPureCall "unary_tag_of" [.vText w]
      (.vText (match parseUnaryWord? w with | some (op, _) => unOpTag op | none => "")) := fun io => by
  refine evCall_of_body lk_unary_tag_of rfl ?_
  unfold parseUnaryWord?
  apply bool_cases_sh (strEq w "not")
  · intro h1; rw [h1, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "not"), io) = _; rw [h1])) (evStmts_pure rfl))
  intro h1; rw [h1, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "not"), io) = _; rw [h1])) ?_
  apply bool_cases_sh (strEq w "fold")
  · intro h2; rw [h2, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "fold"), io) = _; rw [h2])) (evStmts_pure rfl))
  intro h2; rw [h2, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "fold"), io) = _; rw [h2])) ?_
  apply bool_cases_sh (strEq w "lower_preimage")
  · intro h3; rw [h3, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "lower_preimage"), io) = _; rw [h3])) (evStmts_pure rfl))
  intro h3; rw [h3, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "lower_preimage"), io) = _; rw [h3])) ?_
  apply bool_cases_sh (strEq w "upper_preimage")
  · intro h4; rw [h4, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "upper_preimage"), io) = _; rw [h4])) (evStmts_pure rfl))
  intro h4; rw [h4, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "upper_preimage"), io) = _; rw [h4])) ?_
  apply bool_cases_sh (strEq w "mirror")
  · intro h5; rw [h5, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "mirror"), io) = _; rw [h5])) (evStmts_pure rfl))
  intro h5; rw [h5, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "mirror"), io) = _; rw [h5])) ?_
  apply bool_cases_sh (strEq w "is_proper")
  · intro h6; rw [h6, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "is_proper"), io) = _; rw [h6])) (evStmts_pure rfl))
  intro h6; rw [h6, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "is_proper"), io) = _; rw [h6])) ?_
  apply bool_cases_sh (strEq w "part_num")
  · intro h7; rw [h7, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "part_num"), io) = _; rw [h7])) (evStmts_pure rfl))
  intro h7; rw [h7, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "part_num"), io) = _; rw [h7])) ?_
  apply bool_cases_sh (strEq w "part_den")
  · intro h8; rw [h8, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "part_den"), io) = _; rw [h8])) (evStmts_pure rfl))
  intro h8; rw [h8, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "part_den"), io) = _; rw [h8])) ?_
  apply bool_cases_sh (strEq w "part_to_ratio")
  · intro h9; rw [h9, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "part_to_ratio"), io) = _; rw [h9])) (evStmts_pure rfl))
  intro h9; rw [h9, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "part_to_ratio"), io) = _; rw [h9])) ?_
  apply bool_cases_sh (strEq w "ratio_num")
  · intro h10; rw [h10, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "ratio_num"), io) = _; rw [h10])) (evStmts_pure rfl))
  intro h10; rw [h10, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "ratio_num"), io) = _; rw [h10])) ?_
  apply bool_cases_sh (strEq w "ratio_den")
  · intro h11; rw [h11, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "ratio_den"), io) = _; rw [h11])) (evStmts_pure rfl))
  intro h11; rw [h11, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "ratio_den"), io) = _; rw [h11])) ?_
  apply bool_cases_sh (strEq w "reciprocal")
  · intro h12; rw [h12, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "reciprocal"), io) = _; rw [h12])) (evStmts_pure rfl))
  intro h12; rw [h12, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "reciprocal"), io) = _; rw [h12])) ?_
  apply bool_cases_sh (strEq w "forward")
  · intro h13; rw [h13, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "forward"), io) = _; rw [h13])) (evStmts_pure rfl))
  intro h13; rw [h13, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "forward"), io) = _; rw [h13])) ?_
  apply bool_cases_sh (strEq w "counter")
  · intro h14; rw [h14, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "counter"), io) = _; rw [h14])) (evStmts_pure rfl))
  intro h14; rw [h14, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "counter"), io) = _; rw [h14])) ?_
  apply bool_cases_sh (strEq w "negate")
  · intro h15; rw [h15, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "negate"), io) = _; rw [h15])) (evStmts_pure rfl))
  intro h15; rw [h15, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "negate"), io) = _; rw [h15])) ?_
  apply bool_cases_sh (strEq w "is_empty_one")
  · intro h16; rw [h16, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "is_empty_one"), io) = _; rw [h16])) (evStmts_pure rfl))
  intro h16; rw [h16, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "is_empty_one"), io) = _; rw [h16])) ?_
  apply bool_cases_sh (strEq w "show")
  · intro h17; rw [h17, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "show"), io) = _; rw [h17])) (evStmts_pure rfl))
  intro h17; rw [h17, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "show"), io) = _; rw [h17])) ?_
  apply bool_cases_sh (strEq w "text_empty")
  · intro h18; rw [h18, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "text_empty"), io) = _; rw [h18])) (evStmts_pure rfl))
  intro h18; rw [h18, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "text_empty"), io) = _; rw [h18])) ?_
  apply bool_cases_sh (strEq w "list_empty")
  · intro h19; rw [h19, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_empty"), io) = _; rw [h19])) (evStmts_pure rfl))
  intro h19; rw [h19, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_empty"), io) = _; rw [h19])) ?_
  apply bool_cases_sh (strEq w "char_from_code")
  · intro h20; rw [h20, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "char_from_code"), io) = _; rw [h20])) (evStmts_pure rfl))
  intro h20; rw [h20, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "char_from_code"), io) = _; rw [h20])) ?_
  apply bool_cases_sh (strEq w "list_head")
  · intro h21; rw [h21, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_head"), io) = _; rw [h21])) (evStmts_pure rfl))
  intro h21; rw [h21, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_head"), io) = _; rw [h21])) ?_
  apply bool_cases_sh (strEq w "list_tail")
  · intro h22; rw [h22, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_tail"), io) = _; rw [h22])) (evStmts_pure rfl))
  intro h22; rw [h22, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_tail"), io) = _; rw [h22])) ?_
  apply bool_cases_sh (strEq w "list_reverse")
  · intro h23; rw [h23, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_reverse"), io) = _; rw [h23])) (evStmts_pure rfl))
  intro h23; rw [h23, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "list_reverse"), io) = _; rw [h23])) ?_
  apply bool_cases_sh (strEq w "text_join")
  · intro h24; rw [h24, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "text_join"), io) = _; rw [h24])) (evStmts_pure rfl))
  intro h24; rw [h24, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "text_join"), io) = _; rw [h24])) ?_
  exact evStmts_pure rfl

private theorem parseUnaryWord_nonEmpty (w : String) (op : UnOp) (needsOf : Bool)
    (h : parseUnaryWord? w = some (op, needsOf)) :
    decide (w.toByteArray.size = 0) = false := by
  unfold parseUnaryWord? at h
  apply bool_cases_sh (strEq w "not"); · intro h1; exact textEmpty_false_of_strEq w "not" rfl h1
  intro h1; rw [h1, ite_false_sh] at h
  apply bool_cases_sh (strEq w "fold"); · intro h2; exact textEmpty_false_of_strEq w "fold" rfl h2
  intro h2; rw [h2, ite_false_sh] at h
  apply bool_cases_sh (strEq w "lower_preimage"); · intro h3; exact textEmpty_false_of_strEq w "lower_preimage" rfl h3
  intro h3; rw [h3, ite_false_sh] at h
  apply bool_cases_sh (strEq w "upper_preimage"); · intro h4; exact textEmpty_false_of_strEq w "upper_preimage" rfl h4
  intro h4; rw [h4, ite_false_sh] at h
  apply bool_cases_sh (strEq w "mirror"); · intro h5; exact textEmpty_false_of_strEq w "mirror" rfl h5
  intro h5; rw [h5, ite_false_sh] at h
  apply bool_cases_sh (strEq w "is_proper"); · intro h6; exact textEmpty_false_of_strEq w "is_proper" rfl h6
  intro h6; rw [h6, ite_false_sh] at h
  apply bool_cases_sh (strEq w "part_num"); · intro h7; exact textEmpty_false_of_strEq w "part_num" rfl h7
  intro h7; rw [h7, ite_false_sh] at h
  apply bool_cases_sh (strEq w "part_den"); · intro h8; exact textEmpty_false_of_strEq w "part_den" rfl h8
  intro h8; rw [h8, ite_false_sh] at h
  apply bool_cases_sh (strEq w "part_to_ratio"); · intro h9; exact textEmpty_false_of_strEq w "part_to_ratio" rfl h9
  intro h9; rw [h9, ite_false_sh] at h
  apply bool_cases_sh (strEq w "ratio_num"); · intro h10; exact textEmpty_false_of_strEq w "ratio_num" rfl h10
  intro h10; rw [h10, ite_false_sh] at h
  apply bool_cases_sh (strEq w "ratio_den"); · intro h11; exact textEmpty_false_of_strEq w "ratio_den" rfl h11
  intro h11; rw [h11, ite_false_sh] at h
  apply bool_cases_sh (strEq w "reciprocal"); · intro h12; exact textEmpty_false_of_strEq w "reciprocal" rfl h12
  intro h12; rw [h12, ite_false_sh] at h
  apply bool_cases_sh (strEq w "forward"); · intro h13; exact textEmpty_false_of_strEq w "forward" rfl h13
  intro h13; rw [h13, ite_false_sh] at h
  apply bool_cases_sh (strEq w "counter"); · intro h14; exact textEmpty_false_of_strEq w "counter" rfl h14
  intro h14; rw [h14, ite_false_sh] at h
  apply bool_cases_sh (strEq w "negate"); · intro h15; exact textEmpty_false_of_strEq w "negate" rfl h15
  intro h15; rw [h15, ite_false_sh] at h
  apply bool_cases_sh (strEq w "is_empty_one"); · intro h16; exact textEmpty_false_of_strEq w "is_empty_one" rfl h16
  intro h16; rw [h16, ite_false_sh] at h
  apply bool_cases_sh (strEq w "show"); · intro h17; exact textEmpty_false_of_strEq w "show" rfl h17
  intro h17; rw [h17, ite_false_sh] at h
  apply bool_cases_sh (strEq w "text_empty"); · intro h18; exact textEmpty_false_of_strEq w "text_empty" rfl h18
  intro h18; rw [h18, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_empty"); · intro h19; exact textEmpty_false_of_strEq w "list_empty" rfl h19
  intro h19; rw [h19, ite_false_sh] at h
  apply bool_cases_sh (strEq w "char_from_code"); · intro h20; exact textEmpty_false_of_strEq w "char_from_code" rfl h20
  intro h20; rw [h20, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_head"); · intro h21; exact textEmpty_false_of_strEq w "list_head" rfl h21
  intro h21; rw [h21, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_tail"); · intro h22; exact textEmpty_false_of_strEq w "list_tail" rfl h22
  intro h22; rw [h22, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_reverse"); · intro h23; exact textEmpty_false_of_strEq w "list_reverse" rfl h23
  intro h23; rw [h23, ite_false_sh] at h
  apply bool_cases_sh (strEq w "text_join"); · intro h24; exact textEmpty_false_of_strEq w "text_join" rfl h24
  intro h24; rw [h24, ite_false_sh] at h; cases h

private theorem ev_unary_needs_of (w : String) (op : UnOp) (needsOf : Bool)
    (h : parseUnaryWord? w = some (op, needsOf)) :
    EvPureCall "unary_needs_of" [.vText w] (.vBool needsOf) := fun io => by
  unfold parseUnaryWord? at h
  apply bool_cases_sh (strEq w "not"); · intro h1; cases (strEq_eq_true_iff w "not").mp h1; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h1; rw [h1, ite_false_sh] at h
  apply bool_cases_sh (strEq w "fold"); · intro h2; cases (strEq_eq_true_iff w "fold").mp h2; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h2; rw [h2, ite_false_sh] at h
  apply bool_cases_sh (strEq w "lower_preimage"); · intro h3; cases (strEq_eq_true_iff w "lower_preimage").mp h3; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h3; rw [h3, ite_false_sh] at h
  apply bool_cases_sh (strEq w "upper_preimage"); · intro h4; cases (strEq_eq_true_iff w "upper_preimage").mp h4; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h4; rw [h4, ite_false_sh] at h
  apply bool_cases_sh (strEq w "mirror"); · intro h5; cases (strEq_eq_true_iff w "mirror").mp h5; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h5; rw [h5, ite_false_sh] at h
  apply bool_cases_sh (strEq w "is_proper"); · intro h6; cases (strEq_eq_true_iff w "is_proper").mp h6; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h6; rw [h6, ite_false_sh] at h
  apply bool_cases_sh (strEq w "part_num"); · intro h7; cases (strEq_eq_true_iff w "part_num").mp h7; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h7; rw [h7, ite_false_sh] at h
  apply bool_cases_sh (strEq w "part_den"); · intro h8; cases (strEq_eq_true_iff w "part_den").mp h8; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h8; rw [h8, ite_false_sh] at h
  apply bool_cases_sh (strEq w "part_to_ratio"); · intro h9; cases (strEq_eq_true_iff w "part_to_ratio").mp h9; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h9; rw [h9, ite_false_sh] at h
  apply bool_cases_sh (strEq w "ratio_num"); · intro h10; cases (strEq_eq_true_iff w "ratio_num").mp h10; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h10; rw [h10, ite_false_sh] at h
  apply bool_cases_sh (strEq w "ratio_den"); · intro h11; cases (strEq_eq_true_iff w "ratio_den").mp h11; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h11; rw [h11, ite_false_sh] at h
  apply bool_cases_sh (strEq w "reciprocal"); · intro h12; cases (strEq_eq_true_iff w "reciprocal").mp h12; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h12; rw [h12, ite_false_sh] at h
  apply bool_cases_sh (strEq w "forward"); · intro h13; cases (strEq_eq_true_iff w "forward").mp h13; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h13; rw [h13, ite_false_sh] at h
  apply bool_cases_sh (strEq w "counter"); · intro h14; cases (strEq_eq_true_iff w "counter").mp h14; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h14; rw [h14, ite_false_sh] at h
  apply bool_cases_sh (strEq w "negate"); · intro h15; cases (strEq_eq_true_iff w "negate").mp h15; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h15; rw [h15, ite_false_sh] at h
  apply bool_cases_sh (strEq w "is_empty_one"); · intro h16; cases (strEq_eq_true_iff w "is_empty_one").mp h16; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h16; rw [h16, ite_false_sh] at h
  apply bool_cases_sh (strEq w "show"); · intro h17; cases (strEq_eq_true_iff w "show").mp h17; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h17; rw [h17, ite_false_sh] at h
  apply bool_cases_sh (strEq w "text_empty"); · intro h18; cases (strEq_eq_true_iff w "text_empty").mp h18; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h18; rw [h18, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_empty"); · intro h19; cases (strEq_eq_true_iff w "list_empty").mp h19; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h19; rw [h19, ite_false_sh] at h
  apply bool_cases_sh (strEq w "char_from_code"); · intro h20; cases (strEq_eq_true_iff w "char_from_code").mp h20; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h20; rw [h20, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_head"); · intro h21; cases (strEq_eq_true_iff w "list_head").mp h21; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h21; rw [h21, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_tail"); · intro h22; cases (strEq_eq_true_iff w "list_tail").mp h22; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h22; rw [h22, ite_false_sh] at h
  apply bool_cases_sh (strEq w "list_reverse"); · intro h23; cases (strEq_eq_true_iff w "list_reverse").mp h23; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h23; rw [h23, ite_false_sh] at h
  apply bool_cases_sh (strEq w "text_join"); · intro h24; cases (strEq_eq_true_iff w "text_join").mp h24; cases h; exact evCall_of_body lk_unary_needs_of rfl (evStmts_pure rfl)
  intro h24; rw [h24, ite_false_sh] at h; cases h

private def mulTagSpec (ts : List Token) : String :=
  match parseMulOp? ts with | some (op, _) => binOpTag op | none => ""

private theorem ev_mul_tag_of (ts : List Token) :
    EvPureCall "mul_tag_of" [.vText (peekWordSpec ts)] (.vText (mulTagSpec ts)) := fun io => by
  refine evCall_of_body lk_mul_tag_of rfl ?_
  cases ts with
  | nil => exact evStmts_pure rfl
  | cons t r =>
    cases t with
    | tCount _ => exact evStmts_pure rfl | tText _ => exact evStmts_pure rfl | tDot => exact evStmts_pure rfl
    | tComma => exact evStmts_pure rfl | tLParen => exact evStmts_pure rfl | tRParen => exact evStmts_pure rfl | tAposS => exact evStmts_pure rfl
    | tWord s =>
      dsimp only [mulTagSpec, parseMulOp?, peekWordSpec]
      apply bool_cases_sh (strEq s "times")
      · intro h1; rw [h1, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "times"), io) = _; rw [h1])) (evStmts_pure rfl))
      intro h1; rw [h1, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "times"), io) = _; rw [h1])) ?_
      apply bool_cases_sh (strEq s "divided_by")
      · intro h2; rw [h2, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "divided_by"), io) = _; rw [h2])) (evStmts_pure rfl))
      intro h2; rw [h2, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "divided_by"), io) = _; rw [h2])) ?_
      apply bool_cases_sh (strEq s "quotient_by")
      · intro h3; rw [h3, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "quotient_by"), io) = _; rw [h3])) (evStmts_pure rfl))
      intro h3; rw [h3, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "quotient_by"), io) = _; rw [h3])) ?_
      apply bool_cases_sh (strEq s "held_remainder_by")
      · intro h4; rw [h4, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "held_remainder_by"), io) = _; rw [h4])) (evStmts_pure rfl))
      intro h4; rw [h4, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "held_remainder_by"), io) = _; rw [h4])) ?_
      exact evStmts_pure rfl

private def addTagSpec (ts : List Token) : String :=
  match parseAddOp? ts with | some (op, _) => binOpTag op | none => ""

private theorem ev_add_tag_of (ts : List Token) :
    EvPureCall "add_tag_of" [.vText (peekWordSpec ts)] (.vText (addTagSpec ts)) := fun io => by
  refine evCall_of_body lk_add_tag_of rfl ?_
  cases ts with
  | nil => exact evStmts_pure rfl
  | cons t r =>
    cases t with
    | tCount _ => exact evStmts_pure rfl | tText _ => exact evStmts_pure rfl | tDot => exact evStmts_pure rfl
    | tComma => exact evStmts_pure rfl | tLParen => exact evStmts_pure rfl | tRParen => exact evStmts_pure rfl | tAposS => exact evStmts_pure rfl
    | tWord s =>
      dsimp only [addTagSpec, parseAddOp?, peekWordSpec]
      apply bool_cases_sh (strEq s "plus")
      · intro h1; rw [h1, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "plus"), io) = _; rw [h1])) (evStmts_pure rfl))
      intro h1; rw [h1, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "plus"), io) = _; rw [h1])) ?_
      apply bool_cases_sh (strEq s "minus")
      · intro h2; rw [h2, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "minus"), io) = _; rw [h2])) (evStmts_pure rfl))
      intro h2; rw [h2, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "minus"), io) = _; rw [h2])) ?_
      apply bool_cases_sh (strEq s "joined_with")
      · intro h3; rw [h3, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "joined_with"), io) = _; rw [h3])) (evStmts_pure rfl))
      intro h3; rw [h3, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "joined_with"), io) = _; rw [h3])) ?_
      exact evStmts_pure rfl

private def cmpTagSpec (ts : List Token) : String :=
  match parseCmpOp? ts with | some (op, _) => binOpTag op | none => ""

private theorem ev_cmp_tag_of (ts : List Token) :
    EvPureCall "cmp_tag_of" [.vText (peekWordSpec ts)] (.vText (cmpTagSpec ts)) := fun io => by
  refine evCall_of_body lk_cmp_tag_of rfl ?_
  have hEmpty : EvStmts [("w", .vText "")] io fn_cmp_tag_of.body (.ret (.vText "") io) := by
    repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
    exact evStmts_pure rfl
  cases ts with
  | nil => exact hEmpty
  | cons t r =>
    cases t with
    | tCount _ => exact hEmpty | tText _ => exact hEmpty | tDot => exact hEmpty
    | tComma => exact hEmpty | tLParen => exact hEmpty | tRParen => exact hEmpty | tAposS => exact hEmpty
    | tWord s =>
      dsimp only [cmpTagSpec, parseCmpOp?, peekWordSpec]
      apply bool_cases_sh (strEq s "equals")
      · intro h1; rw [h1, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "equals"), io) = _; rw [h1])) (evStmts_pure rfl))
      intro h1; rw [h1, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "equals"), io) = _; rw [h1])) ?_
      apply bool_cases_sh (strEq s "differs_from")
      · intro h2; rw [h2, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "differs_from"), io) = _; rw [h2])) (evStmts_pure rfl))
      intro h2; rw [h2, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "differs_from"), io) = _; rw [h2])) ?_
      apply bool_cases_sh (strEq s "is_below")
      · intro h3; rw [h3, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_below"), io) = _; rw [h3])) (evStmts_pure rfl))
      intro h3; rw [h3, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_below"), io) = _; rw [h3])) ?_
      apply bool_cases_sh (strEq s "is_above")
      · intro h4; rw [h4, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_above"), io) = _; rw [h4])) (evStmts_pure rfl))
      intro h4; rw [h4, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_above"), io) = _; rw [h4])) ?_
      apply bool_cases_sh (strEq s "is_at_most")
      · intro h5; rw [h5, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_at_most"), io) = _; rw [h5])) (evStmts_pure rfl))
      intro h5; rw [h5, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_at_most"), io) = _; rw [h5])) ?_
      apply bool_cases_sh (strEq s "is_at_least")
      · intro h6; rw [h6, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_at_least"), io) = _; rw [h6])) (evStmts_pure rfl))
      intro h6; rw [h6, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_at_least"), io) = _; rw [h6])) ?_
      apply bool_cases_sh (strEq s "is_multiple_of")
      · intro h7; rw [h7, ite_true_sh]; exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_multiple_of"), io) = _; rw [h7])) (evStmts_pure rfl))
      intro h7; rw [h7, ite_false_sh]; refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "is_multiple_of"), io) = _; rw [h7])) ?_
      exact evStmts_pure rfl

private theorem parseMulOp_tail {ts r : List Token} {op : BinOp} (h : parseMulOp? ts = some (op, r)) :
    listTail (ts.map encTok) = Except.ok (r.map encTok) := by
  cases ts with
  | nil => cases h
  | cons t rest =>
    cases t with
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
    | tWord s =>
      change (if strEq s "times" = true then some (.bMul, rest) else if strEq s "divided_by" = true then some (.bDiv, rest) else if strEq s "quotient_by" = true then some (.bQuo, rest) else if strEq s "held_remainder_by" = true then some (.bHeldRem, rest) else none) = some (op, r) at h
      apply bool_cases_sh (strEq s "times"); · intro h1; rw [h1, ite_true_sh] at h; cases h; rfl
      intro h1; rw [h1, ite_false_sh] at h
      apply bool_cases_sh (strEq s "divided_by"); · intro h2; rw [h2, ite_true_sh] at h; cases h; rfl
      intro h2; rw [h2, ite_false_sh] at h
      apply bool_cases_sh (strEq s "quotient_by"); · intro h3; rw [h3, ite_true_sh] at h; cases h; rfl
      intro h3; rw [h3, ite_false_sh] at h
      apply bool_cases_sh (strEq s "held_remainder_by"); · intro h4; rw [h4, ite_true_sh] at h; cases h; rfl
      intro h4; rw [h4, ite_false_sh] at h; cases h

private theorem parseAddOp_tail {ts r : List Token} {op : BinOp} (h : parseAddOp? ts = some (op, r)) :
    listTail (ts.map encTok) = Except.ok (r.map encTok) := by
  cases ts with
  | nil => cases h
  | cons t rest =>
    cases t with
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
    | tWord s =>
      change (if strEq s "plus" = true then some (.bAdd, rest) else if strEq s "minus" = true then some (.bSub, rest) else if strEq s "joined_with" = true then some (.bJoin, rest) else none) = some (op, r) at h
      apply bool_cases_sh (strEq s "plus"); · intro h1; rw [h1, ite_true_sh] at h; cases h; rfl
      intro h1; rw [h1, ite_false_sh] at h
      apply bool_cases_sh (strEq s "minus"); · intro h2; rw [h2, ite_true_sh] at h; cases h; rfl
      intro h2; rw [h2, ite_false_sh] at h
      apply bool_cases_sh (strEq s "joined_with"); · intro h3; rw [h3, ite_true_sh] at h; cases h; rfl
      intro h3; rw [h3, ite_false_sh] at h; cases h

private theorem parseCmpOp_tail {ts r : List Token} {op : BinOp} (h : parseCmpOp? ts = some (op, r)) :
    listTail (ts.map encTok) = Except.ok (r.map encTok) := by
  cases ts with
  | nil => cases h
  | cons t rest =>
    cases t with
    | tCount _ => cases h | tText _ => cases h | tDot => cases h
    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
    | tWord s =>
      change (if strEq s "equals" = true then some (.bEq, rest) else if strEq s "differs_from" = true then some (.bNeq, rest) else if strEq s "is_below" = true then some (.bLt, rest) else if strEq s "is_above" = true then some (.bGt, rest) else if strEq s "is_at_most" = true then some (.bLe, rest) else if strEq s "is_at_least" = true then some (.bGe, rest) else if strEq s "is_multiple_of" = true then some (.bIsMultiple, rest) else none) = some (op, r) at h
      apply bool_cases_sh (strEq s "equals"); · intro h1; rw [h1, ite_true_sh] at h; cases h; rfl
      intro h1; rw [h1, ite_false_sh] at h
      apply bool_cases_sh (strEq s "differs_from"); · intro h2; rw [h2, ite_true_sh] at h; cases h; rfl
      intro h2; rw [h2, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_below"); · intro h3; rw [h3, ite_true_sh] at h; cases h; rfl
      intro h3; rw [h3, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_above"); · intro h4; rw [h4, ite_true_sh] at h; cases h; rfl
      intro h4; rw [h4, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_at_most"); · intro h5; rw [h5, ite_true_sh] at h; cases h; rfl
      intro h5; rw [h5, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_at_least"); · intro h6; rw [h6, ite_true_sh] at h; cases h; rfl
      intro h6; rw [h6, ite_false_sh] at h
      apply bool_cases_sh (strEq s "is_multiple_of"); · intro h7; rw [h7, ite_true_sh] at h; cases h; rfl
      intro h7; rw [h7, ite_false_sh] at h; cases h


/-! ### 4. Expression Parser Equivalence (`ev_parse_expr_mutual`) -/

private def parseOrWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 (stmtCheckArmBody 1 (nthStmt 1 fn_parse_or.body)))

private def parseAndWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 (stmtCheckArmBody 1 (nthStmt 1 fn_parse_and.body)))

private def parseAddWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 (stmtCheckArmBody 1 (nthStmt 1 fn_parse_add.body)))

private def parseMulWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 (stmtCheckArmBody 1 (nthStmt 1 fn_parse_mul.body)))

private def parsePostfixWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 (stmtCheckArmBody 1 (nthStmt 1 fn_parse_postfix.body)))

private def parseAndExprListWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_parse_and_expr_list.body)

private def parseRecordArgsWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_parse_record_args.body)

private theorem ev_parse_prefix_bin_step {fuel : Nat}
    (ihUn : ∀ ts e r, parseUnaryAux fuel ts = Except.ok (e, r) →
      EvPureCall "parse_unary" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r]))
    (op : BinOp) (midKw : String) (ts r1 r2 r3 : List Token) (e1 e2 : Expr)
    (h1 : parseUnaryAux fuel ts = Except.ok (e1, r1))
    (h2 : expectWord midKw r1 = Except.ok r2)
    (h3 : parseUnaryAux fuel r2 = Except.ok (e2, r3)) :
    EvPureCall "parse_prefix_bin" [.vText (binOpTag op), .vText midKw, encToks ts]
      (.vChoice "ExprRes" "ExprOk" [encExpr (.eBin op e1 e2), encToks r3]) := fun io => by
  refine evCall_of_body lk_parse_prefix_bin rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn ts e1 r1 h1 io))) ?_
  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word midKw r1 r2 h2 io))) ?_
  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r2 e2 r3 h3 io))) ?_
  exact evStmts_pure rfl

private theorem ev_parse_word_atom_step {fuel : Nat}
    (ihUn : ∀ ts e r, parseUnaryAux fuel ts = Except.ok (e, r) →
      EvPureCall "parse_unary" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r]))
    (ihAndL : ∀ ts es r, parseAndExprList fuel ts [] = Except.ok (es, r) →
      EvPureCall "parse_and_expr_list" [encToks ts] (.vChoice "ExprListRes" "ExprListOk" [.vList (encExprList es), encToks r]))
    (ihRec : ∀ ts fs r, parseRecordArgs fuel ts [] = Except.ok (fs, r) →
      EvPureCall "parse_record_args" [encToks ts] (.vChoice "FieldExprListRes" "FieldExprListOk" [.vList (encFieldExprs fs), encToks r]))
    (s : String) (rest : List Token) (e : Expr) (r : List Token)
    (h : parseAtomAux (fuel + 1) (.tWord s :: rest) = Except.ok (e, r)) :
    EvPureCall "parse_word_atom" [.vText s, encToks rest]
      (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r]) := fun io => by
  change (if strEq s "true" = true then Except.ok (.eBool true, rest)
    else if strEq s "false" = true then Except.ok (.eBool false, rest)
    else if strEq s "empty_one" = true then Except.ok (.eEmptyOne, rest)
    else if strEq s "read_line" = true then Except.ok (.eReadLine, rest)
    else if strEq s "read_source" = true then Except.ok (.eReadSource, rest)
    else if strEq s "part" = true then match expectCountTok rest with | Except.error e => Except.error e | Except.ok (c1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match expectCountTok r2 with | Except.error e => Except.error e | Except.ok (c2, r3) => match partFromCounts c1 c2 with | Except.error e => Except.error e | Except.ok p => Except.ok (.ePart p, r3)
    else if strEq s "ratio" = true then match expectCountTok rest with | Except.error e => Except.error e | Except.ok (c1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match expectCountTok r2 with | Except.error e => Except.error e | Except.ok (c2, r3) => Except.ok (.eRatio (ratioFromCounts c1 c2), r3)
    else if strEq s "empty" = true then match expectWord "list" rest with | Except.error e => Except.error e | Except.ok r1 => match expectWord "of" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseTypeAux (fuel + 1) r2 with | Except.error e => Except.error e | Except.ok (ty, r3) => Except.ok (.eEmptyList ty, r3)
    else if strEq s "a" = true then match expectWord "new" rest with | Except.error e => Except.error e | Except.ok r1 => match expectIdent r1 with | Except.error e => Except.error e | Except.ok (rn, r2) => match expectWord "with" r2 with | Except.error e => Except.error e | Except.ok r3 => match parseRecordArgs fuel r3 [] with | Except.error e => Except.error e | Except.ok (fa, r4) => Except.ok (.eRecord rn fa, r4)
    else if strEq s "choice" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (cn, r1) => match expectIdent r1 with | Except.error e => Except.error e | Except.ok (vn, r2) => match r2 with | .tWord w :: r3 => if strEq w "with" then match parseAndExprList fuel r3 [] with | Except.error e => Except.error e | Except.ok (args, r4) => Except.ok (.eChoice cn vn args, r4) else Except.ok (.eChoice cn vn [], r2) | [] => Except.ok (.eChoice cn vn [], []) | .tCount _ :: _ => Except.ok (.eChoice cn vn [], r2) | .tText _ :: _ => Except.ok (.eChoice cn vn [], r2) | .tDot :: _ => Except.ok (.eChoice cn vn [], r2) | .tComma :: _ => Except.ok (.eChoice cn vn [], r2) | .tLParen :: _ => Except.ok (.eChoice cn vn [], r2) | .tRParen :: _ => Except.ok (.eChoice cn vn [], r2) | .tAposS :: _ => Except.ok (.eChoice cn vn [], r2)
    else if strEq s "call" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (fn, r1) => match r1 with | .tWord w :: r2 => if strEq w "with" then match parseAndExprList fuel r2 [] with | Except.error e => Except.error e | Except.ok (args, r3) => Except.ok (.eCall fn args, r3) else Except.ok (.eCall fn [], r1) | [] => Except.ok (.eCall fn [], []) | .tCount _ :: _ => Except.ok (.eCall fn [], r1) | .tText _ :: _ => Except.ok (.eCall fn [], r1) | .tDot :: _ => Except.ok (.eCall fn [], r1) | .tComma :: _ => Except.ok (.eCall fn [], r1) | .tLParen :: _ => Except.ok (.eCall fn [], r1) | .tRParen :: _ => Except.ok (.eCall fn [], r1) | .tAposS :: _ => Except.ok (.eCall fn [], r1)
    else if strEq s "field" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (fn, r1) => match expectWord "of" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (tg, r3) => Except.ok (.eField tg fn, r3)
    else if strEq s "take" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (sm, r1) => match expectWord "from" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (lg, r3) => Except.ok (.eBin .bTake lg sm, r3)
    else if strEq s "make_part" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bMakePart e1 e2, r3)
    else if strEq s "make_ratio" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "over" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bMakeRatio e1 e2, r3)
    else if strEq s "text_has" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bTextHas e1 e2, r3)
    else if strEq s "char_code" = true then match expectWord "of" rest with | Except.error e => Except.error e | Except.ok r0 => match parseUnaryAux fuel r0 with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bCharCode e1 e2, r3)
    else if strEq s "text_slice" = true then match expectWord "of" rest with | Except.error e => Except.error e | Except.ok r0 => match parseUnaryAux fuel r0 with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "from" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => match expectWord "for" r3 with | Except.error e => Except.error e | Except.ok r4 => match parseUnaryAux fuel r4 with | Except.error e => Except.error e | Except.ok (e3, r5) => Except.ok (.eTextSlice e1 e2 e3, r5)
    else if strEq s "list_has" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (e1, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (e2, r3) => Except.ok (.eBin .bListHas e1 e2, r3)
    else if strEq s "item" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (pos, r1) => match expectWord "of" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (xs, r3) => Except.ok (.eBin .bListGet xs pos, r3)
    else if strEq s "list_push" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (xs, r1) => match expectWord "with" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (v, r3) => Except.ok (.eBin .bListPush xs v, r3)
    else if strEq s "list_prepend" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (xs, r1) => match expectWord "with" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (v, r3) => Except.ok (.eBin .bListPrepend xs v, r3)
    else if strEq s "list_set" = true then match parseUnaryAux fuel rest with | Except.error e => Except.error e | Except.ok (xs, r1) => match expectWord "at" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseUnaryAux fuel r2 with | Except.error e => Except.error e | Except.ok (pos, r3) => match expectWord "to" r3 with | Except.error e => Except.error e | Except.ok r4 => match parseUnaryAux fuel r4 with | Except.error e => Except.error e | Except.ok (v, r5) => Except.ok (.eListSet xs pos v, r5)
    else Except.ok (.eVar s, rest)) = Except.ok (e, r) at h
  refine evCall_of_body lk_parse_word_atom rfl ?_
  apply bool_cases_sh (strEq s "true")
  · intro ht; rw [ht, ite_true_sh] at h; cases h
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "true"), io) = _; rw [ht])) (evStmts_pure rfl))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "true"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "false")
  · intro ht; rw [ht, ite_true_sh] at h; cases h
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "false"), io) = _; rw [ht])) (evStmts_pure rfl))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "false"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "empty_one")
  · intro ht; rw [ht, ite_true_sh] at h; cases h
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "empty_one"), io) = _; rw [ht])) (evStmts_pure rfl))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "empty_one"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "read_line")
  · intro ht; rw [ht, ite_true_sh] at h; cases h
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "read_line"), io) = _; rw [ht])) (evStmts_pure rfl))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "read_line"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "read_source")
  · intro ht; rw [ht, ite_true_sh] at h; cases h
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "read_source"), io) = _; rw [ht])) (evStmts_pure rfl))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "read_source"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "part")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : expectCountTok rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : expectCountTok r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : partFromCounts p1.1 p3.1 with | error _ => rw [h4] at h; cases h | ok pv =>
            rw [h4] at h; (try dsimp only at h); cases h
            refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "part"), io) = _; rw [ht])) ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_count rest p1.1 p1.2 h1 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "over" p1.2 r2 h2 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_count r2 p3.1 p3.2 h3 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (p3.1.val < p1.1.val)), io) = _; rw [partFromCounts_ok_gt_false h4])) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl) (by change (match partFromCounts p1.1 p3.1 with | Except.error err => Except.error err | Except.ok pt => Except.ok (SFTVal.vPart pt)) = _; rw [h4]))) ?_
            exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "part"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "ratio")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : expectCountTok rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : expectCountTok r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "ratio"), io) = _; rw [ht])) ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_count rest p1.1 p1.2 h1 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "over" p1.2 r2 h2 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_count r2 p3.1 p3.2 h3 io))) ?_
          exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "ratio"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "empty")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : expectWord "list" rest with | error _ => rw [h1] at h; cases h | ok r1 =>
      rw [h1] at h; (try dsimp only at h); cases h2 : expectWord "of" r1 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseTypeAux (fuel + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "empty"), io) = _; rw [ht])) ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "list" rest r1 h1 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "of" r1 r2 h2 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_type (fuel + 1) r2 p3.1 p3.2 h3 io))) ?_
          exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "empty"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "a")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : expectWord "new" rest with | error _ => rw [h1] at h; cases h | ok r1 =>
      rw [h1] at h; (try dsimp only at h); cases h2 : expectIdent r1 with | error _ => rw [h2] at h; cases h | ok p2 =>
        rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectWord "with" p2.2 with | error _ => rw [h3] at h; cases h | ok r3 =>
          rw [h3] at h; (try dsimp only at h); cases h4 : parseRecordArgs fuel r3 [] with | error _ => rw [h4] at h; cases h | ok p4 =>
            rw [h4, prod_eta p4] at h; cases h
            refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "a"), io) = _; rw [ht])) ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "new" rest r1 h1 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident r1 p2.1 p2.2 h2 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "with" p2.2 r3 h3 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihRec r3 p4.1 p4.2 h4 io))) ?_
            exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "a"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "choice")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectIdent p1.2 with | error _ => rw [h2] at h; cases h | ok p2 =>
        rw [h2, prod_eta p2] at h; (try dsimp only at h)
        refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "choice"), io) = _; rw [ht])) ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 p1.2 h1 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident p1.2 p2.1 p2.2 h2 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word p2.2 io))) ?_
        cases hr2' : p2.2 with
        | nil =>
          rw [hr2'] at h; cases h
          refine evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | cons t2 r3 =>
          rw [hr2'] at h; (try dsimp only at h)
          cases t2 with
          | tCount _ => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
          | tText _ => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
          | tDot => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
          | tComma => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
          | tLParen => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
          | tRParen => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
          | tAposS => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
          | tWord w =>
            (try dsimp only at h)
            apply bool_cases_sh (strEq w "with")
            · intro hw; rw [hw, ite_true_sh] at h
              cases h3 : parseAndExprList fuel r3 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                rw [h3, prod_eta p3] at h; cases h
                refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw])) ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihAndL r3 p3.1 p3.2 h3 io))) ?_
                exact evStmts_pure rfl
            · intro hw; rw [hw, ite_false_sh] at h; cases h
              refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw])) (evStmts_pure rfl)
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "choice"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "call")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h)
      refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "call"), io) = _; rw [ht])) ?_)
      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 p1.2 h1 io))) ?_
      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word p1.2 io))) ?_
      cases hr1' : p1.2 with
      | nil =>
        rw [hr1'] at h; cases h
        exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
      | cons t1 r2 =>
        rw [hr1'] at h; (try dsimp only at h)
        cases t1 with
        | tCount _ => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | tText _ => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | tDot => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | tComma => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | tLParen => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | tRParen => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | tAposS => cases h; exact evStmts_skip_if (evExpr_pure rfl) (evStmts_pure rfl)
        | tWord w =>
          (try dsimp only at h)
          apply bool_cases_sh (strEq w "with")
          · intro hw; rw [hw, ite_true_sh] at h
            cases h2 : parseAndExprList fuel r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
              rw [h2, prod_eta p2] at h; cases h
              refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw])) ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihAndL r2 p2.1 p2.2 h2 io))) ?_
              exact evStmts_pure rfl
          · intro hw; rw [hw, ite_false_sh] at h; cases h
            exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw])) (evStmts_pure rfl)
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "call"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "field")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "of" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "field"), io) = _; rw [ht])) ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 p1.2 h1 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "of" p1.2 r2 h2 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r2 p3.1 p3.2 h3 io))) ?_
          exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "field"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "take")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "from" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "take"), io) = _; rw [ht])) ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn rest p1.1 p1.2 h1 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "from" p1.2 r2 h2 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r2 p3.1 p3.2 h3 io))) ?_
          exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "take"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "make_part")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "make_part"), io) = _; rw [ht]))
            (evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))))
              (ev_parse_prefix_bin_step ihUn .bMakePart "over" rest p1.2 r2 p3.2 p1.1 p3.1 h1 h2 h3 io)))))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "make_part"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "make_ratio")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "over" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "make_ratio"), io) = _; rw [ht]))
            (evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))))
              (ev_parse_prefix_bin_step ihUn .bMakeRatio "over" rest p1.2 r2 p3.2 p1.1 p3.1 h1 h2 h3 io)))))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "make_ratio"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "text_has")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "text_has"), io) = _; rw [ht]))
            (evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))))
              (ev_parse_prefix_bin_step ihUn .bTextHas "at" rest p1.2 r2 p3.2 p1.1 p3.1 h1 h2 h3 io)))))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "text_has"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "char_code")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h0 : expectWord "of" rest with | error _ => rw [h0] at h; cases h | ok r0 =>
      rw [h0] at h; (try dsimp only at h); cases h1 : parseUnaryAux fuel r0 with | error _ => rw [h1] at h; cases h | ok p1 =>
        rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
          rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
            rw [h3, prod_eta p3] at h; cases h
            refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "char_code"), io) = _; rw [ht])) ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "of" rest r0 h0 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))))
              (ev_parse_prefix_bin_step ihUn .bCharCode "at" r0 p1.2 r2 p3.2 p1.1 p3.1 h1 h2 h3 io)))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "char_code"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "text_slice")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h0 : expectWord "of" rest with | error _ => rw [h0] at h; cases h | ok r0 =>
      rw [h0] at h; (try dsimp only at h); cases h1 : parseUnaryAux fuel r0 with | error _ => rw [h1] at h; cases h | ok p1 =>
        rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "from" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
          rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
            rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "for" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
              rw [h4] at h; (try dsimp only at h); cases h5 : parseUnaryAux fuel r4 with | error _ => rw [h5] at h; cases h | ok p5 =>
                rw [h5, prod_eta p5] at h; cases h
                refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "text_slice"), io) = _; rw [ht])) ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "of" rest r0 h0 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r0 p1.1 p1.2 h1 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "from" p1.2 r2 h2 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r2 p3.1 p3.2 h3 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "for" p3.2 r4 h4 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r4 p5.1 p5.2 h5 io))) ?_
                exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "text_slice"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "list_has")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_has"), io) = _; rw [ht]))
            (evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))))
              (ev_parse_prefix_bin_step ihUn .bListHas "at" rest p1.2 r2 p3.2 p1.1 p3.1 h1 h2 h3 io)))))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_has"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "item")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "of" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "item"), io) = _; rw [ht])) ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn rest p1.1 p1.2 h1 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "of" p1.2 r2 h2 io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r2 p3.1 p3.2 h3 io))) ?_
          exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "item"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "list_push")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "with" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_push"), io) = _; rw [ht]))
            (evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))))
              (ev_parse_prefix_bin_step ihUn .bListPush "with" rest p1.2 r2 p3.2 p1.1 p3.1 h1 h2 h3 io)))))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_push"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "list_prepend")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "with" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; cases h
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_prepend"), io) = _; rw [ht]))
            (evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))))
              (ev_parse_prefix_bin_step ihUn .bListPrepend "with" rest p1.2 r2 p3.2 p1.1 p3.1 h1 h2 h3 io)))))
  intro hf; rw [hf, ite_false_sh] at h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_prepend"), io) = _; rw [hf])) ?_
  apply bool_cases_sh (strEq s "list_set")
  · intro ht; rw [ht, ite_true_sh] at h
    cases h1 : parseUnaryAux fuel rest with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "at" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseUnaryAux fuel r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "to" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
            rw [h4] at h; (try dsimp only at h); cases h5 : parseUnaryAux fuel r4 with | error _ => rw [h5] at h; cases h | ok p5 =>
              rw [h5, prod_eta p5] at h; cases h
              refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_set"), io) = _; rw [ht])) ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn rest p1.1 p1.2 h1 io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "at" p1.2 r2 h2 io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r2 p3.1 p3.2 h3 io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "to" p3.2 r4 h4 io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r4 p5.1 p5.2 h5 io))) ?_
              exact evStmts_pure rfl
  intro hf; rw [hf, ite_false_sh] at h; cases h
  refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "list_set"), io) = _; rw [hf])) ?_
  exact evStmts_pure rfl

private def PExpr (fuel : Nat) : Prop :=
  (∀ ts e r, parseExprAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_expr" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ ts e r, parseOrAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_or" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ lhs cur e r, parseOrTail fuel lhs cur = Except.ok (e, r) → ∀ baseEnv io,
    EvWhile (.eVar "keep") parseOrWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
      (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("lhs", encExpr e) :: baseEnv) io)) ∧
  (∀ ts e r, parseAndAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_and" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ lhs cur e r, parseAndTail fuel lhs cur = Except.ok (e, r) → ∀ baseEnv io,
    EvWhile (.eVar "keep") parseAndWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
      (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("lhs", encExpr e) :: baseEnv) io)) ∧
  (∀ ts e r, parseCmpAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_cmp" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ ts e r, parseAddAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_add" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ lhs cur e r, parseAddTail fuel lhs cur = Except.ok (e, r) → ∀ baseEnv io,
    EvWhile (.eVar "keep") parseAddWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
      (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("lhs", encExpr e) :: baseEnv) io)) ∧
  (∀ ts e r, parseMulAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_mul" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ lhs cur e r, parseMulTail fuel lhs cur = Except.ok (e, r) → ∀ baseEnv io,
    EvWhile (.eVar "keep") parseMulWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
      (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("lhs", encExpr e) :: baseEnv) io)) ∧
  (∀ ts e r, parseUnaryAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_unary" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ ts e r, parsePostfixAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_postfix" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ base cur e r, parsePostfixTail fuel base cur = Except.ok (e, r) → ∀ baseEnv io, ∃ kEnd,
    EvWhile (.eBin .bAnd (.eVar "keep") (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))) parsePostfixWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("base", encExpr base) :: baseEnv) io
      (.next (("keep", .vBool kEnd) :: ("cur", encToks r) :: ("base", encExpr e) :: baseEnv) io)) ∧
  (∀ ts e r, parseAtomAux fuel ts = Except.ok (e, r) →
    EvPureCall "parse_atom" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r])) ∧
  (∀ cur acc es r, parseAndExprList fuel cur acc = Except.ok (es, r) → ∀ baseEnv io,
    EvWhile (.eVar "keep") parseAndExprListWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encExprList acc)) :: baseEnv) io
      (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (encExprList es.reverse)) :: baseEnv) io)) ∧
  (∀ cur acc fs r, parseRecordArgs fuel cur acc = Except.ok (fs, r) → ∀ baseEnv io,
    EvWhile (.eVar "keep") parseRecordArgsWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encFieldExprs acc)) :: baseEnv) io
      (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (encFieldExprs fs.reverse)) :: baseEnv) io))

private theorem list_reverse_reverse_p {α : Type} : ∀ xs : List α, xs.reverse.reverse = xs
  | [] => rfl
  | x :: xs => by rw [list_reverse_cons, list_reverse_append, list_reverse_reverse_p xs]; rfl

private theorem ev_parse_expr_mutual (fuel : Nat) : PExpr fuel := by
  induction fuel with
  | zero =>
    refine ⟨fun _ _ _ h => (by cases h), fun _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h),
      fun _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h), fun _ _ _ h => (by cases h),
      fun _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h), fun _ _ _ h => (by cases h),
      fun _ _ _ _ h => (by cases h), fun _ _ _ h => (by cases h), fun _ _ _ h => (by cases h),
      fun _ _ _ _ h => (by cases h), fun _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h),
      fun _ _ _ _ h => (by cases h)⟩
  | succ f ih =>
    rcases ih with ⟨ihE, ihOr, ihOrT, ihAnd, ihAndT, ihCmp, ihAdd, ihAddT, ihMul, ihMulT, ihUn, ihPost, ihPostT, ihAtom, ihAndL, ihRec⟩
    have hAndLCall : ∀ ts es r, parseAndExprList f ts [] = Except.ok (es, r) →
        EvPureCall "parse_and_expr_list" [encToks ts] (.vChoice "ExprListRes" "ExprListOk" [.vList (encExprList es), encToks r]) := by
      intro ts es r h io
      refine evCall_of_body lk_parse_and_expr_list rfl ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_while (ihAndL ts [] es r h [("toks", encToks ts)] io)) ?_
      exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encExprList_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))
    have hRecCall : ∀ ts fs r, parseRecordArgs f ts [] = Except.ok (fs, r) →
        EvPureCall "parse_record_args" [encToks ts] (.vChoice "FieldExprListRes" "FieldExprListOk" [.vList (encFieldExprs fs), encToks r]) := by
      intro ts fs r h io
      refine evCall_of_body lk_parse_record_args rfl ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_while (ihRec ts [] fs r h [("toks", encToks ts)] io)) ?_
      exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encFieldExprs_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    -- 1. parseExprAux
    · intro ts e r h io
      refine evCall_of_body lk_parse_expr rfl ?_
      exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihOr ts e r h io)))
    -- 2. parseOrAux
    · intro ts e r h io
      change (match parseAndAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseOrTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseAndAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h)
        refine evCall_of_body lk_parse_or rfl ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihAnd ts p.1 p.2 h1 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while (ihOrT p.1 p.2 e r h _ io)) ?_
        exact evStmts_pure rfl
    -- 3. parseOrTail
    · intro lhs cur e r h baseEnv io
      have hstop : cur = r → lhs = e →
          strEq (peekWordSpec cur) "or_else" = false →
          EvWhile (.eVar "keep") parseOrWhileBody
            (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
            (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("lhs", encExpr e) :: baseEnv) io) := by
        intro hc hl hne; subst hc; subst hl
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word cur io))) ?_
          refine evStmts_single_next (evStmt_if_false_next (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq (peekWordSpec cur) "or_else"), io) = _; rw [hne])) (evStmts_pure rfl))
        · dsimp only [envBind]; rw [envTrim_0c, envTrim_1]
          · exact evWhile_false (evExpr_pure rfl)
          all_goals rfl
      cases cur with
      | nil => cases h; exact hstop rfl rfl rfl
      | cons t r1 =>
        cases t with
        | tCount _ => cases h; exact hstop rfl rfl rfl | tText _ => cases h; exact hstop rfl rfl rfl
        | tDot => cases h; exact hstop rfl rfl rfl | tComma => cases h; exact hstop rfl rfl rfl
        | tLParen => cases h; exact hstop rfl rfl rfl | tRParen => cases h; exact hstop rfl rfl rfl
        | tAposS => cases h; exact hstop rfl rfl rfl
        | tWord s =>
          change (if strEq s "or_else" = true then match parseAndAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseOrTail f (.eBin .bOr lhs rhs) r2 else Except.ok (lhs, .tWord s :: r1)) = Except.ok (e, r) at h
          apply bool_cases_sh (strEq s "or_else")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseAndAux f r1 with | error _ => rw [h1] at h; cases h | ok p =>
              rw [h1, prod_eta p] at h; (try dsimp only at h)
              have hbody : EvStmts
                  (("keep", .vBool true) :: ("cur", encToks (.tWord s :: r1)) :: ("lhs", encExpr lhs) :: baseEnv) io
                  parseOrWhileBody
                  (.next (("w", .vText s) :: ("keep", .vBool true) :: ("cur", encToks p.2) :: ("lhs", encExpr (.eBin .bOr lhs p.1)) :: baseEnv) io) :=
                evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord s :: r1) io)))
                  (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "or_else"), io) = _; rw [ht]))
                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihAnd r1 p.1 p.2 h1 io)))
                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))))
                    (envTrim_1 rfl)))
              refine evWhile_true_next (evExpr_pure rfl) hbody ?_
              rw [envTrim_1]; · exact ihOrT (.eBin .bOr lhs p.1) p.2 e r h baseEnv io
              · rfl
          · intro hf; rw [hf, ite_false_sh] at h; cases h; exact hstop rfl rfl hf
    -- 4. parseAndAux
    · intro ts e r h io
      change (match parseCmpAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseAndTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseCmpAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h)
        refine evCall_of_body lk_parse_and rfl ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihCmp ts p.1 p.2 h1 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while (ihAndT p.1 p.2 e r h _ io)) ?_
        exact evStmts_pure rfl
    -- 5. parseAndTail
    · intro lhs cur e r h baseEnv io
      have hstop : cur = r → lhs = e →
          strEq (peekWordSpec cur) "and_also" = false →
          EvWhile (.eVar "keep") parseAndWhileBody
            (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
            (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("lhs", encExpr e) :: baseEnv) io) := by
        intro hc hl hne; subst hc; subst hl
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word cur io))) ?_
          refine evStmts_single_next (evStmt_if_false_next (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq (peekWordSpec cur) "and_also"), io) = _; rw [hne])) (evStmts_pure rfl))
        · dsimp only [envBind]; rw [envTrim_0c, envTrim_1]
          · exact evWhile_false (evExpr_pure rfl)
          all_goals rfl
      cases cur with
      | nil => cases h; exact hstop rfl rfl rfl
      | cons t r1 =>
        cases t with
        | tCount _ => cases h; exact hstop rfl rfl rfl | tText _ => cases h; exact hstop rfl rfl rfl
        | tDot => cases h; exact hstop rfl rfl rfl | tComma => cases h; exact hstop rfl rfl rfl
        | tLParen => cases h; exact hstop rfl rfl rfl | tRParen => cases h; exact hstop rfl rfl rfl
        | tAposS => cases h; exact hstop rfl rfl rfl
        | tWord s =>
          change (if strEq s "and_also" = true then match parseCmpAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseAndTail f (.eBin .bAnd lhs rhs) r2 else Except.ok (lhs, .tWord s :: r1)) = Except.ok (e, r) at h
          apply bool_cases_sh (strEq s "and_also")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseCmpAux f r1 with | error _ => rw [h1] at h; cases h | ok p =>
              rw [h1, prod_eta p] at h; (try dsimp only at h)
              have hbody : EvStmts
                  (("keep", .vBool true) :: ("cur", encToks (.tWord s :: r1)) :: ("lhs", encExpr lhs) :: baseEnv) io
                  parseAndWhileBody
                  (.next (("w", .vText s) :: ("keep", .vBool true) :: ("cur", encToks p.2) :: ("lhs", encExpr (.eBin .bAnd lhs p.1)) :: baseEnv) io) :=
                evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord s :: r1) io)))
                  (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "and_also"), io) = _; rw [ht]))
                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihCmp r1 p.1 p.2 h1 io)))
                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))))
                    (envTrim_1 rfl)))
              refine evWhile_true_next (evExpr_pure rfl) hbody ?_
              rw [envTrim_1]; · exact ihAndT (.eBin .bAnd lhs p.1) p.2 e r h baseEnv io
              · rfl
          · intro hf; rw [hf, ite_false_sh] at h; cases h; exact hstop rfl rfl hf
    -- 6. parseCmpAux
    · intro ts e r h io
      change (match parseAddAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => match parseCmpOp? rest with | none => Except.ok (lhs, rest) | some (op, r1) => match parseAddAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => Except.ok (.eBin op lhs rhs, r2)) = Except.ok (e, r) at h
      cases h1 : parseAddAux f ts with | error _ => rw [h1] at h; cases h | ok p1 =>
        rw [h1, prod_eta p1] at h; (try dsimp only at h)
        refine evCall_of_body lk_parse_cmp rfl ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihAdd ts p1.1 p1.2 h1 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word p1.2 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_cmp_tag_of p1.2 io))) ?_
        cases hop : parseCmpOp? p1.2 with
        | none =>
          rw [hop] at h; (try dsimp only at h); cases h
          have htag : cmpTagSpec p1.2 = "" := by unfold cmpTagSpec; rw [hop]
          rw [htag]
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
        | some opR =>
          rw [hop, prod_eta opR] at h; (try dsimp only at h)
          cases h2 : parseAddAux f opR.2 with | error _ => rw [h2] at h; cases h | ok p2 =>
            rw [h2, prod_eta p2] at h; cases h
            have htag : cmpTagSpec p1.2 = binOpTag opR.1 := by unfold cmpTagSpec; rw [hop]
            rw [htag]
            refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (decide ((binOpTag opR.1).toByteArray.size = 0)), io) = _; rw [binOpTag_nonEmpty opR.1])) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change (match listTail (p1.2.map encTok) with | Except.error e => Except.error e | Except.ok ys => Except.ok (SFTVal.vList ys)) = _; rw [parseCmpOp_tail hop]; rfl)) (evExprList_nil _ _)) (ihAdd opR.2 p2.1 p2.2 h2 io))) ?_
            exact evStmts_pure rfl
    -- 7. parseAddAux
    · intro ts e r h io
      change (match parseMulAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseAddTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseMulAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h)
        refine evCall_of_body lk_parse_add rfl ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihMul ts p.1 p.2 h1 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while (ihAddT p.1 p.2 e r h _ io)) ?_
        exact evStmts_pure rfl
    -- 8. parseAddTail
    · intro lhs cur e r h baseEnv io
      change (match parseAddOp? cur with | none => Except.ok (lhs, cur) | some (op, r1) => match parseMulAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseAddTail f (.eBin op lhs rhs) r2) = Except.ok (e, r) at h
      cases hop : parseAddOp? cur with
      | none =>
        rw [hop] at h; (try dsimp only at h); cases h
        have htag : addTagSpec cur = "" := by unfold addTagSpec; rw [hop]
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word cur io))) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_add_tag_of cur io))) ?_
          rw [htag]
          exact evStmts_single_next (evStmt_if_false_next (evExpr_pure rfl) (evStmts_pure rfl))
        · dsimp only [envBind]; rw [envTrim_0c, envTrim_2]
          · exact evWhile_false (evExpr_pure rfl)
          all_goals rfl
      | some opR =>
        rw [hop, prod_eta opR] at h; (try dsimp only at h)
        cases h1 : parseMulAux f opR.2 with | error _ => rw [h1] at h; cases h | ok p =>
          rw [h1, prod_eta p] at h; (try dsimp only at h)
          have htag : addTagSpec cur = binOpTag opR.1 := by unfold addTagSpec; rw [hop]
          have hbody : EvStmts
              (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
              parseAddWhileBody
              (.next (("tag", .vText (binOpTag opR.1)) :: ("w", .vText (peekWordSpec cur)) :: ("keep", .vBool true) :: ("cur", encToks p.2) :: ("lhs", encExpr (.eBin opR.1 lhs p.1)) :: baseEnv) io) :=
            evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word cur io)))
              (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (by have := ev_add_tag_of cur io; rw [htag] at this; exact this)))
                (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (!(decide ((binOpTag opR.1).toByteArray.size = 0))), io) = _; rw [binOpTag_nonEmpty opR.1]; rfl))
                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change (match listTail (cur.map encTok) with | Except.error e => Except.error e | Except.ok ys => Except.ok (SFTVal.vList ys)) = _; rw [parseAddOp_tail hop]; rfl)) (evExprList_nil _ _)) (ihMul opR.2 p.1 p.2 h1 io)))
                    (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 (by rfl)))))
                  (by rw [envTrim_1] <;> rfl))))
          refine evWhile_true_next (evExpr_pure rfl) hbody ?_
          rw [envTrim_2]; · exact ihAddT (.eBin opR.1 lhs p.1) p.2 e r h baseEnv io
          · rfl
    -- 9. parseMulAux
    · intro ts e r h io
      change (match parseUnaryAux f ts with | Except.error e => Except.error e | Except.ok (lhs, rest) => parseMulTail f lhs rest) = Except.ok (e, r) at h
      cases h1 : parseUnaryAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h)
        refine evCall_of_body lk_parse_mul rfl ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn ts p.1 p.2 h1 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while (ihMulT p.1 p.2 e r h _ io)) ?_
        exact evStmts_pure rfl
    -- 10. parseMulTail
    · intro lhs cur e r h baseEnv io
      change (match parseMulOp? cur with | none => Except.ok (lhs, cur) | some (op, r1) => match parseUnaryAux f r1 with | Except.error e => Except.error e | Except.ok (rhs, r2) => parseMulTail f (.eBin op lhs rhs) r2) = Except.ok (e, r) at h
      cases hop : parseMulOp? cur with
      | none =>
        rw [hop] at h; (try dsimp only at h); cases h
        have htag : mulTagSpec cur = "" := by unfold mulTagSpec; rw [hop]
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word cur io))) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_mul_tag_of cur io))) ?_
          rw [htag]
          exact evStmts_single_next (evStmt_if_false_next (evExpr_pure rfl) (evStmts_pure rfl))
        · dsimp only [envBind]; rw [envTrim_0c, envTrim_2]
          · exact evWhile_false (evExpr_pure rfl)
          all_goals rfl
      | some opR =>
        rw [hop, prod_eta opR] at h; (try dsimp only at h)
        cases h1 : parseUnaryAux f opR.2 with | error _ => rw [h1] at h; cases h | ok p =>
          rw [h1, prod_eta p] at h; (try dsimp only at h)
          have htag : mulTagSpec cur = binOpTag opR.1 := by unfold mulTagSpec; rw [hop]
          have hbody : EvStmts
              (("keep", .vBool true) :: ("cur", encToks cur) :: ("lhs", encExpr lhs) :: baseEnv) io
              parseMulWhileBody
              (.next (("tag", .vText (binOpTag opR.1)) :: ("w", .vText (peekWordSpec cur)) :: ("keep", .vBool true) :: ("cur", encToks p.2) :: ("lhs", encExpr (.eBin opR.1 lhs p.1)) :: baseEnv) io) :=
            evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word cur io)))
              (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (by have := ev_mul_tag_of cur io; rw [htag] at this; exact this)))
                (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (!(decide ((binOpTag opR.1).toByteArray.size = 0))), io) = _; rw [binOpTag_nonEmpty opR.1]; rfl))
                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change (match listTail (cur.map encTok) with | Except.error e => Except.error e | Except.ok ys => Except.ok (SFTVal.vList ys)) = _; rw [parseMulOp_tail hop]; rfl)) (evExprList_nil _ _)) (ihUn opR.2 p.1 p.2 h1 io)))
                    (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 (by rfl)))))
                  (by rw [envTrim_1] <;> rfl))))
          refine evWhile_true_next (evExpr_pure rfl) hbody ?_
          rw [envTrim_2]; · exact ihMulT (.eBin opR.1 lhs p.1) p.2 e r h baseEnv io
          · rfl
    -- 11. parseUnaryAux
    · intro ts e r h io
      cases ts with
      | nil => cases h
      | cons t rest =>
        cases t with
        | tDot => cases h | tComma => cases h | tRParen => cases h | tAposS => cases h
        | tCount c =>
          refine evCall_of_body lk_parse_unary rfl ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tCount c :: rest) io))) ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihPost (.tCount c :: rest) e r h io)))
        | tText s =>
          refine evCall_of_body lk_parse_unary rfl ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tText s :: rest) io))) ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihPost (.tText s :: rest) e r h io)))
        | tLParen =>
          refine evCall_of_body lk_parse_unary rfl ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tLParen :: rest) io))) ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihPost (.tLParen :: rest) e r h io)))
        | tWord s =>
          unfold parseUnaryAux at h; (try dsimp only at h)
          refine evCall_of_body lk_parse_unary rfl ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord s :: rest) io))) ?_
          cases hu : parseUnaryWord? s with
          | none =>
            rw [hu] at h; (try dsimp only at h); (try dsimp only at h)
            apply bool_cases_sh (decide (s.toByteArray.size = 0))
            · intro hemp
              refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (!(decide (s.toByteArray.size = 0))), io) = _; rw [hemp]; rfl)) ?_
              exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihPost (.tWord s :: rest) e r h io)))
            · intro hne
              refine evStmts_cons_next (evStmt_if_true_next
                (evExpr_pure (by change Except.ok (SFTVal.vBool (!(decide (s.toByteArray.size = 0))), io) = _; rw [hne]; rfl))
                (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (by have := ev_unary_tag_of s io; rw [hu] at this; exact this)))
                  (evStmts_skip_if (evExpr_pure rfl) (evStmts_nil _ _)))) ?_
              exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihPost (.tWord s :: rest) e r h io)))
          | some p =>
            rw [hu, prod_eta p] at h; (try dsimp only at h)
            have hne := parseUnaryWord_nonEmpty s p.1 p.2 hu
            refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (!(decide (s.toByteArray.size = 0))), io) = _; rw [hne]; rfl)) ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (by have := ev_unary_tag_of s io; rw [hu] at this; exact this))) ?_
            refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (!(decide ((unOpTag p.1).toByteArray.size = 0))), io) = _; rw [unOpTag_nonEmpty p.1]; rfl)) ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            cases hno : p.2 with
            | true =>
              rw [hno] at h; (try dsimp only at h); (try dsimp only at h)
              cases hof : expectWord "of" rest with | error _ => rw [hof] at h; cases h | ok r1 =>
                rw [hof] at h; (try dsimp only at h); (try dsimp only at h)
                cases ha : parseUnaryAux f r1 with | error _ => rw [ha] at h; cases h | ok q =>
                  rw [ha, prod_eta q] at h; cases h
                  refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_unary_needs_of s p.1 true (by rw [← hno]; exact hu) io)) ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "of" rest r1 hof io))) ?_
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn r1 q.1 q.2 ha io))) ?_
                  exact evStmts_pure rfl
            | false =>
              rw [hno] at h; (try dsimp only at h)
              cases ha : parseUnaryAux f rest with | error _ => rw [ha] at h; cases h | ok q =>
                rw [ha, prod_eta q] at h; cases h
                refine evStmts_cons_ret (evStmt_if_false_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_unary_needs_of s p.1 false (by rw [← hno]; exact hu) io)) ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn rest q.1 q.2 ha io))) ?_
                exact evStmts_pure rfl
    -- 12. parsePostfixAux
    · intro ts e r h io
      change (match parseAtomAux f ts with | Except.error e => Except.error e | Except.ok (base, rest) => parsePostfixTail f base rest) = Except.ok (e, r) at h
      cases h1 : parseAtomAux f ts with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h)
        refine evCall_of_body lk_parse_postfix rfl ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihAtom ts p.1 p.2 h1 io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        obtain ⟨kEnd, hw⟩ := ihPostT p.1 p.2 e r h [("rest_init", encToks p.2), ("base_init", encExpr p.1), ("r0", .vChoice "ExprRes" "ExprOk" [encExpr p.1, encToks p.2]), ("toks", encToks ts)] io
        refine evStmts_cons_next (evStmt_while hw) ?_
        exact evStmts_pure rfl
    -- 13. parsePostfixTail
    · intro base cur e r h baseEnv io
      cases cur with
      | nil =>
        cases h; refine ⟨true, evWhile_false (evExpr_pure rfl)⟩
      | cons t r1 =>
        have hstop : t ≠ .tAposS → base = e → (t :: r1) = r →
            ∃ kEnd, EvWhile (.eBin .bAnd (.eVar "keep") (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))) parsePostfixWhileBody
              (("keep", .vBool true) :: ("cur", encToks (t :: r1)) :: ("base", encExpr base) :: baseEnv) io
              (.next (("keep", .vBool kEnd) :: ("cur", encToks r) :: ("base", encExpr e) :: baseEnv) io) := by
          intro hne hb hc; subst hb; subst hc
          refine ⟨false, ?_⟩
          have hbody : EvStmts (("keep", .vBool true) :: ("cur", encToks (t :: r1)) :: ("base", encExpr base) :: baseEnv) io
              parsePostfixWhileBody
              (.next (("hd", encTok t) :: ("keep", .vBool false) :: ("cur", encToks (t :: r1)) :: ("base", encExpr base) :: baseEnv) io) := by
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            cases t with
            | tAposS => exact False.elim (hne rfl)
            | tWord _ => exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl))
            | tCount _ => exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl))
            | tText _ => exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl))
            | tDot => exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl))
            | tComma => exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl))
            | tLParen => exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl))
            | tRParen => exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl))
          refine evWhile_true_next (evExpr_pure rfl) hbody ?_
          rw [envTrim_1]; · exact evWhile_false (evExpr_pure rfl)
          · rfl
        cases t with
        | tWord _ => cases h; exact hstop (fun hx => by cases hx) rfl rfl
        | tCount _ => cases h; exact hstop (fun hx => by cases hx) rfl rfl
        | tText _ => cases h; exact hstop (fun hx => by cases hx) rfl rfl
        | tDot => cases h; exact hstop (fun hx => by cases hx) rfl rfl
        | tComma => cases h; exact hstop (fun hx => by cases hx) rfl rfl
        | tLParen => cases h; exact hstop (fun hx => by cases hx) rfl rfl
        | tRParen => cases h; exact hstop (fun hx => by cases hx) rfl rfl
        | tAposS =>
          change (match expectIdent r1 with | Except.error e => Except.error e | Except.ok (fname, r2) => parsePostfixTail f (.eField base fname) r2) = Except.ok (e, r) at h
          cases hi : expectIdent r1 with | error _ => rw [hi] at h; cases h | ok p =>
            rw [hi, prod_eta p] at h; (try dsimp only at h)
            obtain ⟨kEnd, hnext⟩ := ihPostT (.eField base p.1) p.2 e r h baseEnv io
            refine ⟨kEnd, ?_⟩
            have hbody : EvStmts
                (("keep", .vBool true) :: ("cur", encToks (.tAposS :: r1)) :: ("base", encExpr base) :: baseEnv) io
                parsePostfixWhileBody
                (.next (("hd", encTok .tAposS) :: ("keep", .vBool true) :: ("cur", encToks p.2) :: ("base", encExpr (.eField base p.1)) :: baseEnv) io) :=
              evStmts_cons_next (evStmt_let (evExpr_pure rfl))
                (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident r1 p.1 p.2 hi io)))
                    (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))))
                  (envTrim_1 rfl)))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [envTrim_1]; · exact hnext
            · rfl
    -- 14. parseAtomAux
    · intro ts e r h io
      cases ts with
      | nil => cases h
      | cons t rest =>
        cases t with
        | tDot => cases h | tComma => cases h | tRParen => cases h | tAposS => cases h
        | tCount c => cases h; exact evCall_of_body lk_parse_atom rfl (evStmts_pure rfl)
        | tText s => cases h; exact evCall_of_body lk_parse_atom rfl (evStmts_pure rfl)
        | tLParen =>
          change (match parseExprAux f rest with | Except.error e => Except.error e | Except.ok (inner, r1) => match expectRParen r1 with | Except.error e => Except.error e | Except.ok r2 => Except.ok (inner, r2)) = Except.ok (e, r) at h
          cases h1 : parseExprAux f rest with | error _ => rw [h1] at h; cases h | ok p =>
            rw [h1, prod_eta p] at h; (try dsimp only at h)
            cases h2 : expectRParen p.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
              rw [h2] at h; (try dsimp only at h); cases h
              refine evCall_of_body lk_parse_atom rfl ?_
              refine evStmts_skip_if (evExpr_pure rfl) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihE rest p.1 p.2 h1 io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_rparen p.2 r h2 io))) ?_
              exact evStmts_pure rfl
        | tWord s =>
          refine evCall_of_body lk_parse_atom rfl ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))
            (ev_parse_word_atom_step ihUn hAndLCall hRecCall s rest e r h io)))
    -- 15. parseAndExprList
    · intro cur acc es r h baseEnv io
      change (match parseUnaryAux f cur with | Except.error e => Except.error e | Except.ok (ev, r1) => match r1 with | .tWord w :: r2 => if strEq w "and" then parseAndExprList f r2 (ev :: acc) else Except.ok ((ev :: acc).reverse, r1) | [] => Except.ok ((ev :: acc).reverse, []) | .tCount _ :: _ => Except.ok ((ev :: acc).reverse, r1) | .tText _ :: _ => Except.ok ((ev :: acc).reverse, r1) | .tDot :: _ => Except.ok ((ev :: acc).reverse, r1) | .tComma :: _ => Except.ok ((ev :: acc).reverse, r1) | .tLParen :: _ => Except.ok ((ev :: acc).reverse, r1) | .tRParen :: _ => Except.ok ((ev :: acc).reverse, r1) | .tAposS :: _ => Except.ok ((ev :: acc).reverse, r1)) = Except.ok (es, r) at h
      cases h1 : parseUnaryAux f cur with | error _ => rw [h1] at h; cases h | ok p =>
        rw [h1, prod_eta p] at h; (try dsimp only at h)
        have hstop : p.2 = r → (p.1 :: acc).reverse = es →
            strEq (peekWordSpec p.2) "and" = false →
            EvWhile (.eVar "keep") parseAndExprListWhileBody
              (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encExprList acc)) :: baseEnv) io
              (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (encExprList es.reverse)) :: baseEnv) io) := by
          intro hr hes hne; subst hr; subst hes; rw [list_reverse_reverse_p]
          have hbody : EvStmts
              (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encExprList acc)) :: baseEnv) io
              parseAndExprListWhileBody
              (.next (("re", .vChoice "ExprRes" "ExprOk" [encExpr p.1, encToks p.2]) :: ("keep", .vBool false) :: ("cur", encToks p.2) :: ("acc", .vList (encExprList (p.1 :: acc))) :: baseEnv) io) :=
            evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn cur p.1 p.2 h1 io)))
              (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                (evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl)
                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word p.2 io)))
                    (evStmts_single_next (evStmt_if_false_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq (peekWordSpec p.2) "and"), io) = _; rw [hne])) (evStmts_pure rfl) (envTrim_0 (by rfl))))))
                (by rw [envTrim_3] <;> rfl)))
          refine evWhile_true_next (evExpr_pure rfl) hbody ?_
          rw [envTrim_1]; · exact evWhile_false (evExpr_pure rfl)
          · rfl
        cases hr1' : p.2 with
        | nil => rw [hr1'] at h; cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | cons t1 r2 =>
          rw [hr1'] at h; (try dsimp only at h)
          cases t1 with
          | tCount _ => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
          | tText _ => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
          | tDot => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
          | tComma => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
          | tLParen => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
          | tRParen => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
          | tAposS => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
          | tWord w =>
            (try dsimp only at h)
            apply bool_cases_sh (strEq w "and")
            · intro hw; rw [hw, ite_true_sh] at h
              have h1' : parseUnaryAux f cur = Except.ok (p.1, .tWord w :: r2) := by rw [← hr1']; exact h1
              have hbody : EvStmts
                  (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encExprList acc)) :: baseEnv) io
                  parseAndExprListWhileBody
                  (.next (("re", .vChoice "ExprRes" "ExprOk" [encExpr p.1, encToks (.tWord w :: r2)]) :: ("keep", .vBool true) :: ("cur", encToks r2) :: ("acc", .vList (encExprList (p.1 :: acc))) :: baseEnv) io) :=
                evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn cur p.1 (.tWord w :: r2) h1' io)))
                  (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                    (evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl)
                      (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord w :: r2) io)))
                        (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) (envTrim_0 (by rfl))))))
                    (by rw [envTrim_3] <;> rfl)))
              refine evWhile_true_next (evExpr_pure rfl) hbody ?_
              rw [envTrim_1]; · exact ihAndL r2 (p.1 :: acc) es r h baseEnv io
              · rfl
            · intro hw; rw [hw, ite_false_sh] at h; cases h; exact hstop hr1' rfl (by rw [hr1']; exact hw)
    -- 16. parseRecordArgs
    · intro cur acc fs r h baseEnv io
      change (match expectIdent cur with | Except.error e => Except.error e | Except.ok (fn, r1) => match parseUnaryAux f r1 with | Except.error e => Except.error e | Except.ok (fv, r2) => match r2 with | .tComma :: r3 => (match r3 with | .tWord w :: r4 => if strEq w "and" then parseRecordArgs f r4 ((fn, fv) :: acc) else parseRecordArgs f r3 ((fn, fv) :: acc) | [] => Except.error _ | .tCount _ :: _ => parseRecordArgs f r3 ((fn, fv) :: acc) | .tText _ :: _ => parseRecordArgs f r3 ((fn, fv) :: acc) | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _) | .tWord w :: r3 => if strEq w "and" then parseRecordArgs f r3 ((fn, fv) :: acc) else Except.ok (((fn, fv) :: acc).reverse, r2) | [] => Except.ok (((fn, fv) :: acc).reverse, []) | .tCount _ :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tText _ :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tDot :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tLParen :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tRParen :: _ => Except.ok (((fn, fv) :: acc).reverse, r2) | .tAposS :: _ => Except.ok (((fn, fv) :: acc).reverse, r2)) = Except.ok (fs, r) at h
      cases h1 : expectIdent cur with | error _ => rw [h1] at h; cases h | ok p1 =>
        rw [h1, prod_eta p1] at h; (try dsimp only at h)
        cases h2 : parseUnaryAux f p1.2 with | error _ => rw [h2] at h; cases h | ok p2 =>
          rw [h2, prod_eta p2] at h; (try dsimp only at h)
          have hstep : ∀ (nextCur : List Token) (nextKeep : Bool),
              EvStmts
                (("fe", encFieldExpr (p1.1, p2.1)) :: ("r2", encToks p2.2) :: ("ev", encExpr p2.1) :: ("er", .vChoice "ExprRes" "ExprOk" [encExpr p2.1, encToks p2.2]) :: ("r1", encToks p1.2) :: ("fname", .vText p1.1) :: ("fnr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encFieldExprs ((p1.1, p2.1) :: acc))) :: baseEnv) io
                [nthStmt 2 (stmtCheckArmBody 1 (nthStmt 1 (stmtCheckArmBody 1 (nthStmt 1 parseRecordArgsWhileBody))))]
                (.next (("fe", encFieldExpr (p1.1, p2.1)) :: ("r2", encToks p2.2) :: ("ev", encExpr p2.1) :: ("er", .vChoice "ExprRes" "ExprOk" [encExpr p2.1, encToks p2.2]) :: ("r1", encToks p1.2) :: ("fname", .vText p1.1) :: ("fnr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", .vList (encFieldExprs ((p1.1, p2.1) :: acc))) :: baseEnv) io) →
              EvWhile (.eVar "keep") parseRecordArgsWhileBody
                (("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", .vList (encFieldExprs ((p1.1, p2.1) :: acc))) :: baseEnv) io
                (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (encFieldExprs fs.reverse)) :: baseEnv) io) →
              EvWhile (.eVar "keep") parseRecordArgsWhileBody
                (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encFieldExprs acc)) :: baseEnv) io
                (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (encFieldExprs fs.reverse)) :: baseEnv) io) := by
            intro nextCur nextKeep hif hrest
            have hbody : EvStmts
                (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encFieldExprs acc)) :: baseEnv) io
                parseRecordArgsWhileBody
                (.next (("fnr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", .vList (encFieldExprs ((p1.1, p2.1) :: acc))) :: baseEnv) io) :=
              evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident cur p1.1 p1.2 h1 io)))
                (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihUn p1.2 p2.1 p2.2 h2 io)))
                    (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                      (evStmts_cons_next (evStmt_let (evExpr_pure rfl))
                        (evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) hif))
                      (envTrim_3 rfl))))
                  (envTrim_3 rfl)))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [envTrim_1]; · exact hrest
            · rfl
          cases hr2' : p2.2 with
          | nil =>
            rw [hr2'] at h; cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
            exact hstep [] false (evStmts_single_next (evStmt_if_true_eq (evExpr_pure rfl) (evStmts_pure rfl) rfl)) (evWhile_false (evExpr_pure rfl))
          | cons t2 r3 =>
            rw [hr2'] at h; (try dsimp only at h)
            cases t2 with
            | tCount c =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
              exact hstep (.tCount c :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tText s =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
              exact hstep (.tText s :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tDot =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
              exact hstep (.tDot :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tLParen =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
              exact hstep (.tLParen :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tRParen =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
              exact hstep (.tRParen :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tAposS =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
              exact hstep (.tAposS :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tWord w =>
              (try dsimp only at h)
              apply bool_cases_sh (strEq w "and")
              · intro hw; rw [hw, ite_true_sh] at h; rw [hr2'] at hstep
                refine hstep r3 true ?_ (ihRec r3 ((p1.1, p2.1) :: acc) fs r h baseEnv io)
                exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_true_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))) (envTrim_1 rfl))
              · intro hw; rw [hw, ite_false_sh] at h; cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
                refine hstep (.tWord w :: r3) false ?_ (evWhile_false (evExpr_pure rfl))
                exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))) (envTrim_1 rfl))
            | tComma =>
              (try dsimp only at h)
              cases hr3' : r3 with
              | nil => rw [hr3'] at h; cases h
              | cons t3 r4 =>
                rw [hr3'] at h; (try dsimp only at h)
                cases t3 with
                | tDot => cases h | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
                | tCount c =>
                  rw [hr2', hr3'] at hstep
                  refine hstep (.tCount c :: r4) true ?_ (ihRec (.tCount c :: r4) ((p1.1, p2.1) :: acc) fs r h baseEnv io)
                  exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))
                | tText s =>
                  rw [hr2', hr3'] at hstep
                  refine hstep (.tText s :: r4) true ?_ (ihRec (.tText s :: r4) ((p1.1, p2.1) :: acc) fs r h baseEnv io)
                  exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))
                | tWord w =>
                  (try dsimp only at h)
                  apply bool_cases_sh (strEq w "and")
                  · intro hw; rw [hw, ite_true_sh] at h
                    rw [hr2', hr3'] at hstep
                    refine hstep r4 true ?_ (ihRec r4 ((p1.1, p2.1) :: acc) fs r h baseEnv io)
                    exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_true_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))
                  · intro hw; rw [hw, ite_false_sh] at h
                    rw [hr2', hr3'] at hstep
                    refine hstep (.tWord w :: r4) true ?_ (ihRec (.tWord w :: r4) ((p1.1, p2.1) :: acc) fs r h baseEnv io)
                    exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))

private theorem ev_parse_expr (fuel : Nat) (ts : List Token) (e : Expr) (r : List Token)
    (h : parseExprAux fuel ts = Except.ok (e, r)) :
    EvPureCall "parse_expr" [encToks ts] (.vChoice "ExprRes" "ExprOk" [encExpr e, encToks r]) :=
  (ev_parse_expr_mutual fuel).1 ts e r h

/-! ### 5. Statement, Declaration & Program Parser Equivalence (`ev_parse_program`) -/

private def parseBindersWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_parse_binders.body)

private def parseStmtsWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_parse_stmts.body)

private def parseCheckArmsWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_parse_check_arms.body)

private def parseFieldDeclsWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_parse_field_decls.body)

private def parseVariantsWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_parse_variants.body)

private def parseProgramWhileBody : List Stmt :=
  stmtWhileBody (nthStmt 4 fn_parse_program.body)

private theorem isBlockEndTok_cons_eq (t : Token) (rest : List Token) :
    isBlockEndTok (t :: rest) =
      ((strEq (peekWordSpec (t :: rest)) "Done" || strEq (peekWordSpec (t :: rest)) "Otherwise") ||
       strEq (peekWordSpec (t :: rest)) "When") := by
  cases t with
  | tWord s =>
    dsimp only [isBlockEndTok, peekWordSpec]
  | tCount _ => rfl | tText _ => rfl | tDot => rfl | tComma => rfl
  | tLParen => rfl | tRParen => rfl | tAposS => rfl

private theorem ev_parse_binders_loop (fuel : Nat) :
    ∀ cur acc bs r, parseBinderList fuel cur acc = Except.ok (bs, r) → ∀ baseEnv io,
      EvWhile (.eVar "keep") parseBindersWhileBody
        (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map .vText)) :: baseEnv) io
        (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (bs.reverse.map .vText)) :: baseEnv) io) := by
  induction fuel with
  | zero => intro _ _ _ _ h; cases h
  | succ f ih =>
    intro cur acc bs r h baseEnv io
    change (match expectIdent cur with | Except.error e => Except.error e | Except.ok (b, r1) => match r1 with | .tWord w :: r2 => if strEq w "and" then parseBinderList f r2 (b :: acc) else Except.ok ((b :: acc).reverse, r1) | [] => Except.ok ((b :: acc).reverse, []) | .tCount _ :: _ => Except.ok ((b :: acc).reverse, r1) | .tText _ :: _ => Except.ok ((b :: acc).reverse, r1) | .tDot :: _ => Except.ok ((b :: acc).reverse, r1) | .tComma :: _ => Except.ok ((b :: acc).reverse, r1) | .tLParen :: _ => Except.ok ((b :: acc).reverse, r1) | .tRParen :: _ => Except.ok ((b :: acc).reverse, r1) | .tAposS :: _ => Except.ok ((b :: acc).reverse, r1)) = Except.ok (bs, r) at h
    cases h1 : expectIdent cur with | error _ => rw [h1] at h; cases h | ok p =>
      rw [h1, prod_eta p] at h; (try dsimp only at h)
      have hstop : p.2 = r → (p.1 :: acc).reverse = bs →
          strEq (peekWordSpec p.2) "and" = false →
          EvWhile (.eVar "keep") parseBindersWhileBody
            (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map .vText)) :: baseEnv) io
            (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (bs.reverse.map .vText)) :: baseEnv) io) := by
        intro hr hbs hne; subst hr; subst hbs; rw [list_reverse_reverse_p]
        have hbody : EvStmts
            (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map .vText)) :: baseEnv) io
            parseBindersWhileBody
            (.next (envTrim ((("idr", .vChoice "IdentRes" "IdentOk" [.vText p.1, encToks p.2]) :: ("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map .vText)) :: baseEnv).length)
              (("nw", .vText (peekWordSpec p.2)) :: ("r1", encToks p.2) :: ("bname", .vText p.1) :: ("idr", .vChoice "IdentRes" "IdentOk" [.vText p.1, encToks p.2]) :: ("keep", .vBool false) :: ("cur", encToks p.2) :: ("acc", .vList ((p.1 :: acc).map .vText)) :: baseEnv)) io) := by
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident cur p.1 p.2 h1 io))) ?_
          refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word p.2 io))) ?_
          exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq (peekWordSpec p.2) "and"), io) = _; rw [hne])) (evStmts_pure rfl) (envTrim_0 rfl))
        refine evWhile_true_next (evExpr_pure rfl) hbody ?_
        rw [envTrim_3, envTrim_1]
        · exact evWhile_false (evExpr_pure rfl)
        all_goals rfl
      cases hr1' : p.2 with
      | nil => rw [hr1'] at h; cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
      | cons t1 r2 =>
        rw [hr1'] at h; (try dsimp only at h)
        cases t1 with
        | tCount _ => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | tText _ => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | tDot => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | tComma => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | tLParen => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | tRParen => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | tAposS => cases h; exact hstop hr1' rfl (by rw [hr1']; rfl)
        | tWord w =>
          (try dsimp only at h)
          apply bool_cases_sh (strEq w "and")
          · intro hw; rw [hw, ite_true_sh] at h
            have h1' : expectIdent cur = Except.ok (p.1, .tWord w :: r2) := by rw [← hr1']; exact h1
            have hbody : EvStmts
                (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map .vText)) :: baseEnv) io
                parseBindersWhileBody
                (.next (("idr", .vChoice "IdentRes" "IdentOk" [.vText p.1, encToks (.tWord w :: r2)]) :: ("keep", .vBool true) :: ("cur", encToks r2) :: ("acc", .vList ((p.1 :: acc).map .vText)) :: baseEnv) io) :=
              evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident cur p.1 (.tWord w :: r2) h1' io)))
                (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                  (evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl)
                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord w :: r2) io)))
                      (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) (envTrim_0 rfl)))))
                  (envTrim_3 rfl)))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [envTrim_1]; · exact ih r2 (p.1 :: acc) bs r h baseEnv io
            · rfl
          · intro hw; rw [hw, ite_false_sh] at h; cases h; exact hstop hr1' rfl (by rw [hr1']; exact hw)

private theorem ev_parse_binders (fuel : Nat) (ts : List Token) (bs : List String) (r : List Token)
    (h : parseBinderList fuel ts [] = Except.ok (bs, r)) :
    EvPureCall "parse_binders" [encToks ts] (.vChoice "StrListRes" "StrListOk" [.vList (bs.map .vText), encToks r]) := fun io => by
  refine evCall_of_body lk_parse_binders rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while (ev_parse_binders_loop fuel ts [] bs r h [("toks", encToks ts)] io)) ?_
  exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))

private def PStmt (fuel : Nat) : Prop :=
  (∀ cur acc ss r, parseStmtsAux fuel cur acc = Except.ok (ss, r) → ∀ baseEnv io, ∃ kEnd,
    EvWhile (.eBin .bAnd (.eVar "keep") (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))) parseStmtsWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encStmts acc)) :: baseEnv) io
      (.next (("keep", .vBool kEnd) :: ("cur", encToks r) :: ("acc", .vList (encStmts ss.reverse)) :: baseEnv) io)) ∧
  (∀ ts s r, parseStmtAux fuel ts = Except.ok (s, r) →
    EvPureCall "parse_stmt" [encToks ts] (.vChoice "StmtRes" "StmtOk" [encStmt s, encToks r])) ∧
  (∀ cur acc arms r, parseCheckArms fuel cur acc = Except.ok (arms, r) → ∀ baseEnv io,
    EvWhile (.eVar "keep") parseCheckArmsWhileBody
      (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encCheckArms acc)) :: baseEnv) io
      (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (encCheckArms arms.reverse)) :: baseEnv) io))

private theorem ev_parse_stmt_mutual (fuel : Nat) : PStmt fuel := by
  induction fuel with
  | zero => exact ⟨fun _ _ _ _ h => (by cases h), fun _ _ _ h => (by cases h), fun _ _ _ _ h => (by cases h)⟩
  | succ f ih =>
    rcases ih with ⟨ihSsL, ihS, ihArmsL⟩
    have hSsCall : ∀ ts ss r, parseStmtsAux f ts [] = Except.ok (ss, r) →
        EvPureCall "parse_stmts" [encToks ts] (.vChoice "StmtListRes" "StmtListOk" [.vList (encStmts ss), encToks r]) := by
      intro ts ss r h io
      refine evCall_of_body lk_parse_stmts rfl ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      obtain ⟨kEnd, hw⟩ := ihSsL ts [] ss r h [("toks", encToks ts)] io
      refine evStmts_cons_next (evStmt_while hw) ?_
      exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encStmts_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))
    have hArmsCall : ∀ ts arms r, parseCheckArms f ts [] = Except.ok (arms, r) →
        EvPureCall "parse_check_arms" [encToks ts] (.vChoice "ArmListRes" "ArmListOk" [.vList (encCheckArms arms), encToks r]) := by
      intro ts arms r h io
      refine evCall_of_body lk_parse_check_arms rfl ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_while (ihArmsL ts [] arms r h [("toks", encToks ts)] io)) ?_
      exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encCheckArms_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))
    refine ⟨?_, ?_, ?_⟩
    -- 1. parseStmtsAux
    · intro cur acc ss r h baseEnv io
      cases cur with
      | nil =>
        cases h; rw [list_reverse_reverse_p]
        exact ⟨true, evWhile_false (evExpr_pure rfl)⟩
      | cons t rest =>
        change (if isBlockEndTok (t :: rest) = true then Except.ok (acc.reverse, t :: rest) else match parseStmtAux f (t :: rest) with | Except.error e => Except.error e | Except.ok (st, r1) => parseStmtsAux f r1 (st :: acc)) = Except.ok (ss, r) at h
        apply bool_cases_sh (isBlockEndTok (t :: rest))
        · intro ht
          rw [ht, ite_true_sh] at h; cases h; rw [list_reverse_reverse_p]
          have hcond : ((strEq (peekWordSpec (t :: rest)) "Done" || strEq (peekWordSpec (t :: rest)) "Otherwise") || strEq (peekWordSpec (t :: rest)) "When") = true := by
            rw [← isBlockEndTok_cons_eq t rest]; exact ht
          refine ⟨false, ?_⟩
          apply evWhile_true_next (evExpr_pure rfl)
          · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (t :: rest) io))) ?_
            exact evStmts_single_next (evStmt_if_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool ((strEq (peekWordSpec (t :: rest)) "Done" || strEq (peekWordSpec (t :: rest)) "Otherwise") || strEq (peekWordSpec (t :: rest)) "When"), io) = _; rw [hcond])) (evStmts_pure rfl))
          · dsimp only [envBind]; rw [envTrim_0c, envTrim_1]
            · exact evWhile_false (evExpr_pure rfl)
            all_goals rfl
        · intro hf
          rw [hf, ite_false_sh] at h
          cases h1 : parseStmtAux f (t :: rest) with | error _ => rw [h1] at h; cases h | ok p =>
            rw [h1, prod_eta p] at h; (try dsimp only at h)
            have hcond : ((strEq (peekWordSpec (t :: rest)) "Done" || strEq (peekWordSpec (t :: rest)) "Otherwise") || strEq (peekWordSpec (t :: rest)) "When") = false := by
              rw [← isBlockEndTok_cons_eq t rest]; exact hf
            obtain ⟨kEnd, hnext⟩ := ihSsL p.2 (p.1 :: acc) ss r h baseEnv io
            refine ⟨kEnd, ?_⟩
            have hbody : EvStmts
                (("keep", .vBool true) :: ("cur", encToks (t :: rest)) :: ("acc", .vList (encStmts acc)) :: baseEnv) io
                parseStmtsWhileBody
                (.next (("w", .vText (peekWordSpec (t :: rest))) :: ("keep", .vBool true) :: ("cur", encToks p.2) :: ("acc", .vList (encStmts (p.1 :: acc))) :: baseEnv) io) :=
              evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (t :: rest) io)))
                (evStmts_single_next (evStmt_if_false_trim (evExpr_pure (by change Except.ok (SFTVal.vBool ((strEq (peekWordSpec (t :: rest)) "Done" || strEq (peekWordSpec (t :: rest)) "Otherwise") || strEq (peekWordSpec (t :: rest)) "When"), io) = _; rw [hcond]))
                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ihS (t :: rest) p.1 p.2 h1 io)))
                    (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))))
                  (envTrim_1 rfl)))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [envTrim_1]; · exact hnext
            · rfl
    -- 2. parseStmtAux
    · intro ts st r h io
      cases ts with
      | nil => cases h
      | cons t rest =>
        cases t with
        | tCount _ => cases h | tText _ => cases h | tDot => cases h
        | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
        | tWord kw =>
          change (if strEq kw "Let" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (v, r1) => match expectWord "be" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseExprAux (f + 1) r2 with | Except.error e => Except.error e | Except.ok (e, r3) => match expectDot r3 with | Except.error err => Except.error err | Except.ok r4 => Except.ok (.sLet v e, r4)
            else if strEq kw "Set" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (v, r1) => match expectWord "to" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseExprAux (f + 1) r2 with | Except.error e => Except.error e | Except.ok (e, r3) => match expectDot r3 with | Except.error err => Except.error err | Except.ok r4 => Except.ok (.sSet v e, r4)
            else if strEq kw "Say" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (e, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => Except.ok (.sSay e, r2)
            else if strEq kw "Give" = true then match expectWord "back" rest with | Except.error e => Except.error e | Except.ok r1 => match parseExprAux (f + 1) r1 with | Except.error e => Except.error e | Except.ok (e, r2) => match expectDot r2 with | Except.error err => Except.error err | Except.ok r3 => Except.ok (.sReturn e, r3)
            else if strEq kw "If" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (cond, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => match parseStmtsAux f r2 [] with | Except.error err => Except.error err | Except.ok (tb, r3) => match r3 with | .tWord w :: r4 => if strEq w "Otherwise" then match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => match parseStmtsAux f r5 [] with | Except.error err => Except.error err | Except.ok (eb, r6) => match expectWord "Done" r6 with | Except.error err => Except.error err | Except.ok r7 => match expectDot r7 with | Except.error err => Except.error err | Except.ok r8 => Except.ok (.sIf cond tb eb, r8) else if strEq w "Done" then match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => Except.ok (.sIf cond tb [], r5) else Except.error _ | [] => Except.error _ | .tCount _ :: _ => Except.error _ | .tText _ :: _ => Except.error _ | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _
            else if strEq kw "While" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (cond, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => match parseStmtsAux f r2 [] with | Except.error err => Except.error err | Except.ok (bd, r3) => match expectWord "Done" r3 with | Except.error err => Except.error err | Except.ok r4 => match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => Except.ok (.sWhile cond bd, r5)
            else if strEq kw "Check" = true then match parseExprAux (f + 1) rest with | Except.error e => Except.error e | Except.ok (sc, r1) => match expectDot r1 with | Except.error err => Except.error err | Except.ok r2 => match parseCheckArms f r2 [] with | Except.error err => Except.error err | Except.ok (arms, r3) => match expectWord "Done" r3 with | Except.error err => Except.error err | Except.ok r4 => match expectDot r4 with | Except.error err => Except.error err | Except.ok r5 => Except.ok (.sCheck sc arms, r5)
            else Except.error _) = Except.ok (st, r) at h
          refine evCall_of_body lk_parse_stmt rfl ?_
          refine evStmts_skip_if (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord kw :: rest) io))) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          apply bool_cases_sh (strEq kw "Let")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "be" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseExprAux (f + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectDot p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h
                    refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Let"), io) = _; rw [ht])) ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 p1.2 h1 io))) ?_
                    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "be" p1.2 r2 h2 io))) ?_
                    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_expr (f + 1) r2 p3.1 p3.2 h3 io))) ?_
                    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p3.2 r h4 io))) ?_
                    exact evStmts_pure rfl
          intro hf; rw [hf, ite_false_sh] at h
          refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Let"), io) = _; rw [hf])) ?_
          apply bool_cases_sh (strEq kw "Set")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "to" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseExprAux (f + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectDot p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h
                    refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Set"), io) = _; rw [ht])) ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 p1.2 h1 io))) ?_
                    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "to" p1.2 r2 h2 io))) ?_
                    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_expr (f + 1) r2 p3.1 p3.2 h3 io))) ?_
                    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p3.2 r h4 io))) ?_
                    exact evStmts_pure rfl
          intro hf; rw [hf, ite_false_sh] at h
          refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Set"), io) = _; rw [hf])) ?_
          apply bool_cases_sh (strEq kw "Say")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h
                refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Say"), io) = _; rw [ht])) ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_expr (f + 1) rest p1.1 p1.2 h1 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p1.2 r h2 io))) ?_
                exact evStmts_pure rfl
          intro hf; rw [hf, ite_false_sh] at h
          refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Say"), io) = _; rw [hf])) ?_
          apply bool_cases_sh (strEq kw "Give")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectWord "back" rest with | error _ => rw [h1] at h; cases h | ok r1 =>
              rw [h1] at h; (try dsimp only at h); cases h2 : parseExprAux (f + 1) r1 with | error _ => rw [h2] at h; cases h | ok p2 =>
                rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectDot p2.2 with | error _ => rw [h3] at h; cases h | ok r3 =>
                  rw [h3] at h; (try dsimp only at h); cases h
                  refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Give"), io) = _; rw [ht])) ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "back" rest r1 h1 io))) ?_
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_expr (f + 1) r1 p2.1 p2.2 h2 io))) ?_
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p2.2 r h3 io))) ?_
                  exact evStmts_pure rfl
          intro hf; rw [hf, ite_false_sh] at h
          refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Give"), io) = _; rw [hf])) ?_
          apply bool_cases_sh (strEq kw "If")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseStmtsAux f r2 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h)
                  cases hr3' : p3.2 with
                  | nil => rw [hr3'] at h; cases h
                  | cons t3 r4 =>
                    rw [hr3'] at h; (try dsimp only at h)
                    cases t3 with
                    | tCount _ => cases h | tText _ => cases h | tDot => cases h
                    | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
                    | tWord w =>
                      (try dsimp only at h)
                      refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "If"), io) = _; rw [ht])) ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_expr (f + 1) rest p1.1 p1.2 h1 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p1.2 r2 h2 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (hSsCall r2 p3.1 p3.2 h3 io))) ?_
                      rw [hr3']
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord w :: r4) io))) ?_
                      apply bool_cases_sh (strEq w "Otherwise")
                      · intro hw; rw [hw, ite_true_sh] at h
                        cases h4 : expectDot r4 with | error _ => rw [h4] at h; cases h | ok r5 =>
                          rw [h4] at h; (try dsimp only at h); cases h5 : parseStmtsAux f r5 [] with | error _ => rw [h5] at h; cases h | ok p5 =>
                            rw [h5, prod_eta p5] at h; (try dsimp only at h); cases h6 : expectWord "Done" p5.2 with | error _ => rw [h6] at h; cases h | ok r7 =>
                              rw [h6] at h; (try dsimp only at h); cases h7 : expectDot r7 with | error _ => rw [h7] at h; cases h | ok r8 =>
                                rw [h7] at h; (try dsimp only at h); cases h
                                refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "Otherwise"), io) = _; rw [hw])) ?_)
                                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot r4 r5 h4 io))) ?_
                                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (hSsCall r5 p5.1 p5.2 h5 io))) ?_
                                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "Done" p5.2 r7 h6 io))) ?_
                                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot r7 r h7 io))) ?_
                                exact evStmts_pure rfl
                      · intro hw; rw [hw, ite_false_sh] at h
                        refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "Otherwise"), io) = _; rw [hw])) ?_
                        apply bool_cases_sh (strEq w "Done")
                        · intro hd; rw [hd, ite_true_sh] at h
                          cases h4 : expectDot r4 with | error _ => rw [h4] at h; cases h | ok r5 =>
                            rw [h4] at h; (try dsimp only at h); cases h
                            refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "Done"), io) = _; rw [hd])) ?_)
                            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot r4 r h4 io))) ?_
                            exact evStmts_pure rfl
                        · intro hd; rw [hd, ite_false_sh] at h; cases h
          intro hf; rw [hf, ite_false_sh] at h
          refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "If"), io) = _; rw [hf])) ?_
          apply bool_cases_sh (strEq kw "While")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseStmtsAux f r2 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "Done" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h5 : expectDot r4 with | error _ => rw [h5] at h; cases h | ok r5 =>
                      rw [h5] at h; (try dsimp only at h); cases h
                      refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "While"), io) = _; rw [ht])) ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_expr (f + 1) rest p1.1 p1.2 h1 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p1.2 r2 h2 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (hSsCall r2 p3.1 p3.2 h3 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "Done" p3.2 r4 h4 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot r4 r h5 io))) ?_
                      exact evStmts_pure rfl
          intro hf; rw [hf, ite_false_sh] at h
          refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "While"), io) = _; rw [hf])) ?_
          apply bool_cases_sh (strEq kw "Check")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : parseExprAux (f + 1) rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectDot p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
                rw [h2] at h; (try dsimp only at h); cases h3 : parseCheckArms f r2 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                  rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectWord "Done" p3.2 with | error _ => rw [h4] at h; cases h | ok r4 =>
                    rw [h4] at h; (try dsimp only at h); cases h5 : expectDot r4 with | error _ => rw [h5] at h; cases h | ok r5 =>
                      rw [h5] at h; (try dsimp only at h); cases h
                      refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "Check"), io) = _; rw [ht])) ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_expr (f + 1) rest p1.1 p1.2 h1 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p1.2 r2 h2 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (hArmsCall r2 p3.1 p3.2 h3 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "Done" p3.2 r4 h4 io))) ?_
                      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot r4 r h5 io))) ?_
                      exact evStmts_pure rfl
          intro hf; rw [hf, ite_false_sh] at h; cases h
    -- 3. parseCheckArms
    · intro cur acc arms r h baseEnv io
      have hstop : cur = r → acc.reverse = arms →
          strEq (peekWordSpec cur) "When" = false →
          EvWhile (.eVar "keep") parseCheckArmsWhileBody
            (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (encCheckArms acc)) :: baseEnv) io
            (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (encCheckArms arms.reverse)) :: baseEnv) io) := by
        intro hc ha hne; subst hc; subst ha; rw [list_reverse_reverse_p]
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word cur io))) ?_
          exact evStmts_single_next (evStmt_if_false_next (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq (peekWordSpec cur) "When"), io) = _; rw [hne])) (evStmts_pure rfl))
        · dsimp only [envBind]; rw [envTrim_0c, envTrim_1]
          · exact evWhile_false (evExpr_pure rfl)
          all_goals rfl
      cases cur with
      | nil => cases h; exact hstop rfl rfl rfl
      | cons t rest =>
        cases t with
        | tCount _ => cases h; exact hstop rfl rfl rfl | tText _ => cases h; exact hstop rfl rfl rfl
        | tDot => cases h; exact hstop rfl rfl rfl | tComma => cases h; exact hstop rfl rfl rfl
        | tLParen => cases h; exact hstop rfl rfl rfl | tRParen => cases h; exact hstop rfl rfl rfl
        | tAposS => cases h; exact hstop rfl rfl rfl
        | tWord w =>
          unfold parseCheckArms at h; (try dsimp only at h)
          apply bool_cases_sh (strEq w "When")
          · intro hw; rw [hw, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h)
              cases hr1' : p1.2 with
              | nil => rw [hr1'] at h; cases h
              | cons t1 r2 =>
                rw [hr1'] at h; (try dsimp only at h)
                cases t1 with
                | tCount _ => cases h | tText _ => cases h | tComma => cases h
                | tLParen => cases h | tRParen => cases h | tAposS => cases h
                | tDot =>
                  (try dsimp only at h)
                  cases h2 : parseStmtsAux f r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
                    rw [h2, prod_eta p2] at h; (try dsimp only at h)
                    have h1' : expectIdent rest = Except.ok (p1.1, .tDot :: r2) := by rw [← hr1']; exact h1
                    have hbody : EvStmts
                        (("keep", .vBool true) :: ("cur", encToks (.tWord w :: rest)) :: ("acc", .vList (encCheckArms acc)) :: baseEnv) io
                        parseCheckArmsWhileBody
                        (.next (("w", .vText w) :: ("keep", .vBool true) :: ("cur", encToks p2.2) :: ("acc", .vList (encCheckArms ((p1.1, [], p2.1) :: acc))) :: baseEnv) io) :=
                      evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord w :: rest) io)))
                        (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "When"), io) = _; rw [hw]))
                          (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 (.tDot :: r2) h1' io)))
                            (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                              (evStmts_skip_if (evExpr_pure rfl)
                                (evStmts_cons_next (evStmt_let (evExpr_pure rfl))
                                  (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (hSsCall r2 p2.1 p2.2 h2 io)))
                                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_3 rfl))))
                                    (envTrim_1 rfl)))))
                              (envTrim_3 rfl))))
                          (envTrim_1 rfl)))
                    refine evWhile_true_next (evExpr_pure rfl) hbody ?_
                    rw [envTrim_1]; · exact ihArmsL p2.2 ((p1.1, [], p2.1) :: acc) arms r h baseEnv io
                    · rfl
                | tWord w2 =>
                  (try dsimp only at h)
                  apply bool_cases_sh (strEq w2 "with")
                  · intro hw2; rw [hw2, ite_true_sh] at h
                    cases h2 : parseBinderList (f + 1) r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
                      rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectDot p2.2 with | error _ => rw [h3] at h; cases h | ok r4 =>
                        rw [h3] at h; (try dsimp only at h); cases h4 : parseStmtsAux f r4 [] with | error _ => rw [h4] at h; cases h | ok p4 =>
                          rw [h4, prod_eta p4] at h; (try dsimp only at h)
                          have h1' : expectIdent rest = Except.ok (p1.1, .tWord w2 :: r2) := by rw [← hr1']; exact h1
                          have hbody : EvStmts
                              (("keep", .vBool true) :: ("cur", encToks (.tWord w :: rest)) :: ("acc", .vList (encCheckArms acc)) :: baseEnv) io
                              parseCheckArmsWhileBody
                              (.next (("w", .vText w) :: ("keep", .vBool true) :: ("cur", encToks p4.2) :: ("acc", .vList (encCheckArms ((p1.1, p2.1, p4.1) :: acc))) :: baseEnv) io) :=
                            evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord w :: rest) io)))
                              (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "When"), io) = _; rw [hw]))
                                (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 (.tWord w2 :: r2) h1' io)))
                                  (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                    (evStmts_skip_if (evExpr_pure rfl)
                                      (evStmts_cons_next (evStmt_let (evExpr_pure rfl))
                                        (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                          (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w2 "with"), io) = _; rw [hw2]))
                                            (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_binders (f + 1) r2 p2.1 p2.2 h2 io)))
                                              (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p2.2 r4 h3 io)))
                                                  (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (hSsCall r4 p4.1 p4.2 h4 io)))
                                                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_3 rfl))))
                                                    (envTrim_2 rfl))))
                                                (envTrim_3 rfl))))
                                            (envTrim_1 rfl)))
                                          (envTrim_1 rfl)))))
                                    (envTrim_3 rfl))))
                                (envTrim_1 rfl)))
                          refine evWhile_true_next (evExpr_pure rfl) hbody ?_
                          rw [envTrim_1]; · exact ihArmsL p4.2 ((p1.1, p2.1, p4.1) :: acc) arms r h baseEnv io
                          · rfl
                  · intro hw2; rw [hw2, ite_false_sh] at h; cases h
          · intro hw; rw [hw, ite_false_sh] at h; cases h; exact hstop rfl rfl hw

private theorem ev_parse_stmts (fuel : Nat) (ts : List Token) (ss : List Stmt) (r : List Token)
    (h : parseStmtsAux fuel ts [] = Except.ok (ss, r)) :
    EvPureCall "parse_stmts" [encToks ts] (.vChoice "StmtListRes" "StmtListOk" [.vList (encStmts ss), encToks r]) := fun io => by
  refine evCall_of_body lk_parse_stmts rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  obtain ⟨kEnd, hw⟩ := (ev_parse_stmt_mutual fuel).1 ts [] ss r h [("toks", encToks ts)] io
  refine evStmts_cons_next (evStmt_while hw) ?_
  exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encStmts_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))

private theorem ev_parse_field_decls_loop (fuel : Nat) :
    ∀ cur acc fs r, parseFieldDecls fuel cur acc = Except.ok (fs, r) → ∀ baseEnv io,
      EvWhile (.eVar "keep") parseFieldDeclsWhileBody
        (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", encFieldDecls acc) :: baseEnv) io
        (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", encFieldDecls fs.reverse) :: baseEnv) io) := by
  induction fuel with
  | zero => intro _ _ _ _ h; cases h
  | succ f ih =>
    intro cur acc fs r h baseEnv io
    change (match expectIdent cur with | Except.error e => Except.error e | Except.ok (fn, r1) => match expectWord "as" r1 with | Except.error e => Except.error e | Except.ok r2 => match parseTypeAux (f + 1) r2 with | Except.error e => Except.error e | Except.ok (fty, r3) => match r3 with | .tComma :: r4 => (match r4 with | .tWord w :: r5 => if strEq w "or" then Except.ok (((fn, fty) :: acc).reverse, r3) else if strEq w "and" then parseFieldDecls f r5 ((fn, fty) :: acc) else parseFieldDecls f r4 ((fn, fty) :: acc) | [] => Except.error _ | .tCount _ :: _ => Except.error _ | .tText _ :: _ => Except.error _ | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _) | .tWord w :: r4 => if strEq w "and" then parseFieldDecls f r4 ((fn, fty) :: acc) else Except.ok (((fn, fty) :: acc).reverse, r3) | [] => Except.ok (((fn, fty) :: acc).reverse, []) | .tCount _ :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tText _ :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tDot :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tLParen :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tRParen :: _ => Except.ok (((fn, fty) :: acc).reverse, r3) | .tAposS :: _ => Except.ok (((fn, fty) :: acc).reverse, r3)) = Except.ok (fs, r) at h
    cases h1 : expectIdent cur with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h); cases h2 : expectWord "as" p1.2 with | error _ => rw [h2] at h; cases h | ok r2 =>
        rw [h2] at h; (try dsimp only at h); cases h3 : parseTypeAux (f + 1) r2 with | error _ => rw [h3] at h; cases h | ok p3 =>
          rw [h3, prod_eta p3] at h; (try dsimp only at h)
          have hstep : ∀ (nextCur : List Token) (nextKeep : Bool),
              EvStmts
                (("fd", encFieldDecl (p1.1, p3.1)) :: ("r3", encToks p3.2) :: ("fty", encFType p3.1) :: ("tr", .vChoice "TypeRes" "TypeOk" [encFType p3.1, encToks p3.2]) :: ("r2", encToks r2) :: ("ras", .vChoice "RestRes" "RestOk" [encToks r2]) :: ("r1", encToks p1.2) :: ("fname", .vText p1.1) :: ("idr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", encFieldDecls ((p1.1, p3.1) :: acc)) :: baseEnv) io
                [nthStmt 2 (stmtCheckArmBody 1 (nthStmt 1 (stmtCheckArmBody 1 (nthStmt 1 (stmtCheckArmBody 1 (nthStmt 1 parseFieldDeclsWhileBody))))))]
                (.next (("fd", encFieldDecl (p1.1, p3.1)) :: ("r3", encToks p3.2) :: ("fty", encFType p3.1) :: ("tr", .vChoice "TypeRes" "TypeOk" [encFType p3.1, encToks p3.2]) :: ("r2", encToks r2) :: ("ras", .vChoice "RestRes" "RestOk" [encToks r2]) :: ("r1", encToks p1.2) :: ("fname", .vText p1.1) :: ("idr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", encFieldDecls ((p1.1, p3.1) :: acc)) :: baseEnv) io) →
              EvWhile (.eVar "keep") parseFieldDeclsWhileBody
                (("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", encFieldDecls ((p1.1, p3.1) :: acc)) :: baseEnv) io
                (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", encFieldDecls fs.reverse) :: baseEnv) io) →
              EvWhile (.eVar "keep") parseFieldDeclsWhileBody
                (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", encFieldDecls acc) :: baseEnv) io
                (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", encFieldDecls fs.reverse) :: baseEnv) io) := by
            intro nextCur nextKeep hif hrest
            have hbody : EvStmts
                (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", encFieldDecls acc) :: baseEnv) io
                parseFieldDeclsWhileBody
                (.next (("idr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", encFieldDecls ((p1.1, p3.1) :: acc)) :: baseEnv) io) :=
              evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident cur p1.1 p1.2 h1 io)))
                (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "as" p1.2 r2 h2 io)))
                    (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                      (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_type (f + 1) r2 p3.1 p3.2 h3 io)))
                        (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                          (evStmts_cons_next (evStmt_let (evExpr_pure rfl))
                            (evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) hif))
                          (envTrim_3 rfl))))
                      (envTrim_2 rfl))))
                  (envTrim_3 rfl)))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [envTrim_1]; · exact hrest
            · rfl
          cases hr3' : p3.2 with
          | nil =>
            rw [hr3'] at h; cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
            exact hstep [] false (evStmts_single_next (evStmt_if_true_eq (evExpr_pure rfl) (evStmts_pure rfl) rfl)) (evWhile_false (evExpr_pure rfl))
          | cons t3 r4 =>
            rw [hr3'] at h; (try dsimp only at h)
            cases t3 with
            | tCount c =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
              exact hstep (.tCount c :: r4) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tText s =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
              exact hstep (.tText s :: r4) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tDot =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
              exact hstep (.tDot :: r4) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tLParen =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
              exact hstep (.tLParen :: r4) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tRParen =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
              exact hstep (.tRParen :: r4) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tAposS =>
              cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
              exact hstep (.tAposS :: r4) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
            | tWord w =>
              (try dsimp only at h)
              apply bool_cases_sh (strEq w "and")
              · intro hw; rw [hw, ite_true_sh] at h; rw [hr3'] at hstep
                refine hstep r4 true ?_ (ih r4 ((p1.1, p3.1) :: acc) fs r h baseEnv io)
                exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_true_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))) (envTrim_1 rfl))
              · intro hw; rw [hw, ite_false_sh] at h; cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3'] at hstep
                refine hstep (.tWord w :: r4) false ?_ (evWhile_false (evExpr_pure rfl))
                exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))) (envTrim_1 rfl))
            | tComma =>
              (try dsimp only at h)
              cases hr4' : r4 with
              | nil => rw [hr4'] at h; cases h
              | cons t4 r5 =>
                rw [hr4'] at h; (try dsimp only at h)
                cases t4 with
                | tCount _ => cases h | tText _ => cases h | tDot => cases h | tComma => cases h
                | tLParen => cases h | tRParen => cases h | tAposS => cases h
                | tWord w =>
                  (try dsimp only at h)
                  apply bool_cases_sh (strEq w "or")
                  · intro ho; rw [ho, ite_true_sh] at h; cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr3', hr4'] at hstep
                    refine hstep (.tComma :: .tWord w :: r5) false ?_ (evWhile_false (evExpr_pure rfl))
                    exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_true_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "or"), io) = _; rw [ho])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))
                  · intro ho; rw [ho, ite_false_sh] at h
                    apply bool_cases_sh (strEq w "and")
                    · intro ha; rw [ha, ite_true_sh] at h; rw [hr3', hr4'] at hstep
                      refine hstep r5 true ?_ (ih r5 ((p1.1, p3.1) :: acc) fs r h baseEnv io)
                      exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "or"), io) = _; rw [ho])) (evStmts_single_next (evStmt_if_true_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [ha])) (evStmts_pure rfl) rfl)) rfl)) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))
                    · intro ha; rw [ha, ite_false_sh] at h; rw [hr3', hr4'] at hstep
                      refine hstep (.tWord w :: r5) true ?_ (ih (.tWord w :: r5) ((p1.1, p3.1) :: acc) fs r h baseEnv io)
                      exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "or"), io) = _; rw [ho])) (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "and"), io) = _; rw [ha])) (evStmts_pure rfl) rfl)) rfl)) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))

private theorem ev_parse_field_decls (fuel : Nat) (ts : List Token) (fs : List (String × FType)) (r : List Token)
    (h : parseFieldDecls fuel ts [] = Except.ok (fs, r)) :
    EvPureCall "parse_field_decls" [encToks ts] (.vChoice "FieldDeclListRes" "FieldDeclListOk" [encFieldDecls fs, encToks r]) := fun io => by
  refine evCall_of_body lk_parse_field_decls rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while (ev_parse_field_decls_loop fuel ts [] fs r h [("toks", encToks ts)] io)) ?_
  exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))

private theorem ev_parse_variants_loop (fuel : Nat) :
    ∀ cur acc vs r, parseVariantDecls fuel cur acc = Except.ok (vs, r) → ∀ baseEnv io,
      EvWhile (.eVar "keep") parseVariantsWhileBody
        (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map encVariantDef)) :: baseEnv) io
        (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (vs.reverse.map encVariantDef)) :: baseEnv) io) := by
  induction fuel with
  | zero => intro _ _ _ _ h; cases h
  | succ f ih =>
    intro cur acc vs r h baseEnv io
    rw [parseVariantDecls_step] at h
    cases h1 : expectIdent cur with | error _ => rw [h1] at h; cases h | ok p1 =>
      rw [h1, prod_eta p1] at h; (try dsimp only at h)
      cases hp : parseVariantPay f p1.2 with
      | error _ => rw [hp] at h; cases h
      | ok p2 =>
        rw [hp, prod_eta p2] at h; (try dsimp only at h)
        let vd : VariantDef := ⟨p1.1, p2.1⟩
        have hpayIf : EvStmt
            (("nw", .vText (peekWordSpec p1.2)) :: ("after_v", encToks p1.2) :: ("payload", encFieldDecls []) :: ("r1", encToks p1.2) :: ("vname", .vText p1.1) :: ("vr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map encVariantDef)) :: baseEnv) io
            (nthStmt 3 (stmtCheckArmBody 1 (nthStmt 1 parseVariantsWhileBody)))
            (.next (("nw", .vText (peekWordSpec p1.2)) :: ("after_v", encToks p2.2) :: ("payload", encFieldDecls p2.1) :: ("r1", encToks p1.2) :: ("vname", .vText p1.1) :: ("vr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map encVariantDef)) :: baseEnv) io) := by
          unfold parseVariantPay at hp
          cases hr1' : p1.2 with
          | nil =>
            rw [hr1'] at hp; cases hp
            exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
          | cons t1 r2' =>
            rw [hr1'] at hp
            cases t1 with
            | tCount _ => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
            | tText _ => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
            | tDot => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
            | tComma => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
            | tLParen => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
            | tRParen => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
            | tAposS => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
            | tWord w =>
              (try dsimp only at hp)
              apply bool_cases_sh (strEq w "with")
              · intro hw; rw [hw, ite_true_sh] at hp
                apply evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw]))
                · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_field_decls (f + 1) r2' p2.1 p2.2 hp io))) ?_
                  exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))
                · exact envTrim_1 rfl
              · intro hw; rw [hw, ite_false_sh] at hp; cases hp
                exact evStmt_if_false_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw])) (evStmts_nil _ _) (envTrim_0 rfl)
        have hstep : ∀ (nextCur : List Token) (nextKeep : Bool),
            EvStmts
              (("vdef", encVariantDef vd) :: ("nw", .vText (peekWordSpec p1.2)) :: ("after_v", encToks p2.2) :: ("payload", encFieldDecls p2.1) :: ("r1", encToks p1.2) :: ("vname", .vText p1.1) :: ("vr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList ((vd :: acc).map encVariantDef)) :: baseEnv) io
              [nthStmt 6 (stmtCheckArmBody 1 (nthStmt 1 parseVariantsWhileBody))]
              (.next (("vdef", encVariantDef vd) :: ("nw", .vText (peekWordSpec p1.2)) :: ("after_v", encToks p2.2) :: ("payload", encFieldDecls p2.1) :: ("r1", encToks p1.2) :: ("vname", .vText p1.1) :: ("vr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", .vList ((vd :: acc).map encVariantDef)) :: baseEnv) io) →
            EvWhile (.eVar "keep") parseVariantsWhileBody
              (("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", .vList ((vd :: acc).map encVariantDef)) :: baseEnv) io
              (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (vs.reverse.map encVariantDef)) :: baseEnv) io) →
            EvWhile (.eVar "keep") parseVariantsWhileBody
              (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map encVariantDef)) :: baseEnv) io
              (.next (("keep", .vBool false) :: ("cur", encToks r) :: ("acc", .vList (vs.reverse.map encVariantDef)) :: baseEnv) io) := by
          intro nextCur nextKeep hif hrest
          have hbody : EvStmts
              (("keep", .vBool true) :: ("cur", encToks cur) :: ("acc", .vList (acc.map encVariantDef)) :: baseEnv) io
              parseVariantsWhileBody
              (.next (("vr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("keep", .vBool nextKeep) :: ("cur", encToks nextCur) :: ("acc", .vList ((vd :: acc).map encVariantDef)) :: baseEnv) io) := by
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident cur p1.1 p1.2 h1 io))) ?_
            refine evStmts_single_next ?_; apply evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
            · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word p1.2 io))) ?_
              refine evStmts_cons_next hpayIf ?_
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
              exact hif
            · exact envTrim_6 rfl
          refine evWhile_true_next (evExpr_pure rfl) hbody ?_
          rw [envTrim_1]; · exact hrest
          · rfl
        cases hr2' : p2.2 with
        | nil =>
          rw [hr2'] at h; cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
          exact hstep [] false (evStmts_single_next (evStmt_if_true_eq (evExpr_pure rfl) (evStmts_pure rfl) rfl)) (evWhile_false (evExpr_pure rfl))
        | cons t2 r3 =>
          rw [hr2'] at h; (try dsimp only at h)
          cases t2 with
          | tCount c =>
            cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
            exact hstep (.tCount c :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
          | tText s =>
            cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
            exact hstep (.tText s :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_1 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
          | tDot =>
            cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
            exact hstep (.tDot :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
          | tLParen =>
            cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
            exact hstep (.tLParen :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
          | tRParen =>
            cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
            exact hstep (.tRParen :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
          | tAposS =>
            cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
            exact hstep (.tAposS :: r3) false (evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_0 rfl)))) (envTrim_1 rfl))) (evWhile_false (evExpr_pure rfl))
          | tWord w =>
            (try dsimp only at h)
            apply bool_cases_sh (strEq w "or")
            · intro hw; rw [hw, ite_true_sh] at h; rw [hr2'] at hstep
              refine hstep r3 true ?_ (ih r3 (vd :: acc) vs r h baseEnv io)
              exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_true_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "or"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))) (envTrim_1 rfl))
            · intro hw; rw [hw, ite_false_sh] at h; cases h; rw [list_reverse_reverse_p] at hstep ⊢; rw [hr2'] at hstep
              refine hstep (.tWord w :: r3) false ?_ (evWhile_false (evExpr_pure rfl))
              exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "or"), io) = _; rw [hw])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))) (envTrim_1 rfl))
          | tComma =>
            (try dsimp only at h)
            cases hr3' : r3 with
            | nil => rw [hr3'] at h; cases h
            | cons t3 r4 =>
              rw [hr3'] at h; (try dsimp only at h)
              cases t3 with
              | tCount _ => cases h | tText _ => cases h | tDot => cases h | tComma => cases h
              | tLParen => cases h | tRParen => cases h | tAposS => cases h
              | tWord w =>
                (try dsimp only at h)
                apply bool_cases_sh (strEq w "or")
                · intro ho; rw [ho, ite_true_sh] at h; rw [hr2', hr3'] at hstep
                  refine hstep r4 true ?_ (ih r4 (vd :: acc) vs r h baseEnv io)
                  exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_true_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "or"), io) = _; rw [ho])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))
                · intro ho; rw [ho, ite_false_sh] at h; rw [hr2', hr3'] at hstep
                  refine hstep (.tWord w :: r4) true ?_ (ih (.tWord w :: r4) (vd :: acc) vs r h baseEnv io)
                  exact evStmts_single_next (evStmt_if_false_trim (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_skip_if (evExpr_pure rfl) (evStmts_cons_next (evStmt_let (evExpr_pure rfl)) (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_single_next (evStmt_if_false_eq (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "or"), io) = _; rw [ho])) (evStmts_pure rfl) rfl)) (envTrim_1 rfl)))))) (envTrim_2 rfl)))) (envTrim_1 rfl))

private theorem ev_parse_variants (fuel : Nat) (ts : List Token) (vs : List VariantDef) (r : List Token)
    (h : parseVariantDecls fuel ts [] = Except.ok (vs, r)) :
    EvPureCall "parse_variants" [encToks ts] (.vChoice "VariantListRes" "VariantListOk" [.vList (vs.map encVariantDef), encToks r]) := fun io => by
  refine evCall_of_body lk_parse_variants rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while (ev_parse_variants_loop fuel ts [] vs r h [("toks", encToks ts)] io)) ?_
  exact evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse, list_reverse_reverse_p])) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))

private theorem ev_parse_program_loop (fuel : Nat) :
    ∀ cur recs chs fns p, parseProgramAux fuel cur recs chs fns = Except.ok p → ∀ baseEnv io,
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur"))) parseProgramWhileBody
        (("cur", encToks cur) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io
        (.next (("cur", encToks []) :: ("fns", .vList (p.functions.reverse.map encFnDef)) :: ("chs", .vList (p.choices.reverse.map encChoiceDef)) :: ("recs", .vList (p.records.reverse.map encRecordDef)) :: baseEnv) io) := by
  induction fuel with
  | zero =>
    intro cur recs chs fns p h baseEnv io
    cases cur with
    | nil => cases h; rw [list_reverse_reverse_p, list_reverse_reverse_p, list_reverse_reverse_p]; exact evWhile_false (evExpr_pure rfl)
    | cons _ _ => cases h
  | succ f ih =>
    intro cur recs chs fns p h baseEnv io
    cases cur with
    | nil => cases h; rw [list_reverse_reverse_p, list_reverse_reverse_p, list_reverse_reverse_p]; exact evWhile_false (evExpr_pure rfl)
    | cons t rest =>
      cases t with
      | tCount _ => cases h | tText _ => cases h | tDot => cases h
      | tComma => cases h | tLParen => cases h | tRParen => cases h | tAposS => cases h
      | tWord s =>
        change (if (strEq s "A" || strEq s "An") = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (tn, r1) => match r1 with | .tWord w :: r2 => if strEq w "has" then match parseFieldDecls (f + 1) r2 [] with | Except.error e => Except.error e | Except.ok (fs, r3) => match expectDot r3 with | Except.error e => Except.error e | Except.ok r4 => parseProgramAux f r4 (⟨tn, fs⟩ :: recs) chs fns else if strEq w "can" then match expectWord "be" r2 with | Except.error e => Except.error e | Except.ok r3 => match parseVariantDecls (f + 1) r3 [] with | Except.error e => Except.error e | Except.ok (vs, r4) => match expectDot r4 with | Except.error e => Except.error e | Except.ok r5 => parseProgramAux f r5 recs (⟨tn, vs⟩ :: chs) fns else Except.error _ | [] => Except.error _ | .tCount _ :: _ => Except.error _ | .tText _ :: _ => Except.error _ | .tDot :: _ => Except.error _ | .tComma :: _ => Except.error _ | .tLParen :: _ => Except.error _ | .tRParen :: _ => Except.error _ | .tAposS :: _ => Except.error _
          else if strEq s "To" = true then match expectIdent rest with | Except.error e => Except.error e | Except.ok (fn, r1) => match (match r1 with | .tWord w :: r2 => if strEq w "with" then parseFieldDecls (f + 1) r2 [] else Except.ok ([], r1) | [] => Except.ok ([], []) | .tCount _ :: _ => Except.ok ([], r1) | .tText _ :: _ => Except.ok ([], r1) | .tDot :: _ => Except.ok ([], r1) | .tComma :: _ => Except.ok ([], r1) | .tLParen :: _ => Except.ok ([], r1) | .tRParen :: _ => Except.ok ([], r1) | .tAposS :: _ => Except.ok ([], r1)) with | Except.error e => Except.error e | Except.ok (ps, r2) => match expectWord "returning" r2 with | Except.error e => Except.error e | Except.ok r3 => match parseTypeAux (f + 1) r3 with | Except.error e => Except.error e | Except.ok (rt, r4) => match expectDot r4 with | Except.error e => Except.error e | Except.ok r5 => match parseStmtsAux (f + 1) r5 [] with | Except.error e => Except.error e | Except.ok (bd, r6) => match expectWord "Done" r6 with | Except.error e => Except.error e | Except.ok r7 => match expectDot r7 with | Except.error e => Except.error e | Except.ok r8 => parseProgramAux f r8 recs chs (⟨fn, ps, rt, bd⟩ :: fns)
          else Except.error _) = Except.ok p at h
        apply bool_cases_sh (strEq s "A" || strEq s "An")
        · intro ha; rw [ha, ite_true_sh] at h
          cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
            rw [h1, prod_eta p1] at h; (try dsimp only at h)
            cases hr1' : p1.2 with
            | nil => rw [hr1'] at h; cases h
            | cons t1 r2 =>
              rw [hr1'] at h; (try dsimp only at h)
              cases t1 with
              | tCount _ => cases h | tText _ => cases h | tDot => cases h | tComma => cases h
              | tLParen => cases h | tRParen => cases h | tAposS => cases h
              | tWord kw =>
                (try dsimp only at h)
                apply bool_cases_sh (strEq kw "has")
                · intro hh; rw [hh, ite_true_sh] at h
                  cases h2 : parseFieldDecls (f + 1) r2 [] with | error _ => rw [h2] at h; cases h | ok p2 =>
                    rw [h2, prod_eta p2] at h; (try dsimp only at h); cases h3 : expectDot p2.2 with | error _ => rw [h3] at h; cases h | ok r4 =>
                      rw [h3] at h; (try dsimp only at h); (try dsimp only at h)
                      have h1' : expectIdent rest = Except.ok (p1.1, .tWord kw :: r2) := by rw [← hr1']; exact h1
                      have hbody : EvStmts
                          (("cur", encToks (.tWord s :: rest)) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io
                          parseProgramWhileBody
                          (.next (("w", .vText s) :: ("cur", encToks r4) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList ((⟨p1.1, p2.1⟩ :: recs).map encRecordDef)) :: baseEnv) io) :=
                        evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord s :: rest) io)))
                          (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "A" || strEq s "An"), io) = _; rw [ha]))
                            (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 (.tWord kw :: r2) h1' io)))
                              (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord kw :: r2) io)))
                                  (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "has"), io) = _; rw [hh]))
                                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_field_decls (f + 1) r2 p2.1 p2.2 h2 io)))
                                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                        (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p2.2 r4 h3 io)))
                                          (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))))
                                        (envTrim_3 rfl))))
                                    (envTrim_1 rfl))))
                                (envTrim_3 rfl))))
                            (envTrim_1 rfl)))
                      refine evWhile_true_next (evExpr_pure rfl) hbody ?_
                      rw [envTrim_1]; · exact ih r4 (⟨p1.1, p2.1⟩ :: recs) chs fns p h baseEnv io
                      · rfl
                · intro hh; rw [hh, ite_false_sh] at h
                  apply bool_cases_sh (strEq kw "can")
                  · intro hc; rw [hc, ite_true_sh] at h
                    cases h2 : expectWord "be" r2 with | error _ => rw [h2] at h; cases h | ok r3 =>
                      rw [h2] at h; (try dsimp only at h); cases h3 : parseVariantDecls (f + 1) r3 [] with | error _ => rw [h3] at h; cases h | ok p3 =>
                        rw [h3, prod_eta p3] at h; (try dsimp only at h); cases h4 : expectDot p3.2 with | error _ => rw [h4] at h; cases h | ok r5 =>
                          rw [h4] at h; (try dsimp only at h); (try dsimp only at h)
                          have h1' : expectIdent rest = Except.ok (p1.1, .tWord kw :: r2) := by rw [← hr1']; exact h1
                          have hbody : EvStmts
                              (("cur", encToks (.tWord s :: rest)) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io
                              parseProgramWhileBody
                              (.next (("w", .vText s) :: ("cur", encToks r5) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList ((⟨p1.1, p3.1⟩ :: chs).map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io) :=
                            evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord s :: rest) io)))
                              (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "A" || strEq s "An"), io) = _; rw [ha]))
                                (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 (.tWord kw :: r2) h1' io)))
                                  (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord kw :: r2) io)))
                                      (evStmts_single_next (evStmt_if_false_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "has"), io) = _; rw [hh]))
                                        (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq kw "can"), io) = _; rw [hc]))
                                          (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "be" r2 r3 h2 io)))
                                            (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                              (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_variants (f + 1) r3 p3.1 p3.2 h3 io)))
                                                (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                  (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p3.2 r5 h4 io)))
                                                    (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))))
                                                  (envTrim_3 rfl))))
                                              (envTrim_2 rfl))))
                                          (envTrim_1 rfl)))
                                        (envTrim_0 rfl))))
                                    (envTrim_3 rfl))))
                                (envTrim_1 rfl)))
                          refine evWhile_true_next (evExpr_pure rfl) hbody ?_
                          rw [envTrim_1]; · exact ih r5 recs (⟨p1.1, p3.1⟩ :: chs) fns p h baseEnv io
                          · rfl
                  · intro hc; rw [hc, ite_false_sh] at h; cases h
        · intro ha; rw [ha, ite_false_sh] at h
          apply bool_cases_sh (strEq s "To")
          · intro ht; rw [ht, ite_true_sh] at h
            cases h1 : expectIdent rest with | error _ => rw [h1] at h; cases h | ok p1 =>
              rw [h1, prod_eta p1] at h; (try dsimp only at h)
              cases hp : (match p1.2 with | .tWord w :: r2 => if strEq w "with" then parseFieldDecls (f + 1) r2 [] else Except.ok ([], p1.2) | [] => Except.ok ([], []) | .tCount _ :: _ => Except.ok ([], p1.2) | .tText _ :: _ => Except.ok ([], p1.2) | .tDot :: _ => Except.ok ([], p1.2) | .tComma :: _ => Except.ok ([], p1.2) | .tLParen :: _ => Except.ok ([], p1.2) | .tRParen :: _ => Except.ok ([], p1.2) | .tAposS :: _ => Except.ok ([], p1.2)) with
              | error _ => rw [hp] at h; cases h
              | ok p2 =>
                rw [hp, prod_eta p2] at h; (try dsimp only at h)
                cases h3 : expectWord "returning" p2.2 with | error _ => rw [h3] at h; cases h | ok r3 =>
                  rw [h3] at h; (try dsimp only at h); cases h4 : parseTypeAux (f + 1) r3 with | error _ => rw [h4] at h; cases h | ok p4 =>
                    rw [h4, prod_eta p4] at h; (try dsimp only at h); cases h5 : expectDot p4.2 with | error _ => rw [h5] at h; cases h | ok r5 =>
                      rw [h5] at h; (try dsimp only at h); cases h6 : parseStmtsAux (f + 1) r5 [] with | error _ => rw [h6] at h; cases h | ok p6 =>
                        rw [h6, prod_eta p6] at h; (try dsimp only at h); cases h7 : expectWord "Done" p6.2 with | error _ => rw [h7] at h; cases h | ok r7 =>
                          rw [h7] at h; (try dsimp only at h); cases h8 : expectDot r7 with | error _ => rw [h8] at h; cases h | ok r8 =>
                            rw [h8] at h; (try dsimp only at h); (try dsimp only at h)
                            let fdef : FnDef := ⟨p1.1, p2.1, p4.1, p6.1⟩
                            have hpsIf : EvStmt
                                (("nw", .vText (peekWordSpec p1.2)) :: ("after_p", encToks p1.2) :: ("params", encFieldDecls []) :: ("r1", encToks p1.2) :: ("fname", .vText p1.1) :: ("fnr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("w", .vText s) :: ("cur", encToks (.tWord s :: rest)) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io
                                (nthStmt 3 (stmtCheckArmBody 1 (nthStmt 1 (stmtIfThen (nthStmt 0 (stmtIfElse (nthStmt 1 parseProgramWhileBody)))))))
                                (.next (("nw", .vText (peekWordSpec p1.2)) :: ("after_p", encToks p2.2) :: ("params", encFieldDecls p2.1) :: ("r1", encToks p1.2) :: ("fname", .vText p1.1) :: ("fnr", .vChoice "IdentRes" "IdentOk" [.vText p1.1, encToks p1.2]) :: ("w", .vText s) :: ("cur", encToks (.tWord s :: rest)) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io) := by
                              cases hr1' : p1.2 with
                              | nil =>
                                rw [hr1'] at hp; cases hp
                                exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                              | cons t1 r2' =>
                                rw [hr1'] at hp
                                cases t1 with
                                | tCount _ => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                                | tText _ => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                                | tDot => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                                | tComma => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                                | tLParen => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                                | tRParen => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                                | tAposS => cases hp; exact evStmt_if_false_trim (evExpr_pure rfl) (evStmts_nil _ _) (envTrim_0 rfl)
                                | tWord w =>
                                  (try dsimp only at hp)
                                  apply bool_cases_sh (strEq w "with")
                                  · intro hw; rw [hw, ite_true_sh] at hp
                                    apply evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw]))
                                    · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_field_decls (f + 1) r2' p2.1 p2.2 hp io))) ?_
                                      exact evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))
                                    · exact envTrim_1 rfl
                                  · intro hw; rw [hw, ite_false_sh] at hp; cases hp
                                    exact evStmt_if_false_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq w "with"), io) = _; rw [hw])) (evStmts_nil _ _) (envTrim_0 rfl)
                            have hbody : EvStmts
                                (("cur", encToks (.tWord s :: rest)) :: ("fns", .vList (fns.map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io
                                parseProgramWhileBody
                                (.next (("w", .vText s) :: ("cur", encToks r8) :: ("fns", .vList ((fdef :: fns).map encFnDef)) :: ("chs", .vList (chs.map encChoiceDef)) :: ("recs", .vList (recs.map encRecordDef)) :: baseEnv) io) :=
                              evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word (.tWord s :: rest) io)))
                                (evStmts_single_next (evStmt_if_false_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "A" || strEq s "An"), io) = _; rw [ha]))
                                  (evStmts_single_next (evStmt_if_true_trim (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq s "To"), io) = _; rw [ht]))
                                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_ident rest p1.1 p1.2 h1 io)))
                                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                        (evStmts_cons_next (evStmt_let (evExpr_pure rfl))
                                          (evStmts_cons_next (evStmt_let (evExpr_pure rfl))
                                            (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_peek_word p1.2 io)))
                                              (evStmts_cons_next hpsIf
                                                (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "returning" p2.2 r3 h3 io)))
                                                  (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_type (f + 1) r3 p4.1 p4.2 h4 io)))
                                                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                        (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot p4.2 r5 h5 io)))
                                                          (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                            (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_stmts (f + 1) r5 p6.1 p6.2 h6 io)))
                                                              (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                                (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_expect_word "Done" p6.2 r7 h7 io)))
                                                                  (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl
                                                                    (evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_expect_dot r7 r8 h8 io)))
                                                                      (evStmts_single_next (evStmt_check_next_eq (evExpr_pure rfl) rfl rfl (evStmts_pure rfl) (envTrim_2 rfl))))
                                                                    (envTrim_2 rfl))))
                                                                (envTrim_3 rfl))))
                                                            (envTrim_2 rfl))))
                                                        (envTrim_3 rfl))))
                                                    (envTrim_2 rfl))))))))
                                        (envTrim_6 rfl))))
                                    (envTrim_1 rfl)))
                                  (envTrim_0 rfl)))
                            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
                            rw [envTrim_1]; · exact ih r8 recs chs (fdef :: fns) p h baseEnv io
                            · rfl
          · intro ht; rw [ht, ite_false_sh] at h; cases h

theorem ev_parse_program (ts : List Token) (ast : Program)
    (h : parseTokens ts = Except.ok ast) :
    EvPureCall "parse_program" [encToks ts] (.vChoice "ProgRes" "ProgOk" [encProgram ast]) := fun io => by
  refine evCall_of_body lk_parse_program rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while (ev_parse_program_loop (ts.length * 4 + 16) ts [] [] [] ast h [("toks", encToks ts)] io)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_record (evFieldExprs_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList (ast.records.map encRecordDef)); rw [← list_map_reverse encRecordDef, list_reverse_reverse_p])) (evFieldExprs_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList (ast.choices.map encChoiceDef)); rw [← list_map_reverse encChoiceDef, list_reverse_reverse_p])) (evFieldExprs_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList (ast.functions.map encFnDef)); rw [← list_map_reverse encFnDef, list_reverse_reverse_p])) (evFieldExprs_nil _ _)))))) ?_
  exact evStmts_pure rfl

end SFT.Applications.FoldProse.SelfHostParser
