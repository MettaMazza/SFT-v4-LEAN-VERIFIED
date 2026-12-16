import SFT.Applications.FoldProse.SelfHostCore

/-!
# FoldProse Layer 12g: Self-Hosted Compiler Backend Equivalence (`SelfHostBackend`)

Proves with **zero axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`)
that Stage 5 of the self-hosted FoldProse compiler (`escape_text`, `encode_arity_of_exprs`,
`emit_expr`, `emit_stmt`, `emit_stmts`, `join_lines_nl`, `emit_program_bc`) produces the **exact**
same canonical prefix-free `.sftbc` bytecode string as `Bytecode.encodeProgram (Compiler.compileProgram p)`
across ALL programs with NUL-free string literals (including full multi-byte UTF-8)!
-/

namespace SFT.Applications.FoldProse.SelfHostBackend

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.Compiler
open SFT.Applications.FoldProse.CodecSoundness
open SFT.Applications.FoldProse.ProseSoundness
open SFT.Applications.FoldProse.SelfHostCompiler
open SFT.Applications.FoldProse.SelfHostCore

/-! ### 1. NUL-Free AST Predicate (`ProgNoNul`) -/

mutual
  def ExprNoNul : Expr → Prop
    | .eCount _ => True
    | .ePart _ => True
    | .eRatio _ => True
    | .eEmptyOne => True
    | .eBool _ => True
    | .eText s => AllNonNulChars (SFT.Host.Text.chars s)
    | .eEmptyList _ => True
    | .eVar _ => True
    | .eUn _ a => ExprNoNul a
    | .eBin _ l r => ExprNoNul l ∧ ExprNoNul r
    | .eListSet x p v => ExprNoNul x ∧ ExprNoNul p ∧ ExprNoNul v
    | .eTextSlice t s l => ExprNoNul t ∧ ExprNoNul s ∧ ExprNoNul l
    | .eRecord _ fs => FieldExprsNoNul fs
    | .eField t _ => ExprNoNul t
    | .eChoice _ _ args => ExprListNoNul args
    | .eCall _ args => ExprListNoNul args
    | .eReadLine => True
    | .eReadSource => True

  def FieldExprsNoNul : List (String × Expr) → Prop
    | [] => True
    | (_, e) :: rest => ExprNoNul e ∧ FieldExprsNoNul rest

  def ExprListNoNul : List Expr → Prop
    | [] => True
    | e :: rest => ExprNoNul e ∧ ExprListNoNul rest
end

mutual
  def StmtNoNul : Stmt → Prop
    | .sLet _ e => ExprNoNul e
    | .sSet _ e => ExprNoNul e
    | .sSay e => ExprNoNul e
    | .sReturn e => ExprNoNul e
    | .sIf c tb eb => ExprNoNul c ∧ StmtsNoNul tb ∧ StmtsNoNul eb
    | .sWhile c b => ExprNoNul c ∧ StmtsNoNul b
    | .sCheck sc arms => ExprNoNul sc ∧ CheckArmsNoNul arms

  def StmtsNoNul : List Stmt → Prop
    | [] => True
    | s :: rest => StmtNoNul s ∧ StmtsNoNul rest

  def CheckArmsNoNul : List (String × List String × List Stmt) → Prop
    | [] => True
    | (_, _, bd) :: rest => StmtsNoNul bd ∧ CheckArmsNoNul rest
end

def FnsNoNul : List FnDef → Prop
  | [] => True
  | f :: rest => StmtsNoNul f.body ∧ FnsNoNul rest

def ProgNoNul (p : Program) : Prop := FnsNoNul p.functions

/-! ### 2. `lookupFn` Receipts & Utility Lemmas -/

private theorem lk_escape_text : lookupFn selfHostFns "escape_text" = some fn_escape_text := lkFn_escape_text
private theorem lk_encode_arity : lookupFn selfHostFns "encode_arity_of_exprs" = some fn_encode_arity_of_exprs := lkFn_encode_arity_of_exprs
private theorem lk_emit_expr : lookupFn selfHostFns "emit_expr" = some fn_emit_expr := lkFn_emit_expr
private theorem lk_emit_stmts : lookupFn selfHostFns "emit_stmts" = some fn_emit_stmts := lkFn_emit_stmts
private theorem lk_emit_stmt : lookupFn selfHostFns "emit_stmt" = some fn_emit_stmt := lkFn_emit_stmt
private theorem lk_join_lines_nl : lookupFn selfHostFns "join_lines_nl" = some fn_join_lines_nl := lkFn_join_lines_nl
private theorem lk_emit_program_bc : lookupFn selfHostFns "emit_program_bc" = some fn_emit_program_bc := lkFn_emit_program_bc

theorem encodeInstrsRev_append : ∀ (a b : List Instr) (acc : List String),
    encodeInstrsRev (a ++ b) acc = encodeInstrsRev b (encodeInstrsRev a acc)
  | [], _, _ => rfl
  | i :: rest, b, acc => encodeInstrsRev_append rest b (encodeInstrRev i acc)

private theorem extractTextVals_map : ∀ (xs : List String),
    extractTextVals (xs.map .vText) = Except.ok xs
  | [] => rfl
  | x :: xs => by
    change (match extractTextVals (xs.map .vText) with | Except.error e => Except.error e | Except.ok r => Except.ok (x :: r)) = Except.ok (x :: xs)
    rw [extractTextVals_map xs]

private theorem foldr_strApp_append : ∀ (a b : List String),
    (a ++ b).foldr strApp "" = strApp (a.foldr strApp "") (b.foldr strApp "")
  | [], b => (strApp_nil_left _).symm
  | x :: xs, b => by
    change strApp x ((xs ++ b).foldr strApp "") = strApp (strApp x (xs.foldr strApp "")) (b.foldr strApp "")
    rw [foldr_strApp_append xs b, strApp_assoc_sh]

private theorem list_reverse_reverse_sh {α : Type} : ∀ (xs : List α), xs.reverse.reverse = xs
  | [] => rfl
  | x :: xs => by
    rw [list_reverse_cons, list_reverse_append, list_reverse_reverse_sh xs]
    rfl

private theorem escapeTextCharsRev_acc : ∀ (cs acc : List Char),
    escapeTextCharsRev cs acc = acc.reverse ++ escapeTextCharsRev cs []
  | [], acc => (list_append_nil acc.reverse).symm
  | c :: cs, acc => by
    change (if (c.toNat == 10) = true then escapeTextCharsRev cs (Char.ofNat 110 :: Char.ofNat 92 :: acc)
      else if (c.toNat == 9) = true then escapeTextCharsRev cs (Char.ofNat 116 :: Char.ofNat 92 :: acc)
      else if (c.toNat == 13) = true then escapeTextCharsRev cs (Char.ofNat 114 :: Char.ofNat 92 :: acc)
      else if (c.toNat == 34) = true then escapeTextCharsRev cs (Char.ofNat 34 :: Char.ofNat 92 :: acc)
      else if (c.toNat == 92) = true then escapeTextCharsRev cs (Char.ofNat 92 :: Char.ofNat 92 :: acc)
      else escapeTextCharsRev cs (c :: acc)) = _
    change _ = acc.reverse ++ (if (c.toNat == 10) = true then escapeTextCharsRev cs [Char.ofNat 110, Char.ofNat 92]
      else if (c.toNat == 9) = true then escapeTextCharsRev cs [Char.ofNat 116, Char.ofNat 92]
      else if (c.toNat == 13) = true then escapeTextCharsRev cs [Char.ofNat 114, Char.ofNat 92]
      else if (c.toNat == 34) = true then escapeTextCharsRev cs [Char.ofNat 34, Char.ofNat 92]
      else if (c.toNat == 92) = true then escapeTextCharsRev cs [Char.ofNat 92, Char.ofNat 92]
      else escapeTextCharsRev cs [c])
    apply bool_cases_sh (c.toNat == 10)
    · intro h; rw [h, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc cs (Char.ofNat 110 :: Char.ofNat 92 :: acc),
        escapeTextCharsRev_acc cs [Char.ofNat 110, Char.ofNat 92], list_reverse_cons, list_reverse_cons,
        list_append_assoc, list_append_assoc]; rfl
    · intro h; rw [h, ite_false_sh, ite_false_sh]
      apply bool_cases_sh (c.toNat == 9)
      · intro h2; rw [h2, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc cs (Char.ofNat 116 :: Char.ofNat 92 :: acc),
          escapeTextCharsRev_acc cs [Char.ofNat 116, Char.ofNat 92], list_reverse_cons, list_reverse_cons,
          list_append_assoc, list_append_assoc]; rfl
      · intro h2; rw [h2, ite_false_sh, ite_false_sh]
        apply bool_cases_sh (c.toNat == 13)
        · intro h3; rw [h3, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc cs (Char.ofNat 114 :: Char.ofNat 92 :: acc),
            escapeTextCharsRev_acc cs [Char.ofNat 114, Char.ofNat 92], list_reverse_cons, list_reverse_cons,
            list_append_assoc, list_append_assoc]; rfl
        · intro h3; rw [h3, ite_false_sh, ite_false_sh]
          apply bool_cases_sh (c.toNat == 34)
          · intro h4; rw [h4, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc cs (Char.ofNat 34 :: Char.ofNat 92 :: acc),
              escapeTextCharsRev_acc cs [Char.ofNat 34, Char.ofNat 92], list_reverse_cons, list_reverse_cons,
              list_append_assoc, list_append_assoc]; rfl
          · intro h4; rw [h4, ite_false_sh, ite_false_sh]
            apply bool_cases_sh (c.toNat == 92)
            · intro h5; rw [h5, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc cs (Char.ofNat 92 :: Char.ofNat 92 :: acc),
                escapeTextCharsRev_acc cs [Char.ofNat 92, Char.ofNat 92], list_reverse_cons, list_reverse_cons,
                list_append_assoc, list_append_assoc]; rfl
            · intro h5; rw [h5, ite_false_sh, ite_false_sh, escapeTextCharsRev_acc cs (c :: acc),
                escapeTextCharsRev_acc cs [c], list_reverse_cons, list_append_assoc]; rfl

/-! ### 3. Full Multi-Byte UTF-8 `escape_text` Equivalence -/

private def isEscChar (c : Char) : Bool :=
  (c.toNat == 10) || (c.toNat == 9) || (c.toNat == 13) || (c.toNat == 34) || (c.toNat == 92)

private def escStrOf (c : Char) : String :=
  if c.toNat == 10 then "\\n"
  else if c.toNat == 9 then "\\t"
  else if c.toNat == 13 then "\\r"
  else if c.toNat == 34 then "\\\""
  else "\\\\"

private def escRunState (doneBytes : List UInt8) (segChars : List Char) (parts : List String) :
    List Char → (List UInt8 × List Char × List String)
  | [] => (doneBytes, segChars, parts)
  | c :: cs =>
    if isEscChar c then
      let parts1 := match segChars with
        | [] => escStrOf c :: parts
        | _ :: _ => escStrOf c :: String.ofList segChars :: parts
      escRunState (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]) [] parts1 cs
    else
      escRunState doneBytes (segChars ++ [c]) parts cs

private theorem escChar_ascii {c : Char} (h : isEscChar c = true) : c.toNat ≤ 127 := by
  unfold isEscChar at h
  apply bool_cases_sh (c.toNat == 10)
  · intro h1; rw [of_decide_eq_true h1]; decide
  · intro h1; rw [h1] at h
    apply bool_cases_sh (c.toNat == 9)
    · intro h2; rw [of_decide_eq_true h2]; decide
    · intro h2; rw [h2] at h
      apply bool_cases_sh (c.toNat == 13)
      · intro h3; rw [of_decide_eq_true h3]; decide
      · intro h3; rw [h3] at h
        apply bool_cases_sh (c.toNat == 34)
        · intro h4; rw [of_decide_eq_true h4]; decide
        · intro h4; rw [h4] at h
          have h5 : (c.toNat == 92) = true := h
          rw [of_decide_eq_true h5]; decide

private theorem escRunState_spec : ∀ (remChars : List Char) (doneBytes : List UInt8)
    (segChars : List Char) (parts : List String),
    let st := escRunState doneBytes segChars parts remChars
    st.1 ++ utf8Bytes st.2.1 = doneBytes ++ utf8Bytes segChars ++ utf8Bytes remChars ∧
    strApp (st.2.2.reverse.foldr strApp "") (String.ofList st.2.1) =
      strApp (parts.reverse.foldr strApp "")
        (strApp (String.ofList segChars) (String.ofList (escapeTextCharsRev remChars [])))
  | [], doneBytes, segChars, parts => by
    refine ⟨(list_append_nil _).symm, ?_⟩
    change strApp (parts.reverse.foldr strApp "") (String.ofList segChars) =
      strApp (parts.reverse.foldr strApp "") (strApp (String.ofList segChars) "")
    rw [strApp_nil_right]
  | c :: cs, doneBytes, segChars, parts => by
    dsimp only [escRunState]
    apply bool_cases_sh (isEscChar c)
    · intro hesc
      rw [hesc, ite_true_sh]
      have ⟨henc, _⟩ := utf8EncodeChar_ascii c (escChar_ascii hesc)
      let parts1 := match segChars with
        | [] => escStrOf c :: parts
        | _ :: _ => escStrOf c :: String.ofList segChars :: parts
      have ⟨hbytes, hstr⟩ := escRunState_spec cs (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]) [] parts1
      constructor
      · rw [hbytes, utf8Bytes_nil, list_append_nil, utf8Bytes_cons, henc, list_append_assoc]
      · rw [hstr]
        have hescEq : String.ofList (escapeTextCharsRev (c :: cs) []) =
            strApp (escStrOf c) (String.ofList (escapeTextCharsRev cs [])) := by
          unfold isEscChar at hesc
          unfold escStrOf
          change String.ofList (if (c.toNat == 10) = true then escapeTextCharsRev cs [Char.ofNat 110, Char.ofNat 92]
            else if (c.toNat == 9) = true then escapeTextCharsRev cs [Char.ofNat 116, Char.ofNat 92]
            else if (c.toNat == 13) = true then escapeTextCharsRev cs [Char.ofNat 114, Char.ofNat 92]
            else if (c.toNat == 34) = true then escapeTextCharsRev cs [Char.ofNat 34, Char.ofNat 92]
            else if (c.toNat == 92) = true then escapeTextCharsRev cs [Char.ofNat 92, Char.ofNat 92]
            else escapeTextCharsRev cs [c]) = _
          apply bool_cases_sh (c.toNat == 10)
          · intro h; rw [h, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc]; exact (strApp_ofList [Char.ofNat 92, Char.ofNat 110] _).symm
          · intro h1; rw [h1, ite_false_sh, ite_false_sh]; rw [h1] at hesc
            apply bool_cases_sh (c.toNat == 9)
            · intro h; rw [h, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc]; exact (strApp_ofList [Char.ofNat 92, Char.ofNat 116] _).symm
            · intro h2; rw [h2, ite_false_sh, ite_false_sh]; rw [h2] at hesc
              apply bool_cases_sh (c.toNat == 13)
              · intro h; rw [h, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc]; exact (strApp_ofList [Char.ofNat 92, Char.ofNat 114] _).symm
              · intro h3; rw [h3, ite_false_sh, ite_false_sh]; rw [h3] at hesc
                apply bool_cases_sh (c.toNat == 34)
                · intro h; rw [h, ite_true_sh, ite_true_sh, escapeTextCharsRev_acc]; exact (strApp_ofList [Char.ofNat 92, Char.ofNat 34] _).symm
                · intro h4; rw [h4, ite_false_sh, ite_false_sh]; rw [h4] at hesc
                  have h5 : (c.toNat == 92) = true := hesc
                  rw [h5, ite_true_sh, escapeTextCharsRev_acc]; exact (strApp_ofList [Char.ofNat 92, Char.ofNat 92] _).symm
        rw [hescEq, strApp_nil_left]
        cases segChars with
        | nil =>
          dsimp only [parts1]
          rw [list_reverse_cons, foldr_strApp_append]
          change strApp (strApp (parts.reverse.foldr strApp "") (strApp (escStrOf c) "")) _ =
            strApp (parts.reverse.foldr strApp "") (strApp "" (strApp (escStrOf c) _))
          rw [strApp_nil_right, strApp_nil_left, strApp_assoc_sh]
        | cons sc scs =>
          dsimp only [parts1]
          rw [list_reverse_cons, list_reverse_cons, foldr_strApp_append, foldr_strApp_append]
          change strApp (strApp (strApp (parts.reverse.foldr strApp "") (strApp (String.ofList (sc :: scs)) "")) (strApp (escStrOf c) "")) _ = _
          rw [strApp_nil_right, strApp_nil_right, strApp_assoc_sh, strApp_assoc_sh]
    · intro hnesc
      rw [hnesc, ite_false_sh]
      have ⟨hbytes, hstr⟩ := escRunState_spec cs doneBytes (segChars ++ [c]) parts
      constructor
      · rw [hbytes, utf8Bytes_append, utf8Bytes_cons, utf8Bytes_cons, utf8Bytes_nil, list_append_nil,
            ← list_append_assoc doneBytes, list_append_assoc (doneBytes ++ utf8Bytes segChars)]
      · rw [hstr]
        unfold isEscChar at hnesc
        have h10 : (c.toNat == 10) = false := by cases h : (c.toNat == 10) with | false => rfl | true => rw [h] at hnesc; cases hnesc
        have h9 : (c.toNat == 9) = false := by cases h : (c.toNat == 9) with | false => rfl | true => rw [h10, h] at hnesc; cases hnesc
        have h13 : (c.toNat == 13) = false := by cases h : (c.toNat == 13) with | false => rfl | true => rw [h10, h9, h] at hnesc; cases hnesc
        have h34 : (c.toNat == 34) = false := by cases h : (c.toNat == 34) with | false => rfl | true => rw [h10, h9, h13, h] at hnesc; cases hnesc
        have h92 : (c.toNat == 92) = false := by cases h : (c.toNat == 92) with | false => rfl | true => rw [h10, h9, h13, h34, h] at hnesc; cases hnesc
        have hplain : escapeTextCharsRev (c :: cs) [] = c :: escapeTextCharsRev cs [] := by
          change (if (c.toNat == 10) = true then _ else if (c.toNat == 9) = true then _ else if (c.toNat == 13) = true then _ else if (c.toNat == 34) = true then _ else if (c.toNat == 92) = true then _ else escapeTextCharsRev cs [c]) = _
          rw [h10, ite_false_sh, h9, ite_false_sh, h13, ite_false_sh, h34, ite_false_sh, h92, ite_false_sh, escapeTextCharsRev_acc]
          rfl
        rw [hplain, ← strApp_ofList segChars [c], strApp_assoc_sh, strApp_ofList [c] (escapeTextCharsRev cs [])]
        rfl

private def escLoopCond : Expr :=
  .eBin .bTextHas (.eVar "s") (.eVar "pos")

private def escLoopBody : List Stmt :=
  [.sLet "b" (.eBin .bCharCode (.eVar "s") (.eVar "pos")),
   .sIf (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bOr (.eBin .bEq (.eVar "b") (.eCount ⟨10, by decide⟩))
          (.eBin .bEq (.eVar "b") (.eCount ⟨9, by decide⟩)))
          (.eBin .bEq (.eVar "b") (.eCount ⟨13, by decide⟩)))
          (.eBin .bEq (.eVar "b") (.eCount ⟨34, by decide⟩)))
          (.eBin .bEq (.eVar "b") (.eCount ⟨92, by decide⟩)))
     [.sIf (.eBin .bGt (.eVar "pos") (.eVar "seg_start"))
        [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eTextSlice (.eVar "s") (.eVar "seg_start") (.eBin .bSub (.eVar "pos") (.eVar "seg_start"))))] [],
      .sIf (.eBin .bEq (.eVar "b") (.eCount ⟨10, by decide⟩))
        [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\n"))]
        [.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨9, by decide⟩))
           [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\t"))]
           [.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨13, by decide⟩))
              [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\r"))]
              [.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨34, by decide⟩))
                 [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\\""))]
                 [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\\\"))]]]],
      .sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩)),
      .sSet "seg_start" (.eVar "pos")]
     [.sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩))]]

private def escTailStmts : List Stmt :=
  [.sIf (.eBin .bGt (.eVar "pos") (.eVar "seg_start"))
     [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eTextSlice (.eVar "s") (.eVar "seg_start") (.eBin .bSub (.eVar "pos") (.eVar "seg_start"))))] [],
   .sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\"")),
   .sReturn (.eUn .uTextJoin (.eUn .uListReverse (.eVar "parts")))]

private def escEnv (s : String) (segStart pos : Nat) (parts : List String) : Env :=
  [("seg_start", .vCount ⟨segStart + 1, Nat.succ_pos _⟩),
   ("pos", .vCount ⟨pos + 1, Nat.succ_pos _⟩),
   ("parts", .vList (parts.map .vText)),
   ("s", .vText s)]

private theorem nat_sub_add_cancel_sh {a b : Nat} : a + b - a = b := by
  induction a with
  | zero => rw [Nat.zero_add]; rfl
  | succ k ih => rw [Nat.succ_add, Nat.succ_sub_succ_eq_sub]; exact ih

private theorem countSubGuarded_add (a b : Nat) (hb : 0 < b) :
    countSubGuarded ⟨a + b + 1, Nat.succ_pos _⟩ ⟨a + 1, Nat.succ_pos _⟩ = Except.ok ⟨b, hb⟩ := by
  unfold countSubGuarded
  have hgt : a + 1 < a + b + 1 := Nat.succ_lt_succ (Nat.lt_add_of_pos_right hb)
  rw [dite_eq_left hgt]
  have hsub : a + b + 1 - (a + 1) = b := by
    rw [Nat.succ_sub_succ_eq_sub]
    exact nat_sub_add_cancel_sh
  exact congrArg Except.ok (Count.mk.inj_iff.mpr hsub)

private theorem utf8Bytes_cons_pos (c : Char) (cs : List Char) :
    0 < (utf8Bytes (c :: cs)).length := by
  rw [utf8Bytes_cons, list_len_append]
  have h1 : 0 < (String.utf8EncodeChar c).length := by
    unfold String.utf8EncodeChar; dsimp only
    split <;> (try split) <;> (try split) <;> exact Nat.zero_lt_succ _
  exact Nat.lt_of_lt_of_le h1 (Nat.le_add_right _ _)

private theorem esc_skip_plain_bytes (s : String) (io : IOState) (doneBytes : List UInt8)
    (segPre bs suf : List UInt8) (parts : List String)
    (hba : s.toByteArray.data.toList = doneBytes ++ segPre ++ bs ++ suf)
    (hplain : ∀ b, b ∈ bs → 0 < b.toNat ∧ (b.toNat == 10) = false ∧ (b.toNat == 9) = false ∧
              (b.toNat == 13) = false ∧ (b.toNat == 34) = false ∧ (b.toNat == 92) = false)
    {res : StmtRes}
    (hcont : EvWhile escLoopCond escLoopBody (escEnv s doneBytes.length (doneBytes.length + segPre.length + bs.length) parts) io res) :
    EvWhile escLoopCond escLoopBody (escEnv s doneBytes.length (doneBytes.length + segPre.length) parts) io res := by
  induction bs generalizing segPre with
  | nil =>
    change EvWhile escLoopCond escLoopBody (escEnv s doneBytes.length (doneBytes.length + segPre.length + 0) parts) io res at hcont
    rw [Nat.add_zero] at hcont
    exact hcont
  | cons b rest ih =>
    have hb := hplain b (List.Mem.head rest)
    have hba1 : s.toByteArray.data.toList = (doneBytes ++ segPre) ++ b :: (rest ++ suf) := by
      rw [hba, list_append_assoc (doneBytes ++ segPre) (b :: rest) suf]; rfl
    have hlenDS : (doneBytes ++ segPre).length = doneBytes.length + segPre.length := list_len_append doneBytes segPre
    have hhas : textHasOneBased s ⟨doneBytes.length + segPre.length + 1, Nat.succ_pos _⟩ = true := by
      rw [← hlenDS]; exact textHasOneBased_true s (doneBytes ++ segPre) (rest ++ suf) b hba1
    have hcc : textCharCodeOneBased s ⟨doneBytes.length + segPre.length + 1, Nat.succ_pos _⟩ = Except.ok ⟨b.toNat, hb.1⟩ := by
      rw [← hlenDS]; exact textCharCodeOneBased_at s (doneBytes ++ segPre) (rest ++ suf) b hb.1 hba1
    have hbody : EvStmts (escEnv s doneBytes.length (doneBytes.length + segPre.length) parts) io escLoopBody
        (.next (("b", .vCount ⟨b.toNat, hb.1⟩) :: escEnv s doneBytes.length (doneBytes.length + segPre.length + 1) parts) io) := by
      have hcond_f : ((((decide (b.toNat = 10) || decide (b.toNat = 9)) || decide (b.toNat = 13)) || decide (b.toNat = 34)) || decide (b.toNat = 92)) = false := by
        change (((((b.toNat == 10) || (b.toNat == 9)) || (b.toNat == 13)) || (b.toNat == 34)) || (b.toNat == 92)) = false
        rw [hb.2.1, hb.2.2.1, hb.2.2.2.1, hb.2.2.2.2.1, hb.2.2.2.2.2]; rfl
      refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
        (by change (match textCharCodeOneBased s _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
      exact evStmts_cons_next (evStmt_if_false_next
        (evExpr_pure (by change Except.ok (SFTVal.vBool ((((decide (b.toNat = 10) || decide (b.toNat = 9)) || decide (b.toNat = 13)) || decide (b.toNat = 34)) || decide (b.toNat = 92)), io) = Except.ok (SFTVal.vBool false, io); rw [hcond_f]))
        (evStmts_pure rfl)) (evStmts_nil _ _)
    refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased s _), io) = Except.ok (SFTVal.vBool true, io); rw [hhas])) hbody ?_
    · change EvWhile escLoopCond escLoopBody (escEnv s doneBytes.length (doneBytes.length + segPre.length + 1) parts) io res
      have hba2 : s.toByteArray.data.toList = doneBytes ++ (segPre ++ [b]) ++ rest ++ suf := by
        rw [hba, ← list_append_assoc doneBytes segPre [b], list_append_assoc (doneBytes ++ segPre) [b] rest]; rfl
      have hlen2 : (segPre ++ [b]).length = segPre.length + 1 := by rw [list_len_append]; rfl
      have hstep : doneBytes.length + (segPre ++ [b]).length = doneBytes.length + segPre.length + 1 := by
        rw [hlen2, Nat.add_assoc]
      have hstep2 : doneBytes.length + (segPre ++ [b]).length + rest.length =
          doneBytes.length + segPre.length + (b :: rest).length := by
        rw [hlen2]
        change doneBytes.length + (segPre.length + 1) + rest.length =
          doneBytes.length + segPre.length + (rest.length + 1)
        rw [← Nat.add_assoc doneBytes.length segPre.length 1,
            Nat.add_assoc (doneBytes.length + segPre.length) 1 rest.length, Nat.add_comm 1 rest.length]
      rw [← hstep]
      refine ih (segPre ++ [b]) hba2 (fun x hx => hplain x (List.Mem.tail b hx)) ?_
      rw [hstep2]
      exact hcont

private theorem evStmt_if_true_same {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool true) io1) (ht : EvStmts env io1 tb (.next env2 io2))
    (hlen : env.length = env2.length) : EvStmt env io (.sIf c tb eb) (.next env2 io2) := by
  have h := evStmt_if_true_next (eb := eb) hc ht; rw [hlen, envTrim_same] at h; exact h

private theorem evStmt_if_false_same {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool false) io1) (he : EvStmts env io1 eb (.next env2 io2))
    (hlen : env.length = env2.length) : EvStmt env io (.sIf c tb eb) (.next env2 io2) := by
  have h := evStmt_if_false_next (tb := tb) hc he; rw [hlen, envTrim_same] at h; exact h

private theorem ev_escape_while (s : String) (io : IOState) :
    ∀ (remChars : List Char) (doneBytes : List UInt8) (segChars : List Char) (parts : List String),
      s.toByteArray.data.toList = doneBytes ++ utf8Bytes segChars ++ utf8Bytes remChars →
      AllNonNulChars remChars →
      let st := escRunState doneBytes segChars parts remChars
      EvWhile escLoopCond escLoopBody
        (escEnv s doneBytes.length (doneBytes.length + (utf8Bytes segChars).length) parts) io
        (.next (escEnv s st.1.length (st.1.length + (utf8Bytes st.2.1).length) st.2.2) io) := by
  intro remChars
  induction remChars with
  | nil =>
    intro doneBytes segChars parts hba _
    have hsz : s.toByteArray.size = doneBytes.length + (utf8Bytes segChars).length := by
      change s.toByteArray.data.toList.length = _
      rw [hba, utf8Bytes_nil, list_append_nil, list_len_append]
    have hhasF : textHasOneBased s ⟨doneBytes.length + (utf8Bytes segChars).length + 1, Nat.succ_pos _⟩ = false := by
      rw [← hsz]; exact textHasOneBased_false s
    exact evWhile_false (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased s _), io) = _; rw [hhasF]))
  | cons c cs ih =>
    intro doneBytes segChars parts hba hnn
    dsimp only [escRunState]
    apply bool_cases_sh (isEscChar c)
    · intro hesc
      rw [hesc, ite_true_sh]
      have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii c (escChar_ascii hesc)
      have hba1 : s.toByteArray.data.toList = (doneBytes ++ utf8Bytes segChars) ++ UInt8.ofNat c.toNat :: utf8Bytes cs := by
        rw [hba, utf8Bytes_cons, henc]; rfl
      have hlenDS : (doneBytes ++ utf8Bytes segChars).length = doneBytes.length + (utf8Bytes segChars).length :=
        list_len_append doneBytes (utf8Bytes segChars)
      have hhas : textHasOneBased s ⟨doneBytes.length + (utf8Bytes segChars).length + 1, Nat.succ_pos _⟩ = true := by
        rw [← hlenDS]; exact textHasOneBased_true s (doneBytes ++ utf8Bytes segChars) (utf8Bytes cs) (UInt8.ofNat c.toNat) hba1
      have hposC : 0 < (UInt8.ofNat c.toNat).toNat := by
        rw [hbnat]; exact Nat.pos_of_ne_zero hnn.1
      have hcc : textCharCodeOneBased s ⟨doneBytes.length + (utf8Bytes segChars).length + 1, Nat.succ_pos _⟩ =
          Except.ok ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩ := by
        rw [← hlenDS]; exact textCharCodeOneBased_at s (doneBytes ++ utf8Bytes segChars) (utf8Bytes cs) (UInt8.ofNat c.toNat) hposC hba1
      let parts1 := match segChars with
        | [] => escStrOf c :: parts
        | _ :: _ => escStrOf c :: String.ofList segChars :: parts
      let doneBytes1 := doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]
      have hlen1 : doneBytes1.length = doneBytes.length + (utf8Bytes segChars).length + 1 := by
        change (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]).length = _
        rw [list_len_append, list_len_append]; rfl
      have hbaNext : s.toByteArray.data.toList = doneBytes1 ++ utf8Bytes [] ++ utf8Bytes cs := by
        rw [utf8Bytes_nil, list_append_nil, list_append_assoc]; exact hba1
      have hcont := ih doneBytes1 [] parts1 hbaNext hnn.2
      change EvWhile escLoopCond escLoopBody (escEnv s doneBytes1.length (doneBytes1.length + 0) parts1) io _ at hcont
      rw [Nat.add_zero, hlen1] at hcont
      have hcondT : ((((decide ((UInt8.ofNat c.toNat).toNat = 10) || decide ((UInt8.ofNat c.toNat).toNat = 9)) ||
          decide ((UInt8.ofNat c.toNat).toNat = 13)) || decide ((UInt8.ofNat c.toNat).toNat = 34)) ||
          decide ((UInt8.ofNat c.toNat).toNat = 92)) = true := by
        rw [hbnat]
        change ((((c.toNat == 10 || c.toNat == 9) || c.toNat == 13) || c.toNat == 34) || c.toNat == 92) = true
        unfold isEscChar at hesc
        cases h1 : (c.toNat == 10) <;> cases h2 : (c.toNat == 9) <;> cases h3 : (c.toNat == 13) <;>
          cases h4 : (c.toNat == 34) <;> cases h5 : (c.toNat == 92) <;>
          (try rw [h1, h2, h3, h4, h5] at hesc) <;> (try cases hesc) <;> rfl
      have hbody : EvStmts (escEnv s doneBytes.length (doneBytes.length + (utf8Bytes segChars).length) parts) io escLoopBody
          (.next (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
            escEnv s (doneBytes.length + (utf8Bytes segChars).length + 1) (doneBytes.length + (utf8Bytes segChars).length + 1) parts1) io) := by
        have hescSet : ∀ (ps0 : List String),
            EvStmt (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
              escEnv s doneBytes.length (doneBytes.length + (utf8Bytes segChars).length) ps0) io
              (.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨10, by decide⟩))
                [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\n"))]
                [.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨9, by decide⟩))
                   [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\t"))]
                   [.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨13, by decide⟩))
                      [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\r"))]
                      [.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨34, by decide⟩))
                         [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\\""))]
                         [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\\\\"))]]]])
              (.next (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                escEnv s doneBytes.length (doneBytes.length + (utf8Bytes segChars).length) (escStrOf c :: ps0)) io) := by
          intro ps0; unfold escStrOf
          have hceq : ∀ (k : Nat) (hk : 0 < k) (b0 : Bool), (c.toNat == k) = b0 →
              EvExpr (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                escEnv s doneBytes.length (doneBytes.length + (utf8Bytes segChars).length) ps0) io
                (.eBin .bEq (.eVar "b") (.eCount ⟨k, hk⟩)) (.vBool b0) io := by
            intro k hk b0 hb0
            refine evExpr_pure ?_
            change Except.ok (SFTVal.vBool (decide ((UInt8.ofNat c.toNat).toNat = k)), io) = Except.ok (SFTVal.vBool b0, io)
            rw [hbnat]; exact congrArg (fun x => Except.ok (SFTVal.vBool x, io)) hb0
          apply bool_cases_sh (c.toNat == 10)
          · intro h1; rw [h1, ite_true_sh]
            exact evStmt_if_true_same (hceq 10 (by decide) true h1) (evStmts_pure rfl) rfl
          · intro h1; rw [h1, ite_false_sh]
            refine evStmt_if_false_same (hceq 10 (by decide) false h1) ?_ rfl
            apply bool_cases_sh (c.toNat == 9)
            · intro h2; rw [h2, ite_true_sh]
              exact evStmts_cons_next (evStmt_if_true_same (hceq 9 (by decide) true h2) (evStmts_pure rfl) rfl) (evStmts_nil _ _)
            · intro h2; rw [h2, ite_false_sh]
              refine evStmts_cons_next (evStmt_if_false_same (env2 := (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) :: escEnv s doneBytes.length (doneBytes.length + (utf8Bytes segChars).length) ((if (c.toNat == 13) = true then "\\r" else if (c.toNat == 34) = true then "\\\"" else "\\\\") :: ps0))) (hceq 9 (by decide) false h2) ?_ rfl) (evStmts_nil _ _)
              apply bool_cases_sh (c.toNat == 13)
              · intro h3; rw [h3, ite_true_sh]
                exact evStmts_cons_next (evStmt_if_true_same (hceq 13 (by decide) true h3) (evStmts_pure rfl) rfl) (evStmts_nil _ _)
              · intro h3; rw [h3, ite_false_sh]
                refine evStmts_cons_next (evStmt_if_false_same (env2 := (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) :: escEnv s doneBytes.length (doneBytes.length + (utf8Bytes segChars).length) ((if (c.toNat == 34) = true then "\\\"" else "\\\\") :: ps0))) (hceq 13 (by decide) false h3) ?_ rfl) (evStmts_nil _ _)
                apply bool_cases_sh (c.toNat == 34)
                · intro h4; rw [h4, ite_true_sh]
                  exact evStmts_cons_next (evStmt_if_true_same (hceq 34 (by decide) true h4) (evStmts_pure rfl) rfl) (evStmts_nil _ _)
                · intro h4; rw [h4, ite_false_sh]
                  exact evStmts_cons_next (evStmt_if_false_same (hceq 34 (by decide) false h4) (evStmts_pure rfl) rfl) (evStmts_nil _ _)
        refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
          (by change (match textCharCodeOneBased s _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
        refine evStmts_cons_next (evStmt_if_true_same
          (env2 := (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) :: escEnv s (doneBytes.length + (utf8Bytes segChars).length + 1) (doneBytes.length + (utf8Bytes segChars).length + 1) parts1))
          (evExpr_pure (by change Except.ok (SFTVal.vBool ((((decide ((UInt8.ofNat c.toNat).toNat = 10) || decide ((UInt8.ofNat c.toNat).toNat = 9)) || decide ((UInt8.ofNat c.toNat).toNat = 13)) || decide ((UInt8.ofNat c.toNat).toNat = 34)) || decide ((UInt8.ofNat c.toNat).toNat = 92)), io) = Except.ok (SFTVal.vBool true, io); rw [hcondT])) ?_ rfl) (evStmts_nil _ _)
        cases segChars with
        | nil =>
          dsimp only [parts1]
          have hgtF : decide (doneBytes.length + 1 < doneBytes.length + 1) = false := decide_eq_false (Nat.lt_irrefl _)
          refine evStmts_cons_next (evStmt_if_false_same (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (doneBytes.length + 1 < doneBytes.length + 1)), io) = Except.ok (SFTVal.vBool false, io); rw [hgtF])) (evStmts_nil _ _) rfl) ?_
          refine evStmts_cons_next (hescSet parts) ?_
          exact evStmts_pure rfl
        | cons sc scs =>
          dsimp only [parts1]
          have hposSeg := utf8Bytes_cons_pos sc scs
          have hgtT : decide (doneBytes.length + 1 < doneBytes.length + (utf8Bytes (sc :: scs)).length + 1) = true :=
            decide_eq_true (Nat.succ_lt_succ (Nat.lt_add_of_pos_right hposSeg))
          have hsub := countSubGuarded_add doneBytes.length (utf8Bytes (sc :: scs)).length hposSeg
          have hbaSlice : s.toByteArray.data.toList = doneBytes ++ utf8Bytes (sc :: scs) ++ (UInt8.ofNat c.toNat :: utf8Bytes cs) :=
            hba1
          have hslice := textSliceOneBased_utf8 s doneBytes (utf8Bytes (sc :: scs)) (UInt8.ofNat c.toNat :: utf8Bytes cs) (sc :: scs) hposSeg hbaSlice rfl
          refine evStmts_cons_next (evStmt_if_true_same
            (env2 := (("b", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) :: escEnv s doneBytes.length (doneBytes.length + (utf8Bytes (sc :: scs)).length) (String.ofList (sc :: scs) :: parts)))
            (io2 := io)
            (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (doneBytes.length + 1 < doneBytes.length + (utf8Bytes (sc :: scs)).length + 1)), io) = Except.ok (SFTVal.vBool true, io); rw [hgtT])) ?_ rfl) ?_
          · refine evStmts_cons_next (evStmt_set (evExpr_bin (evExpr_pure rfl) (evExpr_pure ?_) rfl) rfl) (evStmts_nil _ _)
            change (match (match (match countSubGuarded _ _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) with | Except.error e => Except.error e | Except.ok res => Except.ok (res, io)) with
              | Except.error e => Except.error e
              | Except.ok (lv, io3) =>
                match evalTextSlice (SFTVal.vText s) (SFTVal.vCount _) lv with
                | Except.error e => Except.error e
                | Except.ok res => Except.ok (res, io3)) = Except.ok (SFTVal.vText (String.ofList (sc :: scs)), io)
            rw [hsub]; dsimp only [evalTextSlice]; rw [hslice]
          · refine evStmts_cons_next (hescSet (String.ofList (sc :: scs) :: parts)) ?_
            exact evStmts_pure rfl
      refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased s _), io) = _; rw [hhas])) hbody ?_
      · exact hcont
    · intro hnesc
      rw [hnesc, ite_false_sh]
      have hplain : ∀ b, b ∈ String.utf8EncodeChar c → 0 < b.toNat ∧
          (b.toNat == 10) = false ∧ (b.toNat == 9) = false ∧ (b.toNat == 13) = false ∧
          (b.toNat == 34) = false ∧ (b.toNat == 92) = false := by
        cases hlt : decide (c.toNat ≤ 127) with
        | true =>
          have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii c (of_decide_eq_true hlt)
          rw [henc]
          intro b hm
          cases hm with
          | tail _ h2 => cases h2
          | head =>
            rw [hbnat]
            unfold isEscChar at hnesc
            have hne10 : (c.toNat == 10) = false := by cases h : (c.toNat == 10) with | false => rfl | true => rw [h] at hnesc; cases hnesc
            have hne9 : (c.toNat == 9) = false := by cases h : (c.toNat == 9) with | false => rfl | true => rw [hne10, h] at hnesc; cases hnesc
            have hne13 : (c.toNat == 13) = false := by cases h : (c.toNat == 13) with | false => rfl | true => rw [hne10, hne9, h] at hnesc; cases hnesc
            have hne34 : (c.toNat == 34) = false := by cases h : (c.toNat == 34) with | false => rfl | true => rw [hne10, hne9, hne13, h] at hnesc; cases hnesc
            have hne92 : (c.toNat == 92) = false := by cases h : (c.toNat == 92) with | false => rfl | true => rw [hne10, hne9, hne13, hne34, h] at hnesc; cases hnesc
            exact ⟨Nat.pos_of_ne_zero hnn.1, hne10, hne9, hne13, hne34, hne92⟩
        | false =>
          intro b hm
          have hge := utf8EncodeChar_nonAscii_ge128 c (of_decide_eq_false hlt) b hm
          have hne (k : Nat) (hk : k < 128) : (b.toNat == k) = false :=
            decide_eq_false (fun heq => by rw [heq] at hge; exact Nat.not_lt_of_ge hge hk)
          exact ⟨Nat.lt_of_lt_of_le (by decide : 0 < 128) hge, hne 10 (by decide), hne 9 (by decide),
            hne 13 (by decide), hne 34 (by decide), hne 92 (by decide)⟩
      have hba1 : s.toByteArray.data.toList = doneBytes ++ utf8Bytes segChars ++ String.utf8EncodeChar c ++ utf8Bytes cs := by
        rw [hba, utf8Bytes_cons, ← list_append_assoc]
      have hbaNext : s.toByteArray.data.toList = doneBytes ++ utf8Bytes (segChars ++ [c]) ++ utf8Bytes cs := by
        rw [utf8Bytes_append]
        have h1 : utf8Bytes [c] = String.utf8EncodeChar c := list_append_nil _
        rw [h1, ← list_append_assoc]; exact hba1
      have hcont := ih doneBytes (segChars ++ [c]) parts hbaNext hnn.2
      have hlenNext : (utf8Bytes (segChars ++ [c])).length = (utf8Bytes segChars).length + (String.utf8EncodeChar c).length := by
        rw [utf8Bytes_append, list_len_append]
        have h1 : utf8Bytes [c] = String.utf8EncodeChar c := list_append_nil _
        rw [h1]
      rw [hlenNext, ← Nat.add_assoc] at hcont
      exact esc_skip_plain_bytes s io doneBytes (utf8Bytes segChars) (String.utf8EncodeChar c) (utf8Bytes cs) parts hba1 hplain hcont

theorem ev_escape_text (s : String) (hnn : AllNonNulChars (SFT.Host.Text.chars s)) :
    EvPureCall "escape_text" [.vText s] (.vText (encodeEscapedText s)) := by
  intro io
  refine evCall_of_body lk_escape_text rfl ?_
  have hba0 : s.toByteArray.data.toList = [] ++ utf8Bytes [] ++ utf8Bytes (SFT.Host.Text.chars s) :=
    strBytes_eq_utf8Bytes s
  have hw := ev_escape_while s io (SFT.Host.Text.chars s) [] [] ["\""] hba0 hnn
  have ⟨hbytes, hstr⟩ := escRunState_spec (SFT.Host.Text.chars s) [] [] ["\""]
  let st := escRunState [] [] ["\""] (SFT.Host.Text.chars s)
  -- Prefix statements set up escEnv s 0 0 ["\""]
  have hpre : EvStmts [("s", .vText s)] io
      (takeStmts 4 fn_escape_text.body)
      (.next (escEnv s 0 0 ["\""]) io) :=
    evStmts_pure rfl
  have hbodyEq : fn_escape_text.body =
      (takeStmts 4 fn_escape_text.body) ++
      (.sWhile escLoopCond escLoopBody :: escTailStmts) := rfl
  rw [hbodyEq]
  refine evStmts_append_next hpre ?_
  refine evStmts_cons_next (evStmt_while hw) ?_
  have hbaFinal : s.toByteArray.data.toList = st.1 ++ utf8Bytes st.2.1 ++ [] := by
    rw [list_append_nil, hbytes]; exact hba0
  have hstrFinal : strApp (st.2.2.reverse.foldr strApp "") (String.ofList st.2.1) =
      strApp "\"" (String.ofList (escapeTextCharsRev (SFT.Host.Text.chars s) [])) := by
    rw [hstr]
    change strApp (strApp "\"" "") (strApp "" _) = _
    rw [strApp_nil_right, strApp_nil_left]
  cases hseg : st.2.1 with
  | nil =>
    rw [hseg] at hstrFinal
    have hgtF : decide (st.1.length + 1 < st.1.length + 1) = false := decide_eq_false (Nat.lt_irrefl _)
    refine evStmts_cons_next (evStmt_if_false_same (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (st.1.length + 1 < st.1.length + 1)), io) = Except.ok (SFTVal.vBool false, io); rw [hgtF])) (evStmts_nil _ _) rfl) ?_
    refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
    refine evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) ?_))
    change (match extractTextVals ((("\"" :: st.2.2).map SFTVal.vText).reverse) with
      | Except.error e => Except.error e | Except.ok ss => Except.ok (SFTVal.vText (textJoinList ss))) = _
    rw [← list_map_reverse SFTVal.vText ("\"" :: st.2.2), extractTextVals_map]
    dsimp only
    rw [textJoinList_eq_foldr, list_reverse_cons, foldr_strApp_append]
    change Except.ok (SFTVal.vText (strApp (st.2.2.reverse.foldr strApp "") (strApp "\"" ""))) =
      Except.ok (SFTVal.vText (encodeEscapedText s))
    rw [strApp_nil_right]
    change Except.ok (SFTVal.vText (strApp (st.2.2.reverse.foldr strApp "") "\"")) =
      Except.ok (SFTVal.vText (strApp "\"" (strApp (String.ofList (escapeTextCharsRev (SFT.Host.Text.chars s) [])) "\"")))
    rw [← strApp_assoc_sh, ← hstrFinal]
    change Except.ok (SFTVal.vText (strApp (st.2.2.reverse.foldr strApp "") "\"")) =
      Except.ok (SFTVal.vText (strApp (strApp (st.2.2.reverse.foldr strApp "") "") "\""))
    rw [strApp_nil_right]
  | cons sc scs =>
    rw [hseg] at hstrFinal hbaFinal
    have hposSeg := utf8Bytes_cons_pos sc scs
    have hgtT : decide (st.1.length + 1 < st.1.length + (utf8Bytes (sc :: scs)).length + 1) = true :=
      decide_eq_true (Nat.succ_lt_succ (Nat.lt_add_of_pos_right hposSeg))
    have hsub := countSubGuarded_add st.1.length (utf8Bytes (sc :: scs)).length hposSeg
    have hslice := textSliceOneBased_utf8 s st.1 (utf8Bytes (sc :: scs)) [] (sc :: scs) hposSeg hbaFinal rfl
    refine evStmts_cons_next (evStmt_if_true_same
      (env2 := escEnv s st.1.length (st.1.length + (utf8Bytes (sc :: scs)).length) (String.ofList (sc :: scs) :: st.2.2))
      (io2 := io)
      (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (st.1.length + 1 < st.1.length + (utf8Bytes (sc :: scs)).length + 1)), io) = Except.ok (SFTVal.vBool true, io); rw [hgtT])) ?_ rfl) ?_
    · refine evStmts_cons_next (evStmt_set (evExpr_bin (evExpr_pure rfl) (evExpr_pure ?_) rfl) rfl) (evStmts_nil _ _)
      change (match (match (match countSubGuarded _ _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) with | Except.error e => Except.error e | Except.ok res => Except.ok (res, io)) with
        | Except.error e => Except.error e
        | Except.ok (lv, io3) =>
          match evalTextSlice (SFTVal.vText s) (SFTVal.vCount _) lv with
          | Except.error e => Except.error e
          | Except.ok res => Except.ok (res, io3)) = Except.ok (SFTVal.vText (String.ofList (sc :: scs)), io)
      rw [hsub]; dsimp only [evalTextSlice]; rw [hslice]
    · refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
      refine evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) ?_))
      change (match extractTextVals ((("\"" :: String.ofList (sc :: scs) :: st.2.2).map SFTVal.vText).reverse) with
        | Except.error e => Except.error e | Except.ok ss => Except.ok (SFTVal.vText (textJoinList ss))) = _
      rw [← list_map_reverse SFTVal.vText ("\"" :: String.ofList (sc :: scs) :: st.2.2), extractTextVals_map]
      dsimp only
      rw [textJoinList_eq_foldr, list_reverse_cons, list_reverse_cons, foldr_strApp_append, foldr_strApp_append]
      change Except.ok (SFTVal.vText (strApp (strApp (st.2.2.reverse.foldr strApp "") (strApp (String.ofList (sc :: scs)) "")) (strApp "\"" ""))) =
        Except.ok (SFTVal.vText (encodeEscapedText s))
      rw [strApp_nil_right, strApp_nil_right, hstrFinal]
      unfold encodeEscapedText
      rw [strApp_assoc_sh]

/-! ### 4. `encode_arity_of_exprs` Equivalence -/

private def arityLoopCond : Expr :=
  .eUn .uNot (.eUn .uListEmpty (.eVar "cur"))

private def arityLoopBody : List Stmt :=
  stmtWhileBody (nthStmt 3 fn_encode_arity_of_exprs.body)

private theorem envTrim_of_len {e1 e2 : Env} (h : e1.length = e2.length) : envTrim e1.length e2 = e2 := by
  rw [h]; exact envTrim_same e2

private theorem count_mk_eq {a b : Nat} {ha : 0 < a} {hb : 0 < b} (h : a = b) :
    (⟨a, ha⟩ : Count) = ⟨b, hb⟩ := Count.mk.inj_iff.mpr h

private theorem ev_arity_loop (io : IOState) (args0 : List SFTVal) :
    ∀ (cur : List SFTVal) (cnt : Nat),
      EvWhile arityLoopCond arityLoopBody
        [("cur", .vList cur), ("cnt", .vCount ⟨cnt + 1, Nat.succ_pos _⟩), ("args", .vList args0)] io
        (.next [("cur", .vList []), ("cnt", .vCount ⟨cnt + cur.length + 1, Nat.succ_pos _⟩), ("args", .vList args0)] io) := by
  intro cur
  induction cur with
  | nil =>
    intro cnt
    have hcnt : (⟨cnt + ([] : List SFTVal).length + 1, Nat.succ_pos _⟩ : Count) = ⟨cnt + 1, Nat.succ_pos _⟩ :=
      count_mk_eq (by change cnt + 0 + 1 = cnt + 1; rw [Nat.add_zero])
    rw [hcnt]
    exact evWhile_false (evExpr_pure rfl)
  | cons x xs ih =>
    intro cnt
    have hbody : EvStmts [("cur", .vList (x :: xs)), ("cnt", .vCount ⟨cnt + 1, Nat.succ_pos _⟩), ("args", .vList args0)] io
        arityLoopBody (.next [("cur", .vList xs), ("cnt", .vCount ⟨cnt + 1 + 1, Nat.succ_pos _⟩), ("args", .vList args0)] io) :=
      evStmts_pure rfl
    refine evWhile_true_next (evExpr_pure rfl) hbody ?_
    have hstep : (⟨cnt + 1 + xs.length + 1, Nat.succ_pos _⟩ : Count) = ⟨cnt + (x :: xs).length + 1, Nat.succ_pos _⟩ :=
      count_mk_eq (by change cnt + 1 + xs.length + 1 = cnt + (xs.length + 1) + 1; rw [Nat.add_assoc cnt 1 xs.length, Nat.add_comm 1 xs.length])
    rw [← hstep]
    exact ih (cnt + 1)

theorem ev_encode_arity_of_exprs (es : List Expr) :
    EvPureCall "encode_arity_of_exprs" [.vList (encExprList es)] (.vText (encodeArity es.length)) := by
  intro io
  refine evCall_of_body lk_encode_arity rfl ?_
  cases es with
  | nil => exact evStmts_pure rfl
  | cons e rest =>
    have hpre : EvStmts [("args", .vList (encExpr e :: encExprList rest))] io
        (takeStmts 3 fn_encode_arity_of_exprs.body)
        (.next [("cur", .vList (encExprList rest)), ("cnt", .vCount ⟨1, Nat.succ_pos 0⟩), ("args", .vList (encExpr e :: encExprList rest))] io) :=
      evStmts_pure rfl
    have hbodyEq : fn_encode_arity_of_exprs.body =
        (takeStmts 3 fn_encode_arity_of_exprs.body) ++
        [.sWhile arityLoopCond arityLoopBody, .sReturn (.eBin .bJoin (.eText "N ") (.eUn .uShow (.eVar "cnt")))] := rfl
    rw [hbodyEq]
    refine evStmts_append_next hpre ?_
    have hlenEnc : (encExprList rest).length = rest.length := by
      clear hpre hbodyEq
      induction rest with
      | nil => rfl
      | cons _ xs ih => exact congrArg Nat.succ ih
    have hw := ev_arity_loop io (encExpr e :: encExprList rest) (encExprList rest) 0
    have hcnt : (⟨0 + (encExprList rest).length + 1, Nat.succ_pos _⟩ : Count) = ⟨rest.length + 1, Nat.succ_pos _⟩ :=
      count_mk_eq (by rw [Nat.zero_add, hlenEnc])
    rw [hcnt] at hw
    refine evStmts_cons_next (evStmt_while hw) ?_
    exact evStmts_pure rfl

/-! ### 5. `emit_expr`, `emit_stmt`, `emit_stmts` Equivalence -/

private theorem ev_emit_field_vals_loop (io : IOState) (rname : String) (fargs0 : List (String × Expr)) (acc0 : List String) :
    ∀ (fs : List (String × Expr)) (acc : List String),
      (∀ (e : Expr) (a : List String), FieldExprsNoNul fs →
        (∃ k, (k, e) ∈ fs) →
        EvCall "emit_expr" [encExpr e, .vList (a.map .vText)] io
          (.vList ((encodeInstrsRev (compileExpr e) a).map .vText), io)) →
      FieldExprsNoNul fs →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_f")))
        [.sLet "fe" (.eUn .uListHead (.eVar "cur_f")),
         .sSet "cur_acc" (.eCall "emit_expr" [.eField (.eVar "fe") "val", .eVar "cur_acc"]),
         .sSet "cur_f" (.eUn .uListTail (.eVar "cur_f"))]
        [("cur_f", .vList (encFieldExprs fs)), ("cur_acc", .vList (acc.map .vText)),
         ("fargs", .vList (encFieldExprs fargs0)), ("rname", .vText rname),
         ("acc", .vList (acc0.map .vText)), ("e", .vChoice "Expr" "ERecord" [.vText rname, .vList (encFieldExprs fargs0)])] io
        (.next [("cur_f", .vList []), ("cur_acc", .vList ((encodeInstrsRev (compileFieldExprs fs) acc).map .vText)),
                ("fargs", .vList (encFieldExprs fargs0)), ("rname", .vText rname),
                ("acc", .vList (acc0.map .vText)), ("e", .vChoice "Expr" "ERecord" [.vText rname, .vList (encFieldExprs fargs0)])] io) := by
  intro fs
  induction fs with
  | nil =>
    intro acc _ _
    exact evWhile_false (evExpr_pure rfl)
  | cons p rest ih =>
    intro acc hcall hnn
    cases p with
    | mk k e =>
      have heCall := hcall e acc hnn ⟨k, List.Mem.head rest⟩
      have hbody : EvStmts
          [("cur_f", .vList (encFieldExprs ((k, e) :: rest))), ("cur_acc", .vList (acc.map .vText)),
           ("fargs", .vList (encFieldExprs fargs0)), ("rname", .vText rname),
           ("acc", .vList (acc0.map .vText)), ("e", .vChoice "Expr" "ERecord" [.vText rname, .vList (encFieldExprs fargs0)])] io
          [.sLet "fe" (.eUn .uListHead (.eVar "cur_f")),
           .sSet "cur_acc" (.eCall "emit_expr" [.eField (.eVar "fe") "val", .eVar "cur_acc"]),
           .sSet "cur_f" (.eUn .uListTail (.eVar "cur_f"))]
          (.next (("fe", .vRecord "FieldExpr" [("name", .vText k), ("val", encExpr e)]) ::
            [("cur_f", .vList (encFieldExprs rest)), ("cur_acc", .vList ((encodeInstrsRev (compileExpr e) acc).map .vText)),
             ("fargs", .vList (encFieldExprs fargs0)), ("rname", .vText rname),
             ("acc", .vList (acc0.map .vText)), ("e", .vChoice "Expr" "ERecord" [.vText rname, .vList (encFieldExprs fargs0)])]) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_set (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) heCall) rfl) ?_
        exact evStmts_pure rfl
      refine evWhile_true_next (evExpr_pure rfl) hbody ?_
      · have hcomp : compileFieldExprs ((k, e) :: rest) = compileExpr e ++ compileFieldExprs rest := rfl
        rw [hcomp, encodeInstrsRev_append]
        exact ih (encodeInstrsRev (compileExpr e) acc)
          (fun e' a _ ⟨k', hm⟩ => hcall e' a hnn ⟨k', List.Mem.tail (k, e) hm⟩) hnn.2

private theorem ev_emit_field_names_loop (io : IOState) (rname : String) (fargs0 : List (String × Expr)) (acc0 : List String) :
    ∀ (fs : List (String × Expr)) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_fn")))
        [.sLet "fe2" (.eUn .uListHead (.eVar "cur_fn")),
         .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "F ") (.eField (.eVar "fe2") "name"))),
         .sSet "cur_fn" (.eUn .uListTail (.eVar "cur_fn"))]
        [("cur_fn", .vList (encFieldExprs fs)), ("cur_f", .vList []), ("cur_acc", .vList (acc.map .vText)),
         ("fargs", .vList (encFieldExprs fargs0)), ("rname", .vText rname),
         ("acc", .vList (acc0.map .vText)), ("e", .vChoice "Expr" "ERecord" [.vText rname, .vList (encFieldExprs fargs0)])] io
        (.next [("cur_fn", .vList []), ("cur_f", .vList []),
                ("cur_acc", .vList ((encodeFieldsRev (fs.map Prod.fst) acc).map .vText)),
                ("fargs", .vList (encFieldExprs fargs0)), ("rname", .vText rname),
                ("acc", .vList (acc0.map .vText)), ("e", .vChoice "Expr" "ERecord" [.vText rname, .vList (encFieldExprs fargs0)])] io) := by
  intro fs
  induction fs with
  | nil =>
    intro acc
    exact evWhile_false (evExpr_pure rfl)
  | cons p rest ih =>
    intro acc
    cases p with
    | mk k e =>
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      exact ih (strApp "F " k :: acc)

private theorem ev_emit_expr_list_loop (io : IOState) (envTail : Env) :
    ∀ (es : List Expr) (acc : List String),
      (∀ (e : Expr) (a : List String), ExprListNoNul es → e ∈ es →
        EvCall "emit_expr" [encExpr e, .vList (a.map .vText)] io
          (.vList ((encodeInstrsRev (compileExpr e) a).map .vText), io)) →
      ExprListNoNul es →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a")))
        [.sSet "cur_acc" (.eCall "emit_expr" [.eUn .uListHead (.eVar "cur_a"), .eVar "cur_acc"]),
         .sSet "cur_a" (.eUn .uListTail (.eVar "cur_a"))]
        (("cur_a", .vList (encExprList es)) :: ("cur_acc", .vList (acc.map .vText)) :: envTail) io
        (.next (("cur_a", .vList []) :: ("cur_acc", .vList ((encodeInstrsRev (compileExprList es) acc).map .vText)) :: envTail) io) := by
  intro es
  induction es with
  | nil =>
    intro acc _ _
    exact evWhile_false (evExpr_pure rfl)
  | cons e rest ih =>
    intro acc hcall hnn
    have heCall := hcall e acc hnn (List.Mem.head rest)
    have hbody : EvStmts
        (("cur_a", .vList (encExprList (e :: rest))) :: ("cur_acc", .vList (acc.map .vText)) :: envTail) io
        [.sSet "cur_acc" (.eCall "emit_expr" [.eUn .uListHead (.eVar "cur_a"), .eVar "cur_acc"]),
         .sSet "cur_a" (.eUn .uListTail (.eVar "cur_a"))]
        (.next (("cur_a", .vList (encExprList rest)) :: ("cur_acc", .vList ((encodeInstrsRev (compileExpr e) acc).map .vText)) :: envTail) io) := by
      refine evStmts_cons_next (evStmt_set (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) heCall) rfl) ?_
      exact evStmts_pure rfl
    refine evWhile_true_next (evExpr_pure rfl) hbody ?_
    · change EvWhile _ _ (envTrim ((("cur_a", .vList (encExprList rest)) :: ("cur_acc", .vList ((encodeInstrsRev (compileExpr e) acc).map .vText)) :: envTail).length) (("cur_a", .vList (encExprList rest)) :: ("cur_acc", .vList ((encodeInstrsRev (compileExpr e) acc).map .vText)) :: envTail)) io _
      rw [envTrim_same]
      have hcomp : compileExprList (e :: rest) = compileExpr e ++ compileExprList rest := rfl
      rw [hcomp, encodeInstrsRev_append]
      exact ih (encodeInstrsRev (compileExpr e) acc)
        (fun e' a _ hm => hcall e' a hnn (List.Mem.tail e hm)) hnn.2

private def emitExprArms : List (String × List String × List Stmt) :=
  stmtCheckArms (nthStmt 0 fn_emit_expr.body)

mutual
  theorem ev_emit_expr : ∀ (e : Expr) (acc : List String), ExprNoNul e →
      EvPureCall "emit_expr" [encExpr e, .vList (acc.map .vText)]
        (.vList ((encodeInstrsRev (compileExpr e) acc).map .vText))
    | .eCount c, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .ePart p, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .eRatio r, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .eEmptyOne, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .eBool b, acc, _ => fun io => by
      cases b <;> exact evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .eText s, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EText" [.vText s])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hbody : EvStmts [("s", .vText s), ("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EText" [.vText s])] io
          [.sLet "esc" (.eCall "escape_text" [.eVar "s"]),
           .sReturn (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "PT ") (.eVar "esc")))]
          (.ret (.vList ((strApp "PT " (encodeEscapedText s) :: acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_escape_text s hnn io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eEmptyList ty, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .eVar n, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .eUn op a, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EUn" [.vText (unOpTag op), encExpr a])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eUn op a) = compileExpr a ++ [.iUnOp op] := rfl
      rw [hcomp, encodeInstrsRev_append]
      have hbody : EvStmts [("arg", encExpr a), ("op", .vText (unOpTag op)), ("acc", .vList (acc.map .vText)),
          ("e", .vChoice "Expr" "EUn" [.vText (unOpTag op), encExpr a])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "arg", .eVar "acc"]),
           .sReturn (.eBin .bListPrepend (.eVar "a1") (.eBin .bJoin (.eText "UO ") (.eVar "op")))]
          (.ret (.vList ((strApp "UO " (unOpTag op) :: encodeInstrsRev (compileExpr a) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr a acc hnn io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eBin op l r, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EBin" [.vText (binOpTag op), encExpr l, encExpr r])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eBin op l r) = compileExpr l ++ compileExpr r ++ [.iBinOp op] := rfl
      rw [hcomp, encodeInstrsRev_append, encodeInstrsRev_append]
      let a1 := encodeInstrsRev (compileExpr l) acc
      let a2 := encodeInstrsRev (compileExpr r) a1
      have hbody : EvStmts [("r", encExpr r), ("l", encExpr l), ("op", .vText (binOpTag op)), ("acc", .vList (acc.map .vText)),
          ("e", .vChoice "Expr" "EBin" [.vText (binOpTag op), encExpr l, encExpr r])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "l", .eVar "acc"]),
           .sLet "a2" (.eCall "emit_expr" [.eVar "r", .eVar "a1"]),
           .sReturn (.eBin .bListPrepend (.eVar "a2") (.eBin .bJoin (.eText "BO ") (.eVar "op")))]
          (.ret (.vList ((strApp "BO " (binOpTag op) :: a2).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr l acc hnn.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr r a1 hnn.2 io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eListSet xs pos v, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EListSet" [encExpr xs, encExpr pos, encExpr v])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eListSet xs pos v) = compileExpr xs ++ compileExpr pos ++ compileExpr v ++ [.iListSet] := rfl
      rw [hcomp, encodeInstrsRev_append, encodeInstrsRev_append, encodeInstrsRev_append]
      let a1 := encodeInstrsRev (compileExpr xs) acc
      let a2 := encodeInstrsRev (compileExpr pos) a1
      let a3 := encodeInstrsRev (compileExpr v) a2
      have hbody : EvStmts [("val", encExpr v), ("pos", encExpr pos), ("xs", encExpr xs), ("acc", .vList (acc.map .vText)),
          ("e", .vChoice "Expr" "EListSet" [encExpr xs, encExpr pos, encExpr v])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "xs", .eVar "acc"]),
           .sLet "a2" (.eCall "emit_expr" [.eVar "pos", .eVar "a1"]),
           .sLet "a3" (.eCall "emit_expr" [.eVar "val", .eVar "a2"]),
           .sReturn (.eBin .bListPrepend (.eVar "a3") (.eText "LS"))]
          (.ret (.vList (("LS" :: a3).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr xs acc hnn.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr pos a1 hnn.2.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr v a2 hnn.2.2 io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eTextSlice t s l, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "ETextSlice" [encExpr t, encExpr s, encExpr l])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eTextSlice t s l) = compileExpr t ++ compileExpr s ++ compileExpr l ++ [.iTextSlice] := rfl
      rw [hcomp, encodeInstrsRev_append, encodeInstrsRev_append, encodeInstrsRev_append]
      let a1 := encodeInstrsRev (compileExpr t) acc
      let a2 := encodeInstrsRev (compileExpr s) a1
      let a3 := encodeInstrsRev (compileExpr l) a2
      have hbody : EvStmts [("ln", encExpr l), ("st", encExpr s), ("txt", encExpr t), ("acc", .vList (acc.map .vText)),
          ("e", .vChoice "Expr" "ETextSlice" [encExpr t, encExpr s, encExpr l])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "txt", .eVar "acc"]),
           .sLet "a2" (.eCall "emit_expr" [.eVar "st", .eVar "a1"]),
           .sLet "a3" (.eCall "emit_expr" [.eVar "ln", .eVar "a2"]),
           .sReturn (.eBin .bListPrepend (.eVar "a3") (.eText "TS"))]
          (.ret (.vList (("TS" :: a3).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr t acc hnn.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr s a1 hnn.2.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr l a2 hnn.2.2 io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eRecord rn fs, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "ERecord" [.vText rn, .vList (encFieldExprs fs)])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eRecord rn fs) = compileFieldExprs fs ++ [.iMakeRecord rn (fs.map Prod.fst)] := rfl
      rw [hcomp, encodeInstrsRev_append]
      have hw1 := ev_emit_field_vals_loop io rn fs acc fs acc (ev_emit_fieldExprs_mem fs io) hnn
      have hw2 := ev_emit_field_names_loop io rn fs acc fs (strApp "MR " rn :: encodeInstrsRev (compileFieldExprs fs) acc)
      have hbody : EvStmts [("fargs", .vList (encFieldExprs fs)), ("rname", .vText rn), ("acc", .vList (acc.map .vText)),
          ("e", .vChoice "Expr" "ERecord" [.vText rn, .vList (encFieldExprs fs)])] io
          [.sLet "cur_acc" (.eVar "acc"),
           .sLet "cur_f" (.eVar "fargs"),
           .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_f")))
             [.sLet "fe" (.eUn .uListHead (.eVar "cur_f")),
              .sSet "cur_acc" (.eCall "emit_expr" [.eField (.eVar "fe") "val", .eVar "cur_acc"]),
              .sSet "cur_f" (.eUn .uListTail (.eVar "cur_f"))],
           .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "MR ") (.eVar "rname"))),
           .sLet "cur_fn" (.eVar "fargs"),
           .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_fn")))
             [.sLet "fe2" (.eUn .uListHead (.eVar "cur_fn")),
              .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "F ") (.eField (.eVar "fe2") "name"))),
              .sSet "cur_fn" (.eUn .uListTail (.eVar "cur_fn"))],
           .sReturn (.eBin .bListPrepend (.eVar "cur_acc") (.eText "END"))]
          (.ret (.vList (("END" :: encodeFieldsRev (fs.map Prod.fst) (strApp "MR " rn :: encodeInstrsRev (compileFieldExprs fs) acc)).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while hw1) ?_
        refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while hw2) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eField t fn, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EField" [encExpr t, .vText fn])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eField t fn) = compileExpr t ++ [.iGetField fn] := rfl
      rw [hcomp, encodeInstrsRev_append]
      have hbody : EvStmts [("fname", .vText fn), ("target", encExpr t), ("acc", .vList (acc.map .vText)),
          ("e", .vChoice "Expr" "EField" [encExpr t, .vText fn])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "target", .eVar "acc"]),
           .sReturn (.eBin .bListPrepend (.eVar "a1") (.eBin .bJoin (.eText "GF ") (.eVar "fname")))]
          (.ret (.vList ((strApp "GF " fn :: encodeInstrsRev (compileExpr t) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr t acc hnn io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eChoice cn vn args, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EChoice" [.vText cn, .vText vn, .vList (encExprList args)])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eChoice cn vn args) = compileExprList args ++ [.iMakeChoice cn vn args.length] := rfl
      rw [hcomp, encodeInstrsRev_append]
      let tailEnv : Env := [("args", .vList (encExprList args)), ("vname", .vText vn), ("cname", .vText cn),
        ("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "EChoice" [.vText cn, .vText vn, .vList (encExprList args)])]
      have hw := ev_emit_expr_list_loop io tailEnv args acc (ev_emit_exprList_mem args io) hnn
      have hbody : EvStmts tailEnv io
          [.sLet "cur_acc" (.eVar "acc"),
           .sLet "cur_a" (.eVar "args"),
           .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a")))
             [.sSet "cur_acc" (.eCall "emit_expr" [.eUn .uListHead (.eVar "cur_a"), .eVar "cur_acc"]),
              .sSet "cur_a" (.eUn .uListTail (.eVar "cur_a"))],
           .sLet "ar_txt" (.eCall "encode_arity_of_exprs" [.eVar "args"]),
           .sLet "line" (.eBin .bJoin (.eText "MC ") (.eBin .bJoin (.eVar "cname") (.eBin .bJoin (.eText " ") (.eBin .bJoin (.eVar "vname") (.eBin .bJoin (.eText " ") (.eVar "ar_txt")))))),
           .sReturn (.eBin .bListPrepend (.eVar "cur_acc") (.eVar "line"))]
          (.ret (.vList ((strApp "MC " (strApp cn (strApp " " (strApp vn (strApp " " (encodeArity args.length))))) ::
            encodeInstrsRev (compileExprList args) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while hw) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_encode_arity_of_exprs args io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eCall fn args, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_expr rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "ECall" [.vText fn, .vList (encExprList args)])] io
        [.sCheck (.eVar "e") emitExprArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileExpr (.eCall fn args) = compileExprList args ++ [.iCall fn args.length] := rfl
      rw [hcomp, encodeInstrsRev_append]
      let tailEnv : Env := [("args", .vList (encExprList args)), ("fname", .vText fn),
        ("acc", .vList (acc.map .vText)), ("e", .vChoice "Expr" "ECall" [.vText fn, .vList (encExprList args)])]
      have hw := ev_emit_expr_list_loop io tailEnv args acc (ev_emit_exprList_mem args io) hnn
      have hbody : EvStmts tailEnv io
          [.sLet "cur_acc" (.eVar "acc"),
           .sLet "cur_a" (.eVar "args"),
           .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a")))
             [.sSet "cur_acc" (.eCall "emit_expr" [.eUn .uListHead (.eVar "cur_a"), .eVar "cur_acc"]),
              .sSet "cur_a" (.eUn .uListTail (.eVar "cur_a"))],
           .sLet "ar_txt" (.eCall "encode_arity_of_exprs" [.eVar "args"]),
           .sLet "line" (.eBin .bJoin (.eText "CL ") (.eBin .bJoin (.eVar "fname") (.eBin .bJoin (.eText " ") (.eVar "ar_txt")))),
           .sReturn (.eBin .bListPrepend (.eVar "cur_acc") (.eVar "line"))]
          (.ret (.vList ((strApp "CL " (strApp fn (strApp " " (encodeArity args.length))) ::
            encodeInstrsRev (compileExprList args) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while hw) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_encode_arity_of_exprs args io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .eReadLine, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)
    | .eReadSource, acc, _ => fun io =>
      evCall_of_body lk_emit_expr rfl (evStmts_pure rfl)

  private theorem ev_emit_fieldExprs_mem : ∀ (fs : List (String × Expr)) (io : IOState)
      (e : Expr) (a : List String), FieldExprsNoNul fs → (∃ k, (k, e) ∈ fs) →
      EvCall "emit_expr" [encExpr e, .vList (a.map .vText)] io
        (.vList ((encodeInstrsRev (compileExpr e) a).map .vText), io)
    | [], _, _, _, _, ⟨_, hm⟩ => by cases hm
    | (k0, e0) :: rest, io, e, a, hnn, ⟨k, hm⟩ => by
      cases hm with
      | head => exact ev_emit_expr e0 a hnn.1 io
      | tail _ hrest => exact ev_emit_fieldExprs_mem rest io e a hnn.2 ⟨k, hrest⟩

  private theorem ev_emit_exprList_mem : ∀ (es : List Expr) (io : IOState)
      (e : Expr) (a : List String), ExprListNoNul es → e ∈ es →
      EvCall "emit_expr" [encExpr e, .vList (a.map .vText)] io
        (.vList ((encodeInstrsRev (compileExpr e) a).map .vText), io)
    | [], _, _, _, _, hm => by cases hm
    | e0 :: rest, io, e, a, hnn, hm => by
      cases hm with
      | head => exact ev_emit_expr e0 a hnn.1 io
      | tail _ hrest => exact ev_emit_exprList_mem rest io e a hnn.2 hrest
end

private theorem ev_emit_binders_loop (io : IOState) (envTail : Env) :
    ∀ (bs : List String) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_b")))
        [.sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "B ") (.eUn .uListHead (.eVar "cur_b")))),
         .sSet "cur_b" (.eUn .uListTail (.eVar "cur_b"))]
        (("cur_b", .vList (bs.map .vText)) :: ("arm", envTail.headD ("", .vBool false) |>.2) :: ("cur_a", (envTail.drop 1).headD ("", .vBool false) |>.2) :: ("cur_acc", .vList (acc.map .vText)) :: envTail.drop 2) io
        (.next (("cur_b", .vList []) :: ("arm", envTail.headD ("", .vBool false) |>.2) :: ("cur_a", (envTail.drop 1).headD ("", .vBool false) |>.2) :: ("cur_acc", .vList ((encodeBindersRev bs acc).map .vText)) :: envTail.drop 2) io) := by
  intro bs
  induction bs with
  | nil =>
    intro acc
    exact evWhile_false (evExpr_pure rfl)
  | cons b rest ih =>
    intro acc
    refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
    change EvWhile _ _ (envTrim ((("cur_b", .vList (rest.map .vText)) :: ("arm", envTail.headD ("", .vBool false) |>.2) :: ("cur_a", (envTail.drop 1).headD ("", .vBool false) |>.2) :: ("cur_acc", .vList ((strApp "B " b :: acc).map .vText)) :: envTail.drop 2).length) (("cur_b", .vList (rest.map .vText)) :: ("arm", envTail.headD ("", .vBool false) |>.2) :: ("cur_a", (envTail.drop 1).headD ("", .vBool false) |>.2) :: ("cur_acc", .vList ((strApp "B " b :: acc).map .vText)) :: envTail.drop 2)) io _
    rw [envTrim_same]
    exact ih (strApp "B " b :: acc)

private def emitStmtArms : List (String × List String × List Stmt) :=
  stmtCheckArms (nthStmt 0 fn_emit_stmt.body)

private theorem ev_emit_stmts_loop (io : IOState) (ss0 : List Stmt) (acc0 : List String) :
    ∀ (ss : List Stmt) (acc : List String),
      (∀ (s : Stmt) (a : List String), StmtsNoNul ss → s ∈ ss →
        EvCall "emit_stmt" [encStmt s, .vList (a.map .vText)] io
          (.vList ((encodeInstrsRev (compileStmt s) a).map .vText), io)) →
      StmtsNoNul ss →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_s")))
        [.sSet "cur_acc" (.eCall "emit_stmt" [.eUn .uListHead (.eVar "cur_s"), .eVar "cur_acc"]),
         .sSet "cur_s" (.eUn .uListTail (.eVar "cur_s"))]
        [("cur_s", .vList (encStmts ss)), ("cur_acc", .vList (acc.map .vText)),
         ("acc", .vList (acc0.map .vText)), ("ss", .vList (encStmts ss0))] io
        (.next [("cur_s", .vList []), ("cur_acc", .vList ((encodeInstrsRev (compileStmts ss) acc).map .vText)),
                ("acc", .vList (acc0.map .vText)), ("ss", .vList (encStmts ss0))] io) := by
  intro ss
  induction ss with
  | nil =>
    intro acc _ _
    exact evWhile_false (evExpr_pure rfl)
  | cons s rest ih =>
    intro acc hcall hnn
    have hsCall := hcall s acc hnn (List.Mem.head rest)
    have hbody : EvStmts
        [("cur_s", .vList (encStmts (s :: rest))), ("cur_acc", .vList (acc.map .vText)),
         ("acc", .vList (acc0.map .vText)), ("ss", .vList (encStmts ss0))] io
        [.sSet "cur_acc" (.eCall "emit_stmt" [.eUn .uListHead (.eVar "cur_s"), .eVar "cur_acc"]),
         .sSet "cur_s" (.eUn .uListTail (.eVar "cur_s"))]
        (.next [("cur_s", .vList (encStmts rest)), ("cur_acc", .vList ((encodeInstrsRev (compileStmt s) acc).map .vText)),
                ("acc", .vList (acc0.map .vText)), ("ss", .vList (encStmts ss0))] io) := by
      refine evStmts_cons_next (evStmt_set (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hsCall) rfl) ?_
      exact evStmts_pure rfl
    refine evWhile_true_next (evExpr_pure rfl) hbody ?_
    · have hcomp : compileStmts (s :: rest) = compileStmt s ++ compileStmts rest := rfl
      rw [hcomp, encodeInstrsRev_append]
      exact ih (encodeInstrsRev (compileStmt s) acc)
        (fun s' a _ hm => hcall s' a hnn (List.Mem.tail s hm)) hnn.2

private theorem ev_emit_arms_loop (io : IOState) (sc : Expr) (arms0 : List (String × List String × List Stmt)) (acc0 : List String) (a1 : List String) :
    ∀ (arms : List (String × List String × List Stmt)) (acc : List String),
      (∀ (vn : String) (bs : List String) (bd : List Stmt) (a : List String),
        CheckArmsNoNul arms → (vn, bs, bd) ∈ arms →
        EvCall "emit_stmts" [.vList (encStmts bd), .vList (a.map .vText)] io
          (.vList ((encodeInstrsRev (compileStmts bd) a).map .vText), io)) →
      CheckArmsNoNul arms →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a")))
        [.sLet "arm" (.eUn .uListHead (.eVar "cur_a")),
         .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "ARM ") (.eField (.eVar "arm") "variant"))),
         .sLet "cur_b" (.eField (.eVar "arm") "binders"),
         .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_b")))
           [.sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "B ") (.eUn .uListHead (.eVar "cur_b")))),
            .sSet "cur_b" (.eUn .uListTail (.eVar "cur_b"))],
         .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eText "DO")),
         .sSet "cur_acc" (.eCall "emit_stmts" [.eField (.eVar "arm") "body", .eVar "cur_acc"]),
         .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eText "END")),
         .sSet "cur_a" (.eUn .uListTail (.eVar "cur_a"))]
        [("cur_a", .vList (encCheckArms arms)), ("cur_acc", .vList (acc.map .vText)),
         ("a1", .vList (a1.map .vText)), ("arms", .vList (encCheckArms arms0)), ("scrut", encExpr sc),
         ("acc", .vList (acc0.map .vText)), ("s", .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms0)])] io
        (.next [("cur_a", .vList []),
                ("cur_acc", .vList ((encodeCheckArmsRev (compileCheckArms arms) acc).map .vText)),
                ("a1", .vList (a1.map .vText)), ("arms", .vList (encCheckArms arms0)), ("scrut", encExpr sc),
                ("acc", .vList (acc0.map .vText)), ("s", .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms0)])] io) := by
  intro arms
  induction arms with
  | nil =>
    intro acc _ _
    exact evWhile_false (evExpr_pure rfl)
  | cons arm rest ih =>
    intro acc hcall hnn
    cases arm with
    | mk vn p =>
      cases p with
      | mk bs bd =>
        let armVal : SFTVal := .vRecord "CheckArm" [("variant", .vText vn), ("binders", .vList (bs.map .vText)), ("body", .vList (encStmts bd))]
        let acc1 := strApp "ARM " vn :: acc
        let acc2 := encodeBindersRev bs acc1
        let acc3 := "DO" :: acc2
        let acc4 := encodeInstrsRev (compileStmts bd) acc3
        let acc5 := "END" :: acc4
        have hbdCall := hcall vn bs bd acc3 hnn (List.Mem.head rest)
        let tailTail : Env := [("a1", .vList (a1.map .vText)), ("arms", .vList (encCheckArms arms0)), ("scrut", encExpr sc),
          ("acc", .vList (acc0.map .vText)), ("s", .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms0)])]
        have hwb := ev_emit_binders_loop io (("arm", armVal) :: ("cur_a", .vList (armVal :: encCheckArms rest)) :: tailTail) bs acc1
        have hbody : EvStmts
            [("cur_a", .vList (encCheckArms ((vn, bs, bd) :: rest))), ("cur_acc", .vList (acc.map .vText)),
             ("a1", .vList (a1.map .vText)), ("arms", .vList (encCheckArms arms0)), ("scrut", encExpr sc),
             ("acc", .vList (acc0.map .vText)), ("s", .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms0)])] io
            [.sLet "arm" (.eUn .uListHead (.eVar "cur_a")),
             .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "ARM ") (.eField (.eVar "arm") "variant"))),
             .sLet "cur_b" (.eField (.eVar "arm") "binders"),
             .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_b")))
               [.sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "B ") (.eUn .uListHead (.eVar "cur_b")))),
                .sSet "cur_b" (.eUn .uListTail (.eVar "cur_b"))],
             .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eText "DO")),
             .sSet "cur_acc" (.eCall "emit_stmts" [.eField (.eVar "arm") "body", .eVar "cur_acc"]),
             .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eText "END")),
             .sSet "cur_a" (.eUn .uListTail (.eVar "cur_a"))]
            (.next (("cur_b", .vList []) :: ("arm", armVal) ::
              ("cur_a", .vList (encCheckArms rest)) :: ("cur_acc", .vList (acc5.map .vText)) :: tailTail) io) := by
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          refine evStmts_cons_next (evStmt_while hwb) ?_
          refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
          refine evStmts_cons_next (evStmt_set (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hbdCall) rfl) ?_
          exact evStmts_pure rfl
        refine evWhile_true_next (evExpr_pure rfl) hbody ?_
        · exact ih acc5 (fun vn' bs' bd' a' _ hm => hcall vn' bs' bd' a' hnn (List.Mem.tail (vn, bs, bd) hm)) hnn.2

private theorem ev_emit_stmts_of_mem (io : IOState) (ss : List Stmt) (acc : List String)
    (hmem : ∀ (s : Stmt) (a : List String), StmtsNoNul ss → s ∈ ss →
      EvCall "emit_stmt" [encStmt s, .vList (a.map .vText)] io
        (.vList ((encodeInstrsRev (compileStmt s) a).map .vText), io))
    (hnn : StmtsNoNul ss) :
    EvCall "emit_stmts" [.vList (encStmts ss), .vList (acc.map .vText)] io
      (.vList ((encodeInstrsRev (compileStmts ss) acc).map .vText), io) := by
  refine evCall_of_body lk_emit_stmts rfl ?_
  have hw := ev_emit_stmts_loop io ss acc ss acc hmem hnn
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while hw) ?_
  exact evStmts_pure rfl

mutual
  theorem ev_emit_stmt : ∀ (s : Stmt) (acc : List String), StmtNoNul s →
      EvPureCall "emit_stmt" [encStmt s, .vList (acc.map .vText)]
        (.vList ((encodeInstrsRev (compileStmt s) acc).map .vText))
    | .sLet v e, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_stmt rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SLet" [.vText v, encExpr e])] io
        [.sCheck (.eVar "s") emitStmtArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileStmt (.sLet v e) = compileExpr e ++ [.iLetVar v] := rfl
      rw [hcomp, encodeInstrsRev_append]
      have hbody : EvStmts [("ev", encExpr e), ("vname", .vText v), ("acc", .vList (acc.map .vText)),
          ("s", .vChoice "Stmt" "SLet" [.vText v, encExpr e])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "ev", .eVar "acc"]),
           .sReturn (.eBin .bListPrepend (.eVar "a1") (.eBin .bJoin (.eText "LT ") (.eVar "vname")))]
          (.ret (.vList ((strApp "LT " v :: encodeInstrsRev (compileExpr e) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr e acc hnn io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .sSet v e, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_stmt rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SSet" [.vText v, encExpr e])] io
        [.sCheck (.eVar "s") emitStmtArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileStmt (.sSet v e) = compileExpr e ++ [.iSetVar v] := rfl
      rw [hcomp, encodeInstrsRev_append]
      have hbody : EvStmts [("ev", encExpr e), ("vname", .vText v), ("acc", .vList (acc.map .vText)),
          ("s", .vChoice "Stmt" "SSet" [.vText v, encExpr e])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "ev", .eVar "acc"]),
           .sReturn (.eBin .bListPrepend (.eVar "a1") (.eBin .bJoin (.eText "ST ") (.eVar "vname")))]
          (.ret (.vList ((strApp "ST " v :: encodeInstrsRev (compileExpr e) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr e acc hnn io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .sSay e, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_stmt rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SSay" [encExpr e])] io
        [.sCheck (.eVar "s") emitStmtArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileStmt (.sSay e) = compileExpr e ++ [.iSay] := rfl
      rw [hcomp, encodeInstrsRev_append]
      have hbody : EvStmts [("ev", encExpr e), ("acc", .vList (acc.map .vText)),
          ("s", .vChoice "Stmt" "SSay" [encExpr e])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "ev", .eVar "acc"]),
           .sReturn (.eBin .bListPrepend (.eVar "a1") (.eText "SY"))]
          (.ret (.vList (("SY" :: encodeInstrsRev (compileExpr e) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr e acc hnn io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .sReturn e, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_stmt rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SReturn" [encExpr e])] io
        [.sCheck (.eVar "s") emitStmtArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileStmt (.sReturn e) = compileExpr e ++ [.iReturn] := rfl
      rw [hcomp, encodeInstrsRev_append]
      have hbody : EvStmts [("ev", encExpr e), ("acc", .vList (acc.map .vText)),
          ("s", .vChoice "Stmt" "SReturn" [encExpr e])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "ev", .eVar "acc"]),
           .sReturn (.eBin .bListPrepend (.eVar "a1") (.eText "RT"))]
          (.ret (.vList (("RT" :: encodeInstrsRev (compileExpr e) acc).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr e acc hnn io))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .sIf c tb eb, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_stmt rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SIf" [encExpr c, .vList (encStmts tb), .vList (encStmts eb)])] io
        [.sCheck (.eVar "s") emitStmtArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileStmt (.sIf c tb eb) = compileExpr c ++ [.iIf (compileStmts tb) (compileStmts eb)] := rfl
      rw [hcomp, encodeInstrsRev_append]
      let a1 := encodeInstrsRev (compileExpr c) acc
      let a2 := "IF" :: a1
      let a3 := encodeInstrsRev (compileStmts tb) a2
      let a4 := "ELSE" :: a3
      let a5 := encodeInstrsRev (compileStmts eb) a4
      have hbody : EvStmts [("eb", .vList (encStmts eb)), ("tb", .vList (encStmts tb)), ("cond", encExpr c),
          ("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SIf" [encExpr c, .vList (encStmts tb), .vList (encStmts eb)])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "cond", .eVar "acc"]),
           .sLet "a2" (.eBin .bListPrepend (.eVar "a1") (.eText "IF")),
           .sLet "a3" (.eCall "emit_stmts" [.eVar "tb", .eVar "a2"]),
           .sLet "a4" (.eBin .bListPrepend (.eVar "a3") (.eText "ELSE")),
           .sLet "a5" (.eCall "emit_stmts" [.eVar "eb", .eVar "a4"]),
           .sReturn (.eBin .bListPrepend (.eVar "a5") (.eText "END"))]
          (.ret (.vList (("END" :: a5).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr c acc hnn.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_stmts_of_mem io tb a2 (ev_emit_stmts_mem tb io) hnn.2.1))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_stmts_of_mem io eb a4 (ev_emit_stmts_mem eb io) hnn.2.2))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .sWhile c b, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_stmt rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SWhile" [encExpr c, .vList (encStmts b)])] io
        [.sCheck (.eVar "s") emitStmtArms] _
      refine evStmts_cons_ret ?_
      let a1 := "WH" :: acc
      let a2 := encodeInstrsRev (compileExpr c) a1
      let a3 := "DO" :: a2
      let a4 := encodeInstrsRev (compileStmts b) a3
      have hbody : EvStmts [("body", .vList (encStmts b)), ("cond", encExpr c),
          ("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SWhile" [encExpr c, .vList (encStmts b)])] io
          [.sLet "a1" (.eBin .bListPrepend (.eVar "acc") (.eText "WH")),
           .sLet "a2" (.eCall "emit_expr" [.eVar "cond", .eVar "a1"]),
           .sLet "a3" (.eBin .bListPrepend (.eVar "a2") (.eText "DO")),
           .sLet "a4" (.eCall "emit_stmts" [.eVar "body", .eVar "a3"]),
           .sReturn (.eBin .bListPrepend (.eVar "a4") (.eText "END"))]
          (.ret (.vList (("END" :: a4).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr c a1 hnn.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_stmts_of_mem io b a3 (ev_emit_stmts_mem b io) hnn.2))) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody
    | .sCheck sc arms, acc, hnn => fun io => by
      refine evCall_of_body lk_emit_stmt rfl ?_
      change EvStmts [("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms)])] io
        [.sCheck (.eVar "s") emitStmtArms] _
      refine evStmts_cons_ret ?_
      have hcomp : compileStmt (.sCheck sc arms) = compileExpr sc ++ [.iCheck (compileCheckArms arms)] := rfl
      rw [hcomp, encodeInstrsRev_append]
      let a1 := encodeInstrsRev (compileExpr sc) acc
      have hwa := ev_emit_arms_loop io sc arms acc a1 arms ("CK" :: a1) (ev_emit_arms_mem arms io) hnn.2
      have hbody : EvStmts [("arms", .vList (encCheckArms arms)), ("scrut", encExpr sc),
          ("acc", .vList (acc.map .vText)), ("s", .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms)])] io
          [.sLet "a1" (.eCall "emit_expr" [.eVar "scrut", .eVar "acc"]),
           .sLet "cur_acc" (.eBin .bListPrepend (.eVar "a1") (.eText "CK")),
           .sLet "cur_a" (.eVar "arms"),
           .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a")))
             [.sLet "arm" (.eUn .uListHead (.eVar "cur_a")),
              .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "ARM ") (.eField (.eVar "arm") "variant"))),
              .sLet "cur_b" (.eField (.eVar "arm") "binders"),
              .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_b")))
                [.sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eBin .bJoin (.eText "B ") (.eUn .uListHead (.eVar "cur_b")))),
                 .sSet "cur_b" (.eUn .uListTail (.eVar "cur_b"))],
              .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eText "DO")),
              .sSet "cur_acc" (.eCall "emit_stmts" [.eField (.eVar "arm") "body", .eVar "cur_acc"]),
              .sSet "cur_acc" (.eBin .bListPrepend (.eVar "cur_acc") (.eText "END")),
              .sSet "cur_a" (.eUn .uListTail (.eVar "cur_a"))],
           .sReturn (.eBin .bListPrepend (.eVar "cur_acc") (.eText "END"))]
          (.ret (.vList (("END" :: encodeCheckArmsRev (compileCheckArms arms) ("CK" :: a1)).map .vText)) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_emit_expr sc acc hnn.1 io))) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_while hwa) ?_
        exact evStmts_pure rfl
      exact evStmt_check_arm (evExpr_pure rfl) rfl rfl hbody

  private theorem ev_emit_stmts_mem : ∀ (ss : List Stmt) (io : IOState)
      (s : Stmt) (a : List String), StmtsNoNul ss → s ∈ ss →
      EvCall "emit_stmt" [encStmt s, .vList (a.map .vText)] io
        (.vList ((encodeInstrsRev (compileStmt s) a).map .vText), io)
    | [], _, _, _, _, hm => by cases hm
    | s0 :: rest, io, s, a, hnn, hm => by
      cases hm with
      | head => exact ev_emit_stmt s0 a hnn.1 io
      | tail _ hrest => exact ev_emit_stmts_mem rest io s a hnn.2 hrest

  private theorem ev_emit_arms_mem : ∀ (arms : List (String × List String × List Stmt)) (io : IOState)
      (vn : String) (bs : List String) (bd : List Stmt) (a : List String),
      CheckArmsNoNul arms → (vn, bs, bd) ∈ arms →
      EvCall "emit_stmts" [.vList (encStmts bd), .vList (a.map .vText)] io
        (.vList ((encodeInstrsRev (compileStmts bd) a).map .vText), io)
    | [], _, _, _, _, _, _, hm => by cases hm
    | (_, _, bd0) :: rest, io, vn, bs, bd, a, hnn, hm => by
      cases hm with
      | head => exact ev_emit_stmts_of_mem io bd0 a (ev_emit_stmts_mem bd0 io) hnn.1
      | tail _ hrest => exact ev_emit_arms_mem rest io vn bs bd a hnn.2 hrest
end

theorem ev_emit_stmts (ss : List Stmt) (acc : List String) (hnn : StmtsNoNul ss) :
    EvPureCall "emit_stmts" [.vList (encStmts ss), .vList (acc.map .vText)]
      (.vList ((encodeInstrsRev (compileStmts ss) acc).map .vText)) :=
  fun io => ev_emit_stmts_of_mem io ss acc (ev_emit_stmts_mem ss io) hnn

/-! ### 6. `join_lines_nl` & `emit_program_bc` Equivalence -/

private theorem ev_join_lines_loop (io : IOState) (lines0 : List String) :
    ∀ (rest : List String) (x : String) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\n")),
         .sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uListHead (.eVar "cur"))),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (rest.map .vText)), ("parts", .vList ((x :: acc).map .vText)), ("lines", .vList (lines0.map .vText))] io
        (.next [("cur", .vList []), ("parts", .vList ((insertNewlinesRev (x :: rest) acc).reverse.map .vText)),
                ("lines", .vList (lines0.map .vText))] io) := by
  intro rest
  induction rest with
  | nil =>
    intro x acc
    change EvWhile _ _ _ io (.next [("cur", .vList []), ("parts", .vList (((x :: acc).reverse.reverse).map .vText)), _] io)
    rw [list_reverse_reverse_sh]
    exact evWhile_false (evExpr_pure rfl)
  | cons y ys ih =>
    intro x acc
    refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
    exact ih y ("\n" :: x :: acc)

theorem ev_join_lines_nl (lines : List String) :
    EvPureCall "join_lines_nl" [.vList (lines.map .vText)] (.vText (textJoinList (insertNewlinesRev lines []))) := by
  intro io
  refine evCall_of_body lk_join_lines_nl rfl ?_
  cases lines with
  | nil => exact evStmts_pure rfl
  | cons x xs =>
    have hpre : EvStmts [("lines", .vList ((x :: xs).map .vText))] io
        (takeStmts 4 fn_join_lines_nl.body)
        (.next [("cur", .vList (xs.map .vText)), ("parts", .vList ([x].map .vText)), ("lines", .vList ((x :: xs).map .vText))] io) :=
      evStmts_pure rfl
    have hbodyEq : fn_join_lines_nl.body =
        (takeStmts 4 fn_join_lines_nl.body) ++
        [.sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
           [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eText "\n")),
            .sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uListHead (.eVar "cur"))),
            .sSet "cur" (.eUn .uListTail (.eVar "cur"))],
         .sReturn (.eUn .uTextJoin (.eUn .uListReverse (.eVar "parts")))] := rfl
    rw [hbodyEq]
    refine evStmts_append_next hpre ?_
    refine evStmts_cons_next (evStmt_while (ev_join_lines_loop io (x :: xs) xs x [])) ?_
    refine evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) ?_))
    change (match extractTextVals (((insertNewlinesRev (x :: xs) []).reverse.map SFTVal.vText).reverse) with
      | Except.error err => Except.error err
      | Except.ok ss => Except.ok (SFTVal.vText (textJoinList ss))) = _
    rw [← list_map_reverse SFTVal.vText, list_reverse_reverse_sh, extractTextVals_map]

private theorem ev_emit_params_loop (io : IOState) (fnVal : SFTVal) (curF : List FnDef) (p : Program) :
    ∀ (ps : List (String × FType)) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_p")))
        [.sLet "pd" (.eUn .uListHead (.eVar "cur_p")),
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "P ") (.eField (.eVar "pd") "name"))),
         .sSet "cur_p" (.eUn .uListTail (.eVar "cur_p"))]
        [("cur_p", encFieldDecls ps), ("fn", fnVal), ("cur_f", .vList (curF.map encFnDef)),
         ("acc", .vList (acc.map .vText)), ("p", encProgram p)] io
        (.next [("cur_p", .vList []), ("fn", fnVal), ("cur_f", .vList (curF.map encFnDef)),
                ("acc", .vList ((encodeParamsRev (ps.map Prod.fst) acc).map .vText)), ("p", encProgram p)] io) := by
  intro ps
  induction ps with
  | nil =>
    intro acc
    exact evWhile_false (evExpr_pure rfl)
  | cons pd rest ih =>
    intro acc
    cases pd with
    | mk pname pty =>
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      exact ih (strApp "P " pname :: acc)

private theorem ev_emit_fns_loop (io : IOState) (p : Program) :
    ∀ (fns : List FnDef) (acc : List String), FnsNoNul fns →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_f")))
        [.sLet "fn" (.eUn .uListHead (.eVar "cur_f")),
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "FN ") (.eField (.eVar "fn") "name"))),
         .sLet "cur_p" (.eField (.eVar "fn") "params"),
         .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_p")))
           [.sLet "pd" (.eUn .uListHead (.eVar "cur_p")),
            .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "P ") (.eField (.eVar "pd") "name"))),
            .sSet "cur_p" (.eUn .uListTail (.eVar "cur_p"))],
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eText "DO")),
         .sSet "acc" (.eCall "emit_stmts" [.eField (.eVar "fn") "body", .eVar "acc"]),
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eText "END")),
         .sSet "cur_f" (.eUn .uListTail (.eVar "cur_f"))]
        [("cur_f", .vList (fns.map encFnDef)), ("acc", .vList (acc.map .vText)), ("p", encProgram p)] io
        (.next [("cur_f", .vList []),
                ("acc", .vList ((encodeVMFnsRev (fns.map compileFn) acc).map .vText)),
                ("p", encProgram p)] io) := by
  intro fns
  induction fns with
  | nil =>
    intro acc _
    exact evWhile_false (evExpr_pure rfl)
  | cons f rest ih =>
    intro acc hnn
    let acc1 := strApp "FN " f.name :: acc
    let acc2 := encodeParamsRev (f.params.map Prod.fst) acc1
    let acc3 := "DO" :: acc2
    let acc4 := encodeInstrsRev (compileStmts f.body) acc3
    let acc5 := "END" :: acc4
    have hwp := ev_emit_params_loop io (encFnDef f) (f :: rest) p f.params acc1
    have hbd := ev_emit_stmts f.body acc3 hnn.1 io
    have hbody : EvStmts
        [("cur_f", .vList ((f :: rest).map encFnDef)), ("acc", .vList (acc.map .vText)), ("p", encProgram p)] io
        [.sLet "fn" (.eUn .uListHead (.eVar "cur_f")),
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "FN ") (.eField (.eVar "fn") "name"))),
         .sLet "cur_p" (.eField (.eVar "fn") "params"),
         .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_p")))
           [.sLet "pd" (.eUn .uListHead (.eVar "cur_p")),
            .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "P ") (.eField (.eVar "pd") "name"))),
            .sSet "cur_p" (.eUn .uListTail (.eVar "cur_p"))],
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eText "DO")),
         .sSet "acc" (.eCall "emit_stmts" [.eField (.eVar "fn") "body", .eVar "acc"]),
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eText "END")),
         .sSet "cur_f" (.eUn .uListTail (.eVar "cur_f"))]
        (.next (("cur_p", .vList []) :: ("fn", encFnDef f) ::
          [("cur_f", .vList (rest.map encFnDef)), ("acc", .vList (acc5.map .vText)), ("p", encProgram p)]) io) := by
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
      refine evStmts_cons_next (evStmt_while hwp) ?_
      refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
      refine evStmts_cons_next (evStmt_set (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hbd) rfl) ?_
      exact evStmts_pure rfl
    refine evWhile_true_next (evExpr_pure rfl) hbody ?_
    · exact ih acc5 hnn.2

/-- **Stage 5 Universal Backend Equivalence Theorem (Zero Axioms, Full Unicode)**:
    For EVERY FoldProse `Program` `p` with NUL-free string literals (including full multi-byte
    UTF-8), executing the self-hosted compiler's `emit_program_bc` on `encProgram p` produces the
    EXACT same canonical `.sftbc` string as `Bytecode.encodeProgram (Compiler.compileProgram p)`. -/
theorem ev_emit_program_bc (p : Program) (hnn : ProgNoNul p) :
    EvPureCall "emit_program_bc" [encProgram p] (.vText (encodeProgram (compileProgram p))) := by
  intro io
  refine evCall_of_body lk_emit_program_bc rfl ?_
  have hpre : EvStmts [("p", encProgram p)] io
      (takeStmts 3 fn_emit_program_bc.body)
      (.next [("cur_f", .vList (p.functions.map encFnDef)), ("acc", .vList (["SFTBC 1"].map .vText)), ("p", encProgram p)] io) :=
    evStmts_pure rfl
  have hbodyEq : fn_emit_program_bc.body =
      (takeStmts 3 fn_emit_program_bc.body) ++
      [.sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_f")))
         [.sLet "fn" (.eUn .uListHead (.eVar "cur_f")),
          .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "FN ") (.eField (.eVar "fn") "name"))),
          .sLet "cur_p" (.eField (.eVar "fn") "params"),
          .sWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_p")))
            [.sLet "pd" (.eUn .uListHead (.eVar "cur_p")),
             .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eBin .bJoin (.eText "P ") (.eField (.eVar "pd") "name"))),
             .sSet "cur_p" (.eUn .uListTail (.eVar "cur_p"))],
          .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eText "DO")),
          .sSet "acc" (.eCall "emit_stmts" [.eField (.eVar "fn") "body", .eVar "acc"]),
          .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eText "END")),
          .sSet "cur_f" (.eUn .uListTail (.eVar "cur_f"))],
       .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eText "HALT")),
       .sReturn (.eCall "join_lines_nl" [.eUn .uListReverse (.eVar "acc")])] := rfl
  rw [hbodyEq]
  refine evStmts_append_next hpre ?_
  refine evStmts_cons_next (evStmt_while (ev_emit_fns_loop io p p.functions ["SFTBC 1"] hnn)) ?_
  refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
  refine evStmts_cons_ret (evStmt_ret ?_)
  have hrev : EvExpr
      [("cur_f", .vList []),
       ("acc", .vList (("HALT" :: encodeVMFnsRev (p.functions.map compileFn) ["SFTBC 1"]).map .vText)),
       ("p", encProgram p)] io
      (.eUn .uListReverse (.eVar "acc"))
      (.vList ((encodeLines (compileProgram p)).map .vText)) io := by
    refine evExpr_pure ?_
    change Except.ok (SFTVal.vList ((("HALT" :: encodeVMFnsRev (p.functions.map compileFn) ["SFTBC 1"]).map SFTVal.vText).reverse), io) = _
    rw [← list_map_reverse SFTVal.vText]
    rfl
  exact evExpr_call (evExprList_cons hrev (evExprList_nil _ _)) (ev_join_lines_nl (encodeLines (compileProgram p)) io)

end SFT.Applications.FoldProse.SelfHostBackend
