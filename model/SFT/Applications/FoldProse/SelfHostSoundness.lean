import SFT.Applications.FoldProse.SelfHostParser
import SFT.Applications.FoldProse.SelfHostChecker

/-!
# FoldProse Layer 12j: Complete End-to-End Zero-Axiom Self-Hosted Compiler & Fixpoint Soundness

Completes the machine-checked zero-axiom equivalence proof across ALL five stages of the
self-hosted plain-English FoldProse compiler (`SelfHostCompiler.selfHostCompilerNorm`):

1. **Stage 1 (`ev_lex_source`)**: Full multi-byte UTF-8 equivalence between `lex_source` in
   `compiler.fp` and `Lexer.lex` across every valid FoldProse source string (including
   arbitrary multi-byte UTF-8 characters inside `#` comments and `"..."` string literals,
   escapes `\n`, `\t`, `\"`, `\\`, positive `Count` literals with float rejection, `'s`,
   punctuation, and identifiers), plus `lex_ok_toks_noNul`.
2. **Stage 2 (`SelfHostParser.ev_parse_program`)** + `parseTokens_preserves_noNul`.
3. **Stage 3–4 (`SelfHostChecker.ev_check_program`)** + `checkProgram_preserves_noNul`.
4. **Stage 5 (`SelfHostBackend.ev_emit_program_bc`)**: Full multi-byte UTF-8 `.sftbc` emission.
5. **Driver (`ev_main`) & Headline Zero-Axiom Theorems**:
   - `selfHost_eval_sound`: For EVERY valid FoldProse source `src`, executing
     `selfHostCompilerNorm` on `src` produces `[encodeProgram (compileProgram checked)]`.
   - `selfHost_stage1_vm_sound`: Decoding the canonical Stage 1 bytecode string `stage1BC`
     and executing it on `SFT-VM` reproduces the exact reference Lean compiler output on
     EVERY valid FoldProse source `src`.
   - `selfHost_fixpoint_theorem` & `selfHost_fixpoint_iterated`: Instantiating `src` to
     `selfHostSource` proves inside Lean 4 with **zero axioms** (`0 propext`,
     `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`, `0 sorryAx`) that
     `compileSource selfHostSource = .ok stage1BC` AND executing decoded `stage1BC` on
     `SFT-VM` with `selfHostSource` outputs `[stage1BC]` identically (`stage1 = stage2 = ... = stage_k`).
-/

namespace SFT.Applications.FoldProse.SelfHostSoundness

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
open SFT.Applications.FoldProse.VM
open SFT.Applications.FoldProse.Compiler
open SFT.Applications.FoldProse.Soundness
open SFT.Applications.FoldProse.CodecSoundness
open SFT.Applications.FoldProse.CheckerSoundness
open SFT.Applications.FoldProse.ProseSoundness
open SFT.Applications.FoldProse.SelfHostCompiler
open SFT.Applications.FoldProse.SelfHostCore
open SFT.Applications.FoldProse.SelfHostBackend
open SFT.Applications.FoldProse.SelfHostChecker
open SFT.Applications.FoldProse.SelfHostParser

/-! ### 1. Constructive Helpers & NUL-Free Preservation Through Lexing and Checking -/

private theorem nat_sub_add_cancel_ss {a b : Nat} : a + b - a = b := by
  induction a with
  | zero => rw [Nat.zero_add]; rfl
  | succ k ih => rw [Nat.succ_add, Nat.succ_sub_succ_eq_sub]; exact ih

private theorem nat_sub_pos_of_lt_ss : ∀ {a b : Nat}, a < b → 0 < b - a
  | 0, _ + 1, _ => Nat.succ_pos _
  | a + 1, b + 1, h => by
    rw [Nat.succ_sub_succ_eq_sub]
    exact nat_sub_pos_of_lt_ss (Nat.lt_of_succ_lt_succ h)

private def peelIfElse : Nat → List Stmt → List Stmt
  | 0, ss => ss
  | k + 1, ss => peelIfElse k (stmtIfElse (nthStmt 0 ss))

private theorem countSubGuarded_add_ss (a b : Nat) (hb : 0 < b) :
    countSubGuarded ⟨a + b + 1, Nat.succ_pos _⟩ ⟨a + 1, Nat.succ_pos _⟩ = Except.ok ⟨b, hb⟩ := by
  unfold countSubGuarded
  have hgt : a + 1 < a + b + 1 := Nat.succ_lt_succ (Nat.lt_add_of_pos_right hb)
  rw [dite_eq_left hgt]
  have hsub : a + b + 1 - (a + 1) = b := by
    rw [Nat.succ_sub_succ_eq_sub]
    exact nat_sub_add_cancel_ss
  exact congrArg Except.ok (Count.mk.inj_iff.mpr hsub)

private theorem utf8Bytes_cons_pos_ss (c : Char) (cs : List Char) :
    0 < (utf8Bytes (c :: cs)).length := by
  rw [utf8Bytes_cons, list_len_append]
  have h1 : 0 < (String.utf8EncodeChar c).length := by
    unfold String.utf8EncodeChar; dsimp only
    split <;> (try split) <;> (try split) <;> exact Nat.zero_lt_succ _
  exact Nat.lt_of_lt_of_le h1 (Nat.le_add_right _ _)

private theorem allNonNul_append {a b : List Char}
    (ha : AllNonNulChars a) (hb : AllNonNulChars b) : AllNonNulChars (a ++ b) := by
  induction a with
  | nil => exact hb
  | cons x xs ih => exact ⟨ha.1, ih ha.2⟩

private theorem allNonNul_reverse {xs : List Char} (h : AllNonNulChars xs) :
    AllNonNulChars xs.reverse := by
  induction xs with
  | nil => trivial
  | cons x rest ih =>
    rw [list_reverse_cons]
    exact allNonNul_append (ih h.2) ⟨h.1, trivial⟩

private theorem toksNoNul_append {a b : List Token}
    (ha : ToksNoNul a) (hb : ToksNoNul b) : ToksNoNul (a ++ b) := by
  induction a with
  | nil => exact hb
  | cons x xs ih => exact ⟨ha.1, ih ha.2⟩

private theorem toksNoNul_reverse {ts : List Token} (h : ToksNoNul ts) :
    ToksNoNul ts.reverse := by
  induction ts with
  | nil => trivial
  | cons t rest ih =>
    rw [list_reverse_cons]
    exact toksNoNul_append (ih h.2) ⟨h.1, trivial⟩

private theorem prod_eta_ss {α β : Type} : ∀ (p : α × β), p = (p.1, p.2)
  | (_, _) => rfl

private theorem foldr_strApp_append_ss (a b : List String) :
    (a ++ b).foldr strApp "" = strApp (a.foldr strApp "") (b.foldr strApp "") := by
  induction a with
  | nil => exact (strApp_nil_left _).symm
  | cons x xs ih =>
    change strApp x ((xs ++ b).foldr strApp "") = strApp (strApp x (xs.foldr strApp "")) (b.foldr strApp "")
    rw [ih, strApp_assoc_sh]

private theorem evStmt_if_true_same_ss {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool true) io1) (ht : EvStmts env io1 tb (.next env2 io2))
    (hlen : env.length = env2.length) : EvStmt env io (.sIf c tb eb) (.next env2 io2) := by
  have h := evStmt_if_true_next (eb := eb) hc ht; rw [hlen, envTrim_same] at h; exact h

private theorem evStmt_if_false_same_ss {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool false) io1) (he : EvStmts env io1 eb (.next env2 io2))
    (hlen : env.length = env2.length) : EvStmt env io (.sIf c tb eb) (.next env2 io2) := by
  have h := evStmt_if_false_next (tb := tb) hc he; rw [hlen, envTrim_same] at h; exact h

private theorem evStmts_single_next_ss {env io st env1 io1}
    (h : EvStmt env io st (.next env1 io1)) : EvStmts env io [st] (.next env1 io1) :=
  evStmts_cons_next h (evStmts_nil env1 io1)

private theorem evStmt_if_true_drop1_ss {env io c tb eb io1 a envOut io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.next (a :: envOut) io2))
    (hlen : envOut.length = env.length) :
    EvStmt env io (.sIf c tb eb) (.next envOut io2) := by
  have h := evStmt_if_true_next (eb := eb) hc ht
  rw [← hlen, envTrim_cons] at h; exact h

private theorem evStmts_single_if_true_drop1_ss {env io c tb eb io1 a envOut io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.next (a :: envOut) io2))
    (hlen : envOut.length = env.length) :
    EvStmts env io [.sIf c tb eb] (.next envOut io2) :=
  evStmts_single_next_ss (evStmt_if_true_drop1_ss hc ht hlen)

private theorem evStmts_single_if_true_drop2_ss {env io c tb eb io1 a b envOut io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.next (a :: b :: envOut) io2))
    (hlen : envOut.length = env.length) :
    EvStmts env io [.sIf c tb eb] (.next envOut io2) := by
  have h := evStmt_if_true_next (eb := eb) hc ht
  rw [← hlen] at h
  change EvStmt env io _ (.next (envTrim envOut.length ([a, b] ++ envOut)) io2) at h
  rw [envTrim_prefix [a, b] envOut] at h
  exact evStmts_single_next_ss h

private theorem evStmts_single_if_true_drop4_ss {env io c tb eb io1 a b d f envOut io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.next (a :: b :: d :: f :: envOut) io2))
    (hlen : envOut.length = env.length) :
    EvStmts env io [.sIf c tb eb] (.next envOut io2) := by
  have h := evStmt_if_true_next (eb := eb) hc ht
  rw [← hlen] at h
  change EvStmt env io _ (.next (envTrim envOut.length ([a, b, d, f] ++ envOut)) io2) at h
  rw [envTrim_prefix [a, b, d, f] envOut] at h
  exact evStmts_single_next_ss h

private theorem list_reverse_reverse_ss {α : Type} (xs : List α) : xs.reverse.reverse = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => rw [list_reverse_cons, list_reverse_append, ih]; rfl

private theorem nat_beq_eq_ss : ∀ (a b : Nat), Nat.beq a b = true → a = b
  | 0, 0, _ => rfl
  | 0, _ + 1, h => by cases h
  | _ + 1, 0, h => by cases h
  | a + 1, b + 1, h => congrArg Nat.succ (nat_beq_eq_ss a b h)

private theorem nat_beq_false_ss {a b : Nat} (h : a ≠ b) : (a == b) = false := by
  cases hq : (a == b) with
  | false => rfl
  | true => exact False.elim (h (nat_beq_eq_ss a b hq))

private theorem takeDigitChars_cons_ss (c : Char) (cs : List Char) :
    takeDigitChars (c :: cs) =
      (if isDigitChar c = true then let res := takeDigitChars cs; (c :: res.1, res.2) else ([], c :: cs)) := rfl

private theorem takeWordChars_nil_ss : takeWordChars [] = ([], []) := rfl

private theorem takeWordChars_cons_ss (c : Char) (cs : List Char) :
    takeWordChars (c :: cs) =
      (if isIdentContChar c = true then let res := takeWordChars cs; (c :: res.1, res.2) else ([], c :: cs)) := rfl

private theorem extractTextVals_map : ∀ (ss : List String),
    extractTextVals (ss.map SFTVal.vText) = Except.ok ss
  | [] => rfl
  | s :: rest => by
    change (match extractTextVals (rest.map SFTVal.vText) with
      | Except.error e => Except.error e
      | Except.ok r => Except.ok (s :: r)) = Except.ok (s :: rest)
    rw [extractTextVals_map rest]

private theorem lexStringAux_ok_noNul (fuel : Nat) :
    ∀ (cs acc : List Char) (s : String) (after : List Char),
      AllNonNulChars acc →
      lexStringAux fuel cs acc = Except.ok (s, after) →
      AllNonNulChars (SFT.Host.Text.chars s) := by
  induction fuel with
  | zero => intro _ _ _ _ _ h; cases h
  | succ f ih =>
    intro cs acc s after hacc h
    cases cs with
    | nil => cases h
    | cons c rest =>
      change (if (c.toNat == 0) = true then Except.error _
        else if (c.toNat == 34) = true then Except.ok (String.ofList acc.reverse, rest)
        else if (c.toNat == 92) = true then
          match rest with
          | [] => Except.error _
          | esc :: after0 =>
            if (esc.toNat == 110) = true then lexStringAux f after0 (Char.ofNat 10 :: acc)
            else if (esc.toNat == 116) = true then lexStringAux f after0 (Char.ofNat 9 :: acc)
            else if (esc.toNat == 34) = true then lexStringAux f after0 (Char.ofNat 34 :: acc)
            else if (esc.toNat == 92) = true then lexStringAux f after0 (Char.ofNat 92 :: acc)
            else Except.error _
        else lexStringAux f rest (c :: acc)) = Except.ok (s, after) at h
      apply bool_cases_sh (c.toNat == 0)
      · intro h0; rw [h0, ite_true_sh] at h; cases h
      · intro hn0; rw [hn0, ite_false_sh] at h
        have hcne0 : c.toNat ≠ 0 := by
          intro hz; rw [hz] at hn0; exact Bool.noConfusion hn0
        apply bool_cases_sh (c.toNat == 34)
        · intro h34; rw [h34, ite_true_sh] at h; cases h
          rw [chars_ofList_any]; exact allNonNul_reverse hacc
        · intro hn34; rw [hn34, ite_false_sh] at h
          apply bool_cases_sh (c.toNat == 92)
          · intro h92; rw [h92, ite_true_sh] at h
            cases rest with
            | nil => cases h
            | cons esc after0 =>
              (try dsimp only at h)
              apply bool_cases_sh (esc.toNat == 110)
              · intro he; rw [he, ite_true_sh] at h; exact ih after0 (Char.ofNat 10 :: acc) s after ⟨by decide, hacc⟩ h
              · intro he; rw [he, ite_false_sh] at h
                apply bool_cases_sh (esc.toNat == 116)
                · intro he2; rw [he2, ite_true_sh] at h; exact ih after0 (Char.ofNat 9 :: acc) s after ⟨by decide, hacc⟩ h
                · intro he2; rw [he2, ite_false_sh] at h
                  apply bool_cases_sh (esc.toNat == 34)
                  · intro he3; rw [he3, ite_true_sh] at h; exact ih after0 (Char.ofNat 34 :: acc) s after ⟨by decide, hacc⟩ h
                  · intro he3; rw [he3, ite_false_sh] at h
                    apply bool_cases_sh (esc.toNat == 92)
                    · intro he4; rw [he4, ite_true_sh] at h; exact ih after0 (Char.ofNat 92 :: acc) s after ⟨by decide, hacc⟩ h
                    · intro he4; rw [he4, ite_false_sh] at h; cases h
          · intro hn92; rw [hn92, ite_false_sh] at h
            exact ih rest (c :: acc) s after ⟨hcne0, hacc⟩ h

private theorem lexCharsAux_ok_toksNoNul (fuel : Nat) :
    ∀ (cs : List Char) (acc ts : List Token),
      ToksNoNul acc →
      lexCharsAux fuel cs acc = Except.ok ts →
      ToksNoNul ts := by
  induction fuel with
  | zero =>
    intro cs acc ts hacc h
    cases cs with
    | nil => cases h; exact toksNoNul_reverse hacc
    | cons _ _ => cases h
  | succ f ih =>
    intro cs acc ts hacc h
    cases cs with
    | nil => cases h; exact toksNoNul_reverse hacc
    | cons c rest =>
      rw [lexCharsAux_cons_step] at h
      apply bool_cases_sh (c.toNat == 0); · intro h0; rw [h0, ite_true_sh] at h; cases h
      intro hn0; rw [hn0, ite_false_sh] at h
      apply bool_cases_sh (isSpaceChar c); · intro hs; rw [hs, ite_true_sh] at h; exact ih rest acc ts hacc h
      intro hns; rw [hns, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 35)
      · intro hc; rw [hc, ite_true_sh] at h
        cases hsk : skipLineComment rest with | error _ => rw [hsk] at h; cases h | ok after => rw [hsk] at h; exact ih after acc ts hacc h
      intro hnc; rw [hnc, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 45); · intro hm; rw [hm, ite_true_sh] at h; cases h
      intro hnm; rw [hnm, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 46); · intro hd; rw [hd, ite_true_sh] at h; exact ih rest (.tDot :: acc) ts ⟨trivial, hacc⟩ h
      intro hnd; rw [hnd, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 44); · intro hc; rw [hc, ite_true_sh] at h; exact ih rest (.tComma :: acc) ts ⟨trivial, hacc⟩ h
      intro hnc2; rw [hnc2, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 40); · intro hl; rw [hl, ite_true_sh] at h; exact ih rest (.tLParen :: acc) ts ⟨trivial, hacc⟩ h
      intro hnl; rw [hnl, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 41); · intro hr; rw [hr, ite_true_sh] at h; exact ih rest (.tRParen :: acc) ts ⟨trivial, hacc⟩ h
      intro hnr; rw [hnr, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 39)
      · intro ha; rw [ha, ite_true_sh] at h
        cases rest with | nil => cases h | cons sc after =>
          (try dsimp only at h)
          apply bool_cases_sh (sc.toNat == 115)
          · intro h115; rw [h115, ite_true_sh] at h; exact ih after (.tAposS :: acc) ts ⟨trivial, hacc⟩ h
          · intro h115; rw [h115, ite_false_sh] at h; cases h
      intro hna; rw [hna, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 34)
      · intro hq; rw [hq, ite_true_sh] at h
        cases hs : lexStringAux (rest.length + 1) rest [] with | error _ => rw [hs] at h; cases h | ok p =>
          rw [hs, prod_eta_ss p] at h; (try dsimp only at h)
          exact ih p.2 (.tText p.1 :: acc) ts ⟨lexStringAux_ok_noNul _ _ [] p.1 p.2 trivial hs, hacc⟩ h
      intro hnq; rw [hnq, ite_false_sh] at h
      apply bool_cases_sh (isDigitChar c)
      · intro hdg; rw [hdg, ite_true_sh] at h
        apply bool_cases_sh (c.toNat == 48); · intro h48; rw [h48, ite_true_sh] at h; cases h
        intro hn48; rw [hn48, ite_false_sh] at h; (try dsimp only at h)
        cases hrem : (takeDigitChars (c :: rest)).2 with
        | nil =>
          rw [hrem] at h; (try dsimp only at h)
          cases hmc : mkCount? (digitsToNat (takeDigitChars (c :: rest)).1 0) with
          | none => rw [hmc] at h; cases h
          | some cnt => rw [hmc] at h; (try dsimp only at h); rw [← hrem] at h; exact ih _ (.tCount cnt :: acc) ts ⟨trivial, hacc⟩ h
        | cons nextCh afterDot =>
          rw [hrem] at h; (try dsimp only at h)
          apply bool_cases_sh (nextCh.toNat == 46)
          · intro h46; rw [h46, ite_true_sh] at h
            cases afterDot with
            | nil =>
              (try dsimp only at h)
              cases hmc : mkCount? (digitsToNat (takeDigitChars (c :: rest)).1 0) with
              | none => rw [hmc] at h; cases h
              | some cnt => rw [hmc] at h; (try dsimp only at h); rw [← hrem] at h; exact ih _ (.tCount cnt :: acc) ts ⟨trivial, hacc⟩ h
            | cons d2 afterD2 =>
              (try dsimp only at h)
              apply bool_cases_sh (isDigitChar d2)
              · intro hd2; rw [hd2, ite_true_sh] at h; cases h
              · intro hnd2; rw [hnd2, ite_false_sh] at h
                cases hmc : mkCount? (digitsToNat (takeDigitChars (c :: rest)).1 0) with
                | none => rw [hmc] at h; cases h
                | some cnt => rw [hmc] at h; (try dsimp only at h); rw [← hrem] at h; exact ih _ (.tCount cnt :: acc) ts ⟨trivial, hacc⟩ h
          · intro hn46; rw [hn46, ite_false_sh] at h
            cases hmc : mkCount? (digitsToNat (takeDigitChars (c :: rest)).1 0) with
            | none => rw [hmc] at h; cases h
            | some cnt => rw [hmc] at h; (try dsimp only at h); rw [← hrem] at h; exact ih _ (.tCount cnt :: acc) ts ⟨trivial, hacc⟩ h
      intro hndg; rw [hndg, ite_false_sh] at h
      apply bool_cases_sh (isAlphaChar c)
      · intro hal; rw [hal, ite_true_sh] at h; (try dsimp only at h)
        exact ih _ (.tWord (String.ofList (takeWordChars (c :: rest)).1) :: acc) ts ⟨trivial, hacc⟩ h
      · intro hnal; rw [hnal, ite_false_sh] at h; cases h

theorem lex_ok_toks_noNul (src : String) (ts : List Token) (h : Lexer.lex src = Except.ok ts) :
    ToksNoNul ts :=
  lexCharsAux_ok_toksNoNul _ _ [] ts trivial h

mutual
  private theorem resolveExpr_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (e e' : Expr), ExprNoNul e → resolveExpr recs chs e = Except.ok e' → ExprNoNul e'
    | .eCount _, _, _, h => by cases h; trivial
    | .ePart _, _, _, h => by cases h; trivial
    | .eRatio _, _, _, h => by cases h; trivial
    | .eEmptyOne, _, _, h => by cases h; trivial
    | .eBool _, _, _, h => by cases h; trivial
    | .eText _, _, hnn, h => by cases h; exact hnn
    | .eEmptyList ty, _, _, h => by
      change (match resolveType recs chs ty with | Except.error e => Except.error e | Except.ok t' => Except.ok (Expr.eEmptyList t')) = _ at h
      cases ht : resolveType recs chs ty with | error _ => rw [ht] at h; cases h | ok t' => rw [ht] at h; cases h; trivial
    | .eVar _, _, _, h => by cases h; trivial
    | .eReadLine, _, _, h => by cases h; trivial
    | .eReadSource, _, _, h => by cases h; trivial
    | .eUn op a, _, hnn, h => by
      change (match resolveExpr recs chs a with | Except.error e => Except.error e | Except.ok a' => Except.ok (Expr.eUn op a')) = _ at h
      cases ha : resolveExpr recs chs a with | error _ => rw [ha] at h; cases h | ok a' => rw [ha] at h; cases h; exact resolveExpr_preserves_noNul recs chs a a' hnn ha
    | .eBin op l r, _, hnn, h => by
      change (match resolveExpr recs chs l with | Except.error e => Except.error e | Except.ok l' => match resolveExpr recs chs r with | Except.error e => Except.error e | Except.ok r' => Except.ok (Expr.eBin op l' r')) = _ at h
      cases hl : resolveExpr recs chs l with | error _ => rw [hl] at h; cases h | ok l' =>
        rw [hl] at h; cases hr : resolveExpr recs chs r with | error _ => rw [hr] at h; cases h | ok r' =>
          rw [hr] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs l l' hnn.1 hl, resolveExpr_preserves_noNul recs chs r r' hnn.2 hr⟩
    | .eListSet x p v, _, hnn, h => by
      change (match resolveExpr recs chs x with | Except.error e => Except.error e | Except.ok x' => match resolveExpr recs chs p with | Except.error e => Except.error e | Except.ok p' => match resolveExpr recs chs v with | Except.error e => Except.error e | Except.ok v' => Except.ok (Expr.eListSet x' p' v')) = _ at h
      cases hx : resolveExpr recs chs x with | error _ => rw [hx] at h; cases h | ok x' =>
        rw [hx] at h; cases hp : resolveExpr recs chs p with | error _ => rw [hp] at h; cases h | ok p' =>
          rw [hp] at h; cases hv : resolveExpr recs chs v with | error _ => rw [hv] at h; cases h | ok v' =>
            rw [hv] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs x x' hnn.1 hx, resolveExpr_preserves_noNul recs chs p p' hnn.2.1 hp, resolveExpr_preserves_noNul recs chs v v' hnn.2.2 hv⟩
    | .eTextSlice t s l, _, hnn, h => by
      change (match resolveExpr recs chs t with | Except.error e => Except.error e | Except.ok t' => match resolveExpr recs chs s with | Except.error e => Except.error e | Except.ok s' => match resolveExpr recs chs l with | Except.error e => Except.error e | Except.ok l' => Except.ok (Expr.eTextSlice t' s' l')) = _ at h
      cases ht : resolveExpr recs chs t with | error _ => rw [ht] at h; cases h | ok t' =>
        rw [ht] at h; cases hs : resolveExpr recs chs s with | error _ => rw [hs] at h; cases h | ok s' =>
          rw [hs] at h; cases hl : resolveExpr recs chs l with | error _ => rw [hl] at h; cases h | ok l' =>
            rw [hl] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs t t' hnn.1 ht, resolveExpr_preserves_noNul recs chs s s' hnn.2.1 hs, resolveExpr_preserves_noNul recs chs l l' hnn.2.2 hl⟩
    | .eRecord rn fs, _, hnn, h => by
      change (match resolveFieldExprs recs chs fs with | Except.error e => Except.error e | Except.ok fs' => Except.ok (Expr.eRecord rn fs')) = _ at h
      cases hf : resolveFieldExprs recs chs fs with | error _ => rw [hf] at h; cases h | ok fs' => rw [hf] at h; cases h; exact resolveFieldExprs_preserves_noNul recs chs fs fs' hnn hf
    | .eField tg fn, _, hnn, h => by
      change (match resolveExpr recs chs tg with | Except.error e => Except.error e | Except.ok tg' => Except.ok (Expr.eField tg' fn)) = _ at h
      cases ht : resolveExpr recs chs tg with | error _ => rw [ht] at h; cases h | ok tg' => rw [ht] at h; cases h; exact resolveExpr_preserves_noNul recs chs tg tg' hnn ht
    | .eChoice cn vn args, _, hnn, h => by
      change (match resolveExprList recs chs args with | Except.error e => Except.error e | Except.ok args' => Except.ok (Expr.eChoice cn vn args')) = _ at h
      cases ha : resolveExprList recs chs args with | error _ => rw [ha] at h; cases h | ok args' => rw [ha] at h; cases h; exact resolveExprList_preserves_noNul recs chs args args' hnn ha
    | .eCall fn args, _, hnn, h => by
      change (match resolveExprList recs chs args with | Except.error e => Except.error e | Except.ok args' => Except.ok (Expr.eCall fn args')) = _ at h
      cases ha : resolveExprList recs chs args with | error _ => rw [ha] at h; cases h | ok args' => rw [ha] at h; cases h; exact resolveExprList_preserves_noNul recs chs args args' hnn ha

  private theorem resolveFieldExprs_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (fs fs' : List (String × Expr)), FieldExprsNoNul fs → resolveFieldExprs recs chs fs = Except.ok fs' → FieldExprsNoNul fs'
    | [], _, _, h => by cases h; trivial
    | (k, e) :: rest, _, hnn, h => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => match resolveFieldExprs recs chs rest with | Except.error err => Except.error err | Except.ok rest' => Except.ok ((k, e') :: rest')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' =>
        rw [he] at h; cases hr : resolveFieldExprs recs chs rest with | error _ => rw [hr] at h; cases h | ok rest' =>
          rw [hr] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs e e' hnn.1 he, resolveFieldExprs_preserves_noNul recs chs rest rest' hnn.2 hr⟩

  private theorem resolveExprList_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (es es' : List Expr), ExprListNoNul es → resolveExprList recs chs es = Except.ok es' → ExprListNoNul es'
    | [], _, _, h => by cases h; trivial
    | e :: rest, _, hnn, h => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => match resolveExprList recs chs rest with | Except.error err => Except.error err | Except.ok rest' => Except.ok (e' :: rest')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' =>
        rw [he] at h; cases hr : resolveExprList recs chs rest with | error _ => rw [hr] at h; cases h | ok rest' =>
          rw [hr] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs e e' hnn.1 he, resolveExprList_preserves_noNul recs chs rest rest' hnn.2 hr⟩
end

mutual
  private theorem resolveStmt_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (s s' : Stmt), StmtNoNul s → resolveStmt recs chs s = Except.ok s' → StmtNoNul s'
    | .sLet v e, _, hnn, h => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sLet v e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' hnn he
    | .sSet v e, _, hnn, h => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sSet v e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' hnn he
    | .sSay e, _, hnn, h => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sSay e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' hnn he
    | .sReturn e, _, hnn, h => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sReturn e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' hnn he
    | .sIf c tb eb, _, hnn, h => by
      change (match resolveExpr recs chs c with | Except.error err => Except.error err | Except.ok c' => match resolveStmts recs chs tb with | Except.error err => Except.error err | Except.ok tb' => match resolveStmts recs chs eb with | Except.error err => Except.error err | Except.ok eb' => Except.ok (Stmt.sIf c' tb' eb')) = _ at h
      cases hc : resolveExpr recs chs c with | error _ => rw [hc] at h; cases h | ok c' =>
        rw [hc] at h; cases htb : resolveStmts recs chs tb with | error _ => rw [htb] at h; cases h | ok tb' =>
          rw [htb] at h; cases heb : resolveStmts recs chs eb with | error _ => rw [heb] at h; cases h | ok eb' =>
            rw [heb] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs c c' hnn.1 hc, resolveStmts_preserves_noNul recs chs tb tb' hnn.2.1 htb, resolveStmts_preserves_noNul recs chs eb eb' hnn.2.2 heb⟩
    | .sWhile c b, _, hnn, h => by
      change (match resolveExpr recs chs c with | Except.error err => Except.error err | Except.ok c' => match resolveStmts recs chs b with | Except.error err => Except.error err | Except.ok b' => Except.ok (Stmt.sWhile c' b')) = _ at h
      cases hc : resolveExpr recs chs c with | error _ => rw [hc] at h; cases h | ok c' =>
        rw [hc] at h; cases hb : resolveStmts recs chs b with | error _ => rw [hb] at h; cases h | ok b' =>
          rw [hb] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs c c' hnn.1 hc, resolveStmts_preserves_noNul recs chs b b' hnn.2 hb⟩
    | .sCheck sc arms, _, hnn, h => by
      change (match resolveExpr recs chs sc with | Except.error err => Except.error err | Except.ok sc' => match resolveCheckArms recs chs arms with | Except.error err => Except.error err | Except.ok arms' => Except.ok (Stmt.sCheck sc' arms')) = _ at h
      cases hsc : resolveExpr recs chs sc with | error _ => rw [hsc] at h; cases h | ok sc' =>
        rw [hsc] at h; cases ha : resolveCheckArms recs chs arms with | error _ => rw [ha] at h; cases h | ok arms' =>
          rw [ha] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs sc sc' hnn.1 hsc, resolveCheckArms_preserves_noNul recs chs arms arms' hnn.2 ha⟩

  private theorem resolveStmts_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (ss ss' : List Stmt), StmtsNoNul ss → resolveStmts recs chs ss = Except.ok ss' → StmtsNoNul ss'
    | [], _, _, h => by cases h; trivial
    | s :: rest, _, hnn, h => by
      change (match resolveStmt recs chs s with | Except.error err => Except.error err | Except.ok s' => match resolveStmts recs chs rest with | Except.error err => Except.error err | Except.ok rest' => Except.ok (s' :: rest')) = _ at h
      cases hs : resolveStmt recs chs s with | error _ => rw [hs] at h; cases h | ok s' =>
        rw [hs] at h; cases hr : resolveStmts recs chs rest with | error _ => rw [hr] at h; cases h | ok rest' =>
          rw [hr] at h; cases h; exact ⟨resolveStmt_preserves_noNul recs chs s s' hnn.1 hs, resolveStmts_preserves_noNul recs chs rest rest' hnn.2 hr⟩

  private theorem resolveCheckArms_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (arms arms' : List (String × List String × List Stmt)),
        CheckArmsNoNul arms → resolveCheckArms recs chs arms = Except.ok arms' → CheckArmsNoNul arms'
    | [], _, _, h => by cases h; trivial
    | (vn, bs, bd) :: rest, _, hnn, h => by
      change (match resolveStmts recs chs bd with | Except.error err => Except.error err | Except.ok bd' => match resolveCheckArms recs chs rest with | Except.error err => Except.error err | Except.ok rest' => Except.ok ((vn, bs, bd') :: rest')) = _ at h
      cases hb : resolveStmts recs chs bd with | error _ => rw [hb] at h; cases h | ok bd' =>
        rw [hb] at h; cases hr : resolveCheckArms recs chs rest with | error _ => rw [hr] at h; cases h | ok rest' =>
          rw [hr] at h; cases h; exact ⟨resolveStmts_preserves_noNul recs chs bd bd' hnn.1 hb, resolveCheckArms_preserves_noNul recs chs rest rest' hnn.2 hr⟩
end

private theorem resolveFnDefs_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
    ∀ (fns fns' : List FnDef), FnsNoNul fns → resolveFnDefs recs chs fns = Except.ok fns' → FnsNoNul fns'
  | [], _, _, h => by cases h; trivial
  | f :: rest, _, hnn, h => by
    change (match resolveFnDef recs chs f with | Except.error err => Except.error err | Except.ok f' => match resolveFnDefs recs chs rest with | Except.error err => Except.error err | Except.ok rest' => Except.ok (f' :: rest')) = _ at h
    cases hf : resolveFnDef recs chs f with
    | error _ => rw [hf] at h; cases h
    | ok f' =>
      rw [hf] at h
      cases hr : resolveFnDefs recs chs rest with
      | error _ => rw [hr] at h; cases h
      | ok rest' =>
        rw [hr] at h; cases h
        unfold resolveFnDef at hf
        cases hu : checkUniqueNames "parameter" (f.params.map Prod.fst) [] with
        | error _ => rw [hu] at hf; cases hf
        | ok u =>
          cases u; rw [hu] at hf; (try dsimp only at hf)
          cases hp : resolveTypedPairs recs chs f.params with
          | error _ => rw [hp] at hf; cases hf
          | ok ps' =>
            rw [hp] at hf; (try dsimp only at hf)
            cases hrt : resolveType recs chs f.retType with
            | error _ => rw [hrt] at hf; cases hf
            | ok rt' =>
              rw [hrt] at hf; (try dsimp only at hf)
              cases hbd : resolveStmts recs chs f.body with
              | error _ => rw [hbd] at hf; cases hf
              | ok bd' =>
                rw [hbd] at hf; cases hf
                exact ⟨resolveStmts_preserves_noNul recs chs f.body bd' hnn.1 hbd,
                       resolveFnDefs_preserves_noNul recs chs rest rest' hnn.2 hr⟩

theorem checkProgram_preserves_noNul (p p' : Program)
    (hnn : ProgNoNul p) (h : checkProgram p = Except.ok p') : ProgNoNul p' := by
  unfold checkProgram at h
  cases hn : normalizeProgram p with
  | error _ => rw [hn] at h; cases h
  | ok p2 =>
    rw [hn] at h; (try dsimp only at h)
    have hp2 : ProgNoNul p2 := by
      unfold normalizeProgram at hn; dsimp only at hn
      cases h1 : checkUniqueNames "record" (p.records.map RecordDef.name) [] with | error _ => rw [h1] at hn; cases hn | ok u1 =>
        cases u1; rw [h1] at hn; (try dsimp only at hn)
        cases h2 : checkUniqueNames "choice" (p.choices.map ChoiceDef.name) [] with | error _ => rw [h2] at hn; cases hn | ok u2 =>
          cases u2; rw [h2] at hn; (try dsimp only at hn)
          cases h3 : checkDisjointNames (p.records.map RecordDef.name) (p.choices.map ChoiceDef.name) with | error _ => rw [h3] at hn; cases hn | ok u3 =>
            cases u3; rw [h3] at hn; (try dsimp only at hn)
            cases h4 : checkUniqueNames "function" (p.functions.map FnDef.name) [] with | error _ => rw [h4] at hn; cases hn | ok u4 =>
              cases u4; rw [h4] at hn; (try dsimp only at hn)
              cases h5 : resolveRecordDefs p.records p.choices p.records with | error _ => rw [h5] at hn; cases hn | ok rs' =>
                rw [h5] at hn; (try dsimp only at hn)
                cases h6 : resolveChoiceDefs rs' p.choices p.choices with | error _ => rw [h6] at hn; cases hn | ok cs' =>
                  rw [h6] at hn; (try dsimp only at hn)
                  cases h7 : resolveFnDefs rs' cs' p.functions with | error _ => rw [h7] at hn; cases hn | ok fs' =>
                    rw [h7] at hn; cases hn
                    exact resolveFnDefs_preserves_noNul rs' cs' p.functions fs' hnn h7
    cases hmlk : lookupFnSig (programFnSigs p2) "main" with
    | none => rw [hmlk] at h; cases h
    | some msig =>
      rw [hmlk] at h; (try dsimp only at h)
      cases hmp : msig.params with
      | cons _ _ => rw [hmp] at h; cases h
      | nil =>
        rw [hmp] at h; (try dsimp only at h)
        cases hcf : checkFnDefs p2.records p2.choices (programFnSigs p2) p2.functions with
        | error _ => rw [hcf] at h; cases h
        | ok u => cases u; rw [hcf] at h; cases h; exact hp2

/-! ### 2. Stage 1 Byte Classifiers (`is_space_byte` .. `is_word_byte`) -/

private def isSpaceNat (n : Nat) : Bool :=
  (n == 32) || (n == 9) || (n == 10) || (n == 13)

private def isDigitNat (n : Nat) : Bool :=
  decide (48 ≤ n) && decide (n ≤ 57)

private def isAlphaNat (n : Nat) : Bool :=
  (decide (65 ≤ n) && decide (n ≤ 90)) || (decide (97 ≤ n) && decide (n ≤ 122)) || (n == 95)

private def isWordNat (n : Nat) : Bool :=
  isAlphaNat n || isDigitNat n

private theorem isSpaceChar_eq_nat (c : Char) : isSpaceChar c = isSpaceNat c.toNat := rfl
private theorem isDigitChar_eq_nat (c : Char) : isDigitChar c = isDigitNat c.toNat := rfl
private theorem isAlphaChar_eq_nat (c : Char) : isAlphaChar c = isAlphaNat c.toNat := rfl
private theorem isIdentContChar_eq_nat (c : Char) : isIdentContChar c = isWordNat c.toNat := rfl

private theorem isDigitNat_ge128 {n : Nat} (h : 128 ≤ n) : isDigitNat n = false := by
  unfold isDigitNat
  have hnot : ¬ (n ≤ 57) := Nat.not_le_of_gt (Nat.lt_of_lt_of_le (by decide : 57 < 128) h)
  rw [decide_eq_false hnot]; cases decide (48 ≤ n) <;> rfl

private theorem isAlphaNat_ge128 {n : Nat} (h : 128 ≤ n) : isAlphaNat n = false := by
  unfold isAlphaNat
  have h1 : ¬ (n ≤ 90) := Nat.not_le_of_gt (Nat.lt_of_lt_of_le (by decide : 90 < 128) h)
  have h2 : ¬ (n ≤ 122) := Nat.not_le_of_gt (Nat.lt_of_lt_of_le (by decide : 122 < 128) h)
  have h3 : n ≠ 95 := fun heq => by rw [heq] at h; exact Nat.not_lt_of_ge h (by decide)
  rw [decide_eq_false h1, decide_eq_false h2, nat_beq_false_ss h3]
  cases decide (65 ≤ n) <;> cases decide (97 ≤ n) <;> rfl

private theorem isWordNat_ge128 {n : Nat} (h : 128 ≤ n) : isWordNat n = false := by
  unfold isWordNat; rw [isAlphaNat_ge128 h, isDigitNat_ge128 h]; rfl

private theorem isSpaceChar_ascii {c : Char} (h : isSpaceChar c = true) : c.toNat ≤ 127 := by
  unfold isSpaceChar at h; dsimp only at h
  cases h1 : (c.toNat == 32) with
  | true => have he := of_decide_eq_true h1; rw [he]; decide
  | false =>
    rw [h1] at h; cases h2 : (c.toNat == 9) with
    | true => have he := of_decide_eq_true h2; rw [he]; decide
    | false =>
      rw [h2] at h; cases h3 : (c.toNat == 10) with
      | true => have he := of_decide_eq_true h3; rw [he]; decide
      | false =>
        rw [h3] at h; cases h4 : (c.toNat == 13) with
        | true => have he := of_decide_eq_true h4; rw [he]; decide
        | false => rw [h4] at h; cases h

private theorem isDigitChar_ascii {c : Char} (h : isDigitChar c = true) : c.toNat ≤ 127 := by
  unfold isDigitChar at h; dsimp only at h
  cases h2 : decide (c.toNat ≤ 57) with
  | false => rw [h2] at h; cases h1 : decide (48 ≤ c.toNat) with | true => rw [h1] at h; cases h | false => rw [h1] at h; cases h
  | true => exact Nat.le_trans (of_decide_eq_true h2) (by decide)

private theorem isDigitChar_bounds {c : Char} (h : isDigitChar c = true) :
    48 ≤ c.toNat ∧ c.toNat ≤ 57 := by
  unfold isDigitChar at h; dsimp only at h
  cases h1 : decide (48 ≤ c.toNat) with
  | false => rw [h1] at h; cases h
  | true =>
    rw [h1] at h
    cases h2 : decide (c.toNat ≤ 57) with
    | false => rw [h2] at h; cases h
    | true => exact ⟨of_decide_eq_true h1, of_decide_eq_true h2⟩

private theorem isAlphaChar_ascii {c : Char} (h : isAlphaChar c = true) : c.toNat ≤ 127 := by
  unfold isAlphaChar at h; dsimp only at h
  cases h1 : (decide (65 ≤ c.toNat) && decide (c.toNat ≤ 90)) with
  | true =>
    cases h1b : decide (c.toNat ≤ 90) with
    | true => exact Nat.le_trans (of_decide_eq_true h1b) (by decide)
    | false => rw [h1b] at h1; cases h1a : decide (65 ≤ c.toNat) with | true => rw [h1a] at h1; cases h1 | false => rw [h1a] at h1; cases h1
  | false =>
    rw [h1] at h
    cases h2 : (decide (97 ≤ c.toNat) && decide (c.toNat ≤ 122)) with
    | true =>
      cases h2b : decide (c.toNat ≤ 122) with
      | true => exact Nat.le_trans (of_decide_eq_true h2b) (by decide)
      | false => rw [h2b] at h2; cases h2a : decide (97 ≤ c.toNat) with | true => rw [h2a] at h2; cases h2 | false => rw [h2a] at h2; cases h2
    | false =>
      rw [h2] at h
      cases h3 : (c.toNat == 95) with
      | true => have he := of_decide_eq_true h3; rw [he]; decide
      | false => rw [h3] at h; cases h

private theorem isIdentContChar_ascii {c : Char} (h : isIdentContChar c = true) : c.toNat ≤ 127 := by
  unfold isIdentContChar at h
  cases ha : isAlphaChar c with
  | true => exact isAlphaChar_ascii ha
  | false => rw [ha] at h; exact isDigitChar_ascii h

private theorem firstByte_of_nonNul_char (c : Char) (hnn : c.toNat ≠ 0) :
    ∃ (b0 : UInt8) (restB : List UInt8),
      String.utf8EncodeChar c = b0 :: restB ∧
      0 < b0.toNat ∧
      (c.toNat ≤ 127 → b0.toNat = c.toNat ∧ restB = []) ∧
      (¬ (c.toNat ≤ 127) → 128 ≤ b0.toNat) := by
  cases hlt : decide (c.toNat ≤ 127) with
  | true =>
    have hle : c.toNat ≤ 127 := of_decide_eq_true hlt
    have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii c hle
    refine ⟨UInt8.ofNat c.toNat, [], henc, ?_, ?_, ?_⟩
    · rw [hbnat]; exact Nat.pos_of_ne_zero hnn
    · intro _; exact ⟨hbnat, rfl⟩
    · intro hnot; exact False.elim (hnot hle)
  | false =>
    have hnot : ¬ (c.toNat ≤ 127) := of_decide_eq_false hlt
    cases henc : String.utf8EncodeChar c with
    | nil =>
      have hpos : 0 < (String.utf8EncodeChar c).length := by
        unfold String.utf8EncodeChar; dsimp only
        split <;> (try split) <;> (try split) <;> exact Nat.zero_lt_succ _
      rw [henc] at hpos; exact False.elim (Nat.lt_irrefl 0 hpos)
    | cons b0 restB =>
      have hge : 128 ≤ b0.toNat := utf8EncodeChar_nonAscii_ge128 c hnot b0 (by rw [henc]; exact List.Mem.head restB)
      refine ⟨b0, restB, rfl, Nat.lt_of_lt_of_le (by decide : 0 < 128) hge, ?_, ?_⟩
      · intro hle; exact False.elim (hnot hle)
      · intro _; exact hge

private theorem ev_is_space_byte (b : Count) :
    EvPureCall "is_space_byte" [.vCount b] (.vBool (isSpaceNat b.val)) := fun _ =>
  evCall_of_body lkFn_is_space_byte rfl (evStmts_pure rfl)

private theorem ev_is_digit_byte (b : Count) :
    EvPureCall "is_digit_byte" [.vCount b] (.vBool (isDigitNat b.val)) := fun _ =>
  evCall_of_body lkFn_is_digit_byte rfl (evStmts_pure rfl)

private theorem ev_is_alpha_byte (b : Count) :
    EvPureCall "is_alpha_byte" [.vCount b] (.vBool (isAlphaNat b.val)) := fun _ =>
  evCall_of_body lkFn_is_alpha_byte rfl (evStmts_pure rfl)

private theorem ev_is_word_byte (b : Count) :
    EvPureCall "is_word_byte" [.vCount b] (.vBool (isWordNat b.val)) := fun io =>
  evCall_of_body lkFn_is_word_byte rfl
    (evStmts_cons_ret (evStmt_ret (evExpr_bin
      (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_is_alpha_byte b io))
      (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_is_digit_byte b io))
      rfl)))

/-! ### 3. Stage 1 `lex_source` Inner Loops & Full Multi-Byte UTF-8 Equivalence -/

private def lexEnv (src : String) (pos : Nat) (acc : List Token) : Env :=
  [("acc", encToks acc), ("pos", .vCount ⟨pos + 1, Nat.succ_pos _⟩), ("src", .vText src)]

private def lexLoopCond : Expr :=
  .eBin .bTextHas (.eVar "src") (.eVar "pos")

private def lexLoopBody : List Stmt :=
  stmtWhileBody (nthStmt 2 fn_lex_source.body)

private def cmtLoopCond : Expr :=
  .eBin .bAnd (.eVar "in_cmt") (.eBin .bTextHas (.eVar "src") (.eVar "pos"))

private def cmtLoopBody : List Stmt :=
  [.sLet "cb" (.eBin .bCharCode (.eVar "src") (.eVar "pos")),
   .sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩)),
   .sIf (.eBin .bEq (.eVar "cb") (.eCount ⟨10, by decide⟩))
     [.sSet "in_cmt" (.eBool false)] []]

private def cmtEnv (src : String) (inCmt : Bool) (b : Count) (pos : Nat) (acc : List Token) : Env :=
  [("in_cmt", .vBool inCmt), ("b", .vCount b), ("acc", encToks acc),
   ("pos", .vCount ⟨pos + 1, Nat.succ_pos _⟩), ("src", .vText src)]

private theorem cmt_skip_bytes (src : String) (io : IOState) (bHdr : Count) (acc : List Token)
    (pre bs suf : List UInt8)
    (hba : src.toByteArray.data.toList = pre ++ bs ++ suf)
    (hplain : ∀ b, b ∈ bs → 0 < b.toNat ∧ (b.toNat == 10) = false)
    {res : StmtRes}
    (hcont : EvWhile cmtLoopCond cmtLoopBody (cmtEnv src true bHdr (pre.length + bs.length) acc) io res) :
    EvWhile cmtLoopCond cmtLoopBody (cmtEnv src true bHdr pre.length acc) io res := by
  induction bs generalizing pre with
  | nil =>
    change EvWhile cmtLoopCond cmtLoopBody (cmtEnv src true bHdr (pre.length + 0) acc) io res at hcont
    rw [Nat.add_zero] at hcont; exact hcont
  | cons b rest ih =>
    have hb := hplain b (List.Mem.head rest)
    have hba1 : src.toByteArray.data.toList = pre ++ b :: (rest ++ suf) := by
      rw [hba, list_append_assoc pre (b :: rest) suf]; rfl
    have hhas := textHasOneBased_true src pre (rest ++ suf) b hba1
    have hcc := textCharCodeOneBased_at src pre (rest ++ suf) b hb.1 hba1
    have hbody : EvStmts (cmtEnv src true bHdr pre.length acc) io cmtLoopBody
        (.next (("cb", .vCount ⟨b.toNat, hb.1⟩) :: cmtEnv src true bHdr (pre.length + 1) acc) io) := by
      refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
        (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
      refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
      exact evStmts_single_next_ss (evStmt_if_false_same_ss
        (evExpr_pure (by change Except.ok (SFTVal.vBool (b.toNat == 10), io) = _; rw [hb.2]))
        (evStmts_nil _ _) rfl)
    refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
    change EvWhile cmtLoopCond cmtLoopBody (cmtEnv src true bHdr (pre.length + 1) acc) io res
    have hba2 : src.toByteArray.data.toList = (pre ++ [b]) ++ rest ++ suf := by
      rw [hba1, list_append_assoc, list_append_assoc]; rfl
    have hlen2 : (pre ++ [b]).length = pre.length + 1 := by rw [list_len_append]; rfl
    have hstep : (pre ++ [b]).length + rest.length = pre.length + (b :: rest).length := by
      rw [hlen2]; change pre.length + 1 + rest.length = pre.length + (rest.length + 1)
      rw [Nat.add_assoc, Nat.add_comm 1 rest.length]
    rw [← hlen2]
    refine ih (pre ++ [b]) hba2 (fun x hx => hplain x (List.Mem.tail b hx)) ?_
    rw [hstep]; exact hcont

private theorem ev_cmt_while (src : String) (io : IOState) (bHdr : Count) (acc : List Token) :
    ∀ (rem : List Char) (done : List UInt8) (after : List Char),
      src.toByteArray.data.toList = done ++ utf8Bytes rem →
      skipLineComment rem = Except.ok after →
      ∃ (cmtBytes : List UInt8) (inCmtEnd : Bool),
        src.toByteArray.data.toList = (done ++ cmtBytes) ++ utf8Bytes after ∧
        EvWhile cmtLoopCond cmtLoopBody
          (cmtEnv src true bHdr done.length acc) io
          (.next (cmtEnv src inCmtEnd bHdr (done ++ cmtBytes).length acc) io) := by
  intro rem
  induction rem with
  | nil =>
    intro done after hba hsk
    cases hsk
    have hsz : src.toByteArray.size = done.length := by
      change src.toByteArray.data.toList.length = _
      rw [hba, utf8Bytes_nil, list_append_nil]
    have hhasF : textHasOneBased src ⟨done.length + 1, Nat.succ_pos _⟩ = false := by
      rw [← hsz]; exact textHasOneBased_false src
    refine ⟨[], true, by rw [list_append_nil]; exact hba, ?_⟩
    rw [list_append_nil]
    exact evWhile_false (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhasF]; rfl))
  | cons ch cs ih =>
    intro done after hba hsk
    change (if (ch.toNat == 0) = true then Except.error _
      else if (ch.toNat == 10) = true then Except.ok cs
      else skipLineComment cs) = Except.ok after at hsk
    apply bool_cases_sh (ch.toNat == 0)
    · intro h0; rw [h0, ite_true_sh] at hsk; cases hsk
    · intro hn0; rw [hn0, ite_false_sh] at hsk
      have hcne0 : ch.toNat ≠ 0 := fun hz => by rw [hz] at hn0; exact Bool.noConfusion hn0
      apply bool_cases_sh (ch.toNat == 10)
      · intro h10; rw [h10, ite_true_sh] at hsk; cases hsk
        have hch10 : ch.toNat = 10 := of_decide_eq_true h10
        have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii ch (by rw [hch10]; decide)
        have hba1 : src.toByteArray.data.toList = done ++ UInt8.ofNat ch.toNat :: utf8Bytes cs := by
          rw [hba, utf8Bytes_cons, henc]; rfl
        have hpos10 : 0 < (UInt8.ofNat ch.toNat).toNat := by rw [hbnat, hch10]; decide
        have hhas := textHasOneBased_true src done (utf8Bytes cs) (UInt8.ofNat ch.toNat) hba1
        have hcc := textCharCodeOneBased_at src done (utf8Bytes cs) (UInt8.ofNat ch.toNat) hpos10 hba1
        have hbaNext : src.toByteArray.data.toList = (done ++ [UInt8.ofNat ch.toNat]) ++ utf8Bytes cs := by
          rw [list_append_assoc]; exact hba1
        have hlenNext : (done ++ [UInt8.ofNat ch.toNat]).length = done.length + 1 := by
          rw [list_len_append]; rfl
        refine ⟨[UInt8.ofNat ch.toNat], false, hbaNext, ?_⟩
        rw [hlenNext]
        have hbody : EvStmts (cmtEnv src true bHdr done.length acc) io cmtLoopBody
            (.next (("cb", .vCount ⟨(UInt8.ofNat ch.toNat).toNat, hpos10⟩) :: cmtEnv src false bHdr (done.length + 1) acc) io) := by
          refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
            (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
          refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
          exact evStmts_single_next_ss (evStmt_if_true_same_ss
            (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat ch.toNat).toNat == 10), io) = _; rw [hbnat, h10]))
            (evStmts_pure rfl) rfl)
        refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
        exact evWhile_false (evExpr_pure rfl)
      · intro hn10; rw [hn10, ite_false_sh] at hsk
        have hplain : ∀ b, b ∈ String.utf8EncodeChar ch → 0 < b.toNat ∧ (b.toNat == 10) = false := by
          cases hlt : decide (ch.toNat ≤ 127) with
          | true =>
            have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii ch (of_decide_eq_true hlt)
            rw [henc]; intro b hm
            cases hm with
            | tail _ h2 => cases h2
            | head => rw [hbnat]; exact ⟨Nat.pos_of_ne_zero hcne0, hn10⟩
          | false =>
            intro b hm
            have hge := utf8EncodeChar_nonAscii_ge128 ch (of_decide_eq_false hlt) b hm
            exact ⟨Nat.lt_of_lt_of_le (by decide : 0 < 128) hge,
                   decide_eq_false (fun heq => by rw [heq] at hge; exact Nat.not_lt_of_ge hge (by decide))⟩
        have hba1 : src.toByteArray.data.toList = done ++ String.utf8EncodeChar ch ++ utf8Bytes cs := by
          rw [hba, utf8Bytes_cons, ← list_append_assoc]
        obtain ⟨cmtRest, inCmtEnd, hbaEnd, hwRest⟩ := ih (done ++ String.utf8EncodeChar ch) after hba1 hsk
        have hbaEnd' : src.toByteArray.data.toList = (done ++ (String.utf8EncodeChar ch ++ cmtRest)) ++ utf8Bytes after := by
          rw [← list_append_assoc]; exact hbaEnd
        have hlenEq : (done ++ (String.utf8EncodeChar ch ++ cmtRest)).length =
            ((done ++ String.utf8EncodeChar ch) ++ cmtRest).length := by
          rw [list_append_assoc]
        refine ⟨String.utf8EncodeChar ch ++ cmtRest, inCmtEnd, hbaEnd', ?_⟩
        rw [hlenEq]
        rw [list_len_append] at hwRest
        exact cmt_skip_bytes src io bHdr acc done (String.utf8EncodeChar ch) (utf8Bytes cs) hba1 hplain hwRest

private def strLoopCond : Expr :=
  .eBin .bAnd (.eUn .uNot (.eVar "closed")) (.eBin .bTextHas (.eVar "src") (.eVar "pos"))

private def strLoopBody : List Stmt :=
  [.sLet "sb" (.eBin .bCharCode (.eVar "src") (.eVar "pos")),
   .sIf (.eBin .bEq (.eVar "sb") (.eCount ⟨34, by decide⟩))
     [.sIf (.eBin .bGt (.eVar "pos") (.eVar "seg_start"))
        [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eTextSlice (.eVar "src") (.eVar "seg_start") (.eBin .bSub (.eVar "pos") (.eVar "seg_start"))))] [],
      .sSet "closed" (.eBool true),
      .sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩))]
     [.sIf (.eBin .bEq (.eVar "sb") (.eCount ⟨92, by decide⟩))
        [.sIf (.eBin .bGt (.eVar "pos") (.eVar "seg_start"))
           [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eTextSlice (.eVar "src") (.eVar "seg_start") (.eBin .bSub (.eVar "pos") (.eVar "seg_start"))))] [],
         .sLet "np" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩)),
         .sIf (.eUn .uNot (.eBin .bTextHas (.eVar "src") (.eVar "np")))
           [.sReturn (.eChoice "LexRes" "LexErr" [.eText "unterminated string escape"])] [],
         .sLet "eb" (.eBin .bCharCode (.eVar "src") (.eVar "np")),
         .sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨110, by decide⟩))
           [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨10, by decide⟩)))]
           [.sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨116, by decide⟩))
              [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨9, by decide⟩)))]
              [.sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨34, by decide⟩))
                 [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨34, by decide⟩)))]
                 [.sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨92, by decide⟩))
                    [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨92, by decide⟩)))]
                    [.sReturn (.eChoice "LexRes" "LexErr" [.eText "unsupported escape sequence in string literal"])]]]],
         .sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨2, by decide⟩)),
         .sSet "seg_start" (.eVar "pos")]
        [.sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩))]]]

private def strEnv (src : String) (closed : Bool) (segStart : Nat) (parts : List String)
    (bHdr : Count) (pos : Nat) (acc : List Token) : Env :=
  [("closed", .vBool closed),
   ("seg_start", .vCount ⟨segStart + 1, Nat.succ_pos _⟩),
   ("parts", .vList (parts.map .vText)),
   ("b", .vCount bHdr),
   ("acc", encToks acc),
   ("pos", .vCount ⟨pos + 1, Nat.succ_pos _⟩),
   ("src", .vText src)]

private theorem str_skip_plain_bytes (src : String) (io : IOState) (bHdr : Count) (acc : List Token)
    (doneBytes segPre bs suf : List UInt8) (parts : List String)
    (hba : src.toByteArray.data.toList = doneBytes ++ segPre ++ bs ++ suf)
    (hplain : ∀ b, b ∈ bs → 0 < b.toNat ∧ (b.toNat == 34) = false ∧ (b.toNat == 92) = false)
    {res : StmtRes}
    (hcont : EvWhile strLoopCond strLoopBody
      (strEnv src false doneBytes.length parts bHdr (doneBytes.length + segPre.length + bs.length) acc) io res) :
    EvWhile strLoopCond strLoopBody
      (strEnv src false doneBytes.length parts bHdr (doneBytes.length + segPre.length) acc) io res := by
  induction bs generalizing segPre with
  | nil =>
    change EvWhile strLoopCond strLoopBody
      (strEnv src false doneBytes.length parts bHdr (doneBytes.length + segPre.length + 0) acc) io res at hcont
    rw [Nat.add_zero] at hcont; exact hcont
  | cons b rest ih =>
    have hb := hplain b (List.Mem.head rest)
    have hba1 : src.toByteArray.data.toList = (doneBytes ++ segPre) ++ b :: (rest ++ suf) := by
      rw [hba, list_append_assoc (doneBytes ++ segPre) (b :: rest) suf]; rfl
    have hlenDS : (doneBytes ++ segPre).length = doneBytes.length + segPre.length := list_len_append doneBytes segPre
    have hhas : textHasOneBased src ⟨doneBytes.length + segPre.length + 1, Nat.succ_pos _⟩ = true := by
      rw [← hlenDS]; exact textHasOneBased_true src (doneBytes ++ segPre) (rest ++ suf) b hba1
    have hcc : textCharCodeOneBased src ⟨doneBytes.length + segPre.length + 1, Nat.succ_pos _⟩ = Except.ok ⟨b.toNat, hb.1⟩ := by
      rw [← hlenDS]; exact textCharCodeOneBased_at src (doneBytes ++ segPre) (rest ++ suf) b hb.1 hba1
    have hbody : EvStmts (strEnv src false doneBytes.length parts bHdr (doneBytes.length + segPre.length) acc) io strLoopBody
        (.next (("sb", .vCount ⟨b.toNat, hb.1⟩) ::
          strEnv src false doneBytes.length parts bHdr (doneBytes.length + segPre.length + 1) acc) io) := by
      refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
        (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
      refine evStmts_single_next_ss (evStmt_if_false_same_ss
        (evExpr_pure (by change Except.ok (SFTVal.vBool (b.toNat == 34), io) = _; rw [hb.2.1])) ?_ rfl)
      exact evStmts_single_next_ss (evStmt_if_false_same_ss
        (evExpr_pure (by change Except.ok (SFTVal.vBool (b.toNat == 92), io) = _; rw [hb.2.2]))
        (evStmts_pure rfl) rfl)
    refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool ((!false) && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
    change EvWhile strLoopCond strLoopBody
      (strEnv src false doneBytes.length parts bHdr (doneBytes.length + segPre.length + 1) acc) io res
    have hba2 : src.toByteArray.data.toList = doneBytes ++ (segPre ++ [b]) ++ rest ++ suf := by
      rw [hba, ← list_append_assoc doneBytes segPre [b], list_append_assoc (doneBytes ++ segPre) [b] rest]; rfl
    have hlen2 : (segPre ++ [b]).length = segPre.length + 1 := by rw [list_len_append]; rfl
    have hstep1 : doneBytes.length + (segPre ++ [b]).length = doneBytes.length + segPre.length + 1 := by
      rw [hlen2, Nat.add_assoc]
    have hstep2 : doneBytes.length + (segPre ++ [b]).length + rest.length =
        doneBytes.length + segPre.length + (b :: rest).length := by
      rw [hlen2]; change doneBytes.length + (segPre.length + 1) + rest.length =
        doneBytes.length + segPre.length + (rest.length + 1)
      rw [← Nat.add_assoc doneBytes.length segPre.length 1,
          Nat.add_assoc (doneBytes.length + segPre.length) 1 rest.length, Nat.add_comm 1 rest.length]
    rw [← hstep1]
    refine ih (segPre ++ [b]) hba2 (fun x hx => hplain x (List.Mem.tail b hx)) ?_
    rw [hstep2]; exact hcont

private theorem ev_str_while (src : String) (io : IOState) (bHdr : Count) (acc : List Token) (fuel : Nat) :
    ∀ (remChars : List Char) (doneBytes : List UInt8) (segChars : List Char)
      (parts : List String) (accChars : List Char) (lit : String) (after : List Char),
      src.toByteArray.data.toList = doneBytes ++ utf8Bytes segChars ++ utf8Bytes remChars →
      strApp (parts.reverse.foldr strApp "") (String.ofList segChars) = String.ofList accChars.reverse →
      lexStringAux fuel remChars accChars = Except.ok (lit, after) →
      ∃ (endBytes : List UInt8) (endSeg : Nat) (endParts : List String),
        src.toByteArray.data.toList = endBytes ++ utf8Bytes after ∧
        endParts.reverse.foldr strApp "" = lit ∧
        EvWhile strLoopCond strLoopBody
          (strEnv src false doneBytes.length parts bHdr (doneBytes.length + (utf8Bytes segChars).length) acc) io
          (.next (strEnv src true endSeg endParts bHdr endBytes.length acc) io) := by
  induction fuel with
  | zero => intro _ _ _ _ _ _ _ _ _ h; cases h
  | succ f ih =>
    intro remChars doneBytes segChars parts accChars lit after hba hinv hlex
    cases remChars with
    | nil => cases hlex
    | cons c rest =>
      change (if (c.toNat == 0) = true then Except.error _
        else if (c.toNat == 34) = true then Except.ok (String.ofList accChars.reverse, rest)
        else if (c.toNat == 92) = true then
          match rest with
          | [] => Except.error _
          | esc :: after0 =>
            if (esc.toNat == 110) = true then lexStringAux f after0 (Char.ofNat 10 :: accChars)
            else if (esc.toNat == 116) = true then lexStringAux f after0 (Char.ofNat 9 :: accChars)
            else if (esc.toNat == 34) = true then lexStringAux f after0 (Char.ofNat 34 :: accChars)
            else if (esc.toNat == 92) = true then lexStringAux f after0 (Char.ofNat 92 :: accChars)
            else Except.error _
        else lexStringAux f rest (c :: accChars)) = Except.ok (lit, after) at hlex
      apply bool_cases_sh (c.toNat == 0)
      · intro h0; rw [h0, ite_true_sh] at hlex; cases hlex
      · intro hn0; rw [hn0, ite_false_sh] at hlex
        have hcne0 : c.toNat ≠ 0 := fun hz => by rw [hz] at hn0; exact Bool.noConfusion hn0
        apply bool_cases_sh (c.toNat == 34)
        · intro h34; rw [h34, ite_true_sh] at hlex; cases hlex
          have hc34 : c.toNat = 34 := of_decide_eq_true h34
          have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii c (by rw [hc34]; decide)
          have hba1 : src.toByteArray.data.toList = (doneBytes ++ utf8Bytes segChars) ++ UInt8.ofNat c.toNat :: utf8Bytes after := by
            rw [hba, utf8Bytes_cons, henc]; rfl
          have hlenDS : (doneBytes ++ utf8Bytes segChars).length = doneBytes.length + (utf8Bytes segChars).length :=
            list_len_append doneBytes (utf8Bytes segChars)
          have hposC : 0 < (UInt8.ofNat c.toNat).toNat := by rw [hbnat, hc34]; decide
          have hhas : textHasOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1, Nat.succ_pos _⟩ = true := by
            rw [← hlenDS]; exact textHasOneBased_true src (doneBytes ++ utf8Bytes segChars) (utf8Bytes after) (UInt8.ofNat c.toNat) hba1
          have hcc : textCharCodeOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1, Nat.succ_pos _⟩ = Except.ok ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩ := by
            rw [← hlenDS]; exact textCharCodeOneBased_at src (doneBytes ++ utf8Bytes segChars) (utf8Bytes after) (UInt8.ofNat c.toNat) hposC hba1
          let endBytes := doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]
          have hbaEnd : src.toByteArray.data.toList = endBytes ++ utf8Bytes after := by
            rw [list_append_assoc]; exact hba1
          have hlenEnd : endBytes.length = doneBytes.length + (utf8Bytes segChars).length + 1 := by
            change (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]).length = _
            rw [list_len_append, list_len_append]; rfl
          cases segChars with
          | nil =>
            have hpartsEnd : parts.reverse.foldr strApp "" = String.ofList accChars.reverse := by
              rw [← hinv]; change _ = strApp _ ""; rw [strApp_nil_right]
            refine ⟨endBytes, doneBytes.length, parts, hbaEnd, hpartsEnd, ?_⟩
            rw [hlenEnd]
            have hgtF : decide (doneBytes.length + 1 < doneBytes.length + 1) = false := decide_eq_false (Nat.lt_irrefl _)
            have hhas0 : textHasOneBased src ⟨doneBytes.length + 0 + 1, Nat.succ_pos _⟩ = true := hhas
            have hcc0 : textCharCodeOneBased src ⟨doneBytes.length + 0 + 1, Nat.succ_pos _⟩ = Except.ok ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩ := hcc
            have hbody : EvStmts (strEnv src false doneBytes.length parts bHdr (doneBytes.length + 0) acc) io strLoopBody
                (.next (("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                  strEnv src true doneBytes.length parts bHdr (doneBytes.length + 0 + 1) acc) io) := by
              refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc0]))) ?_
              refine evStmts_single_next_ss (evStmt_if_true_same_ss
                (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 34), io) = _; rw [hbnat, h34])) ?_ rfl)
              refine evStmts_cons_next (evStmt_if_false_same_ss
                (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (doneBytes.length + 1 < doneBytes.length + 1)), io) = _; rw [hgtF]))
                (evStmts_nil _ _) rfl) ?_
              exact evStmts_pure rfl
            refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool ((!false) && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
            exact evWhile_false (evExpr_pure rfl)
          | cons sc scs =>
            have hpartsEnd : (String.ofList (sc :: scs) :: parts).reverse.foldr strApp "" = String.ofList accChars.reverse := by
              rw [list_reverse_cons, foldr_strApp_append_ss]
              change strApp (parts.reverse.foldr strApp "") (strApp (String.ofList (sc :: scs)) "") = _
              rw [strApp_nil_right]; exact hinv
            refine ⟨endBytes, doneBytes.length, String.ofList (sc :: scs) :: parts, hbaEnd, hpartsEnd, ?_⟩
            rw [hlenEnd]
            have hposSeg := utf8Bytes_cons_pos_ss sc scs
            have hgtT : decide (doneBytes.length + 1 < doneBytes.length + (utf8Bytes (sc :: scs)).length + 1) = true :=
              decide_eq_true (Nat.succ_lt_succ (Nat.lt_add_of_pos_right hposSeg))
            have hsub := countSubGuarded_add_ss doneBytes.length (utf8Bytes (sc :: scs)).length hposSeg
            have hslice := textSliceOneBased_utf8 src doneBytes (utf8Bytes (sc :: scs))
              (UInt8.ofNat c.toNat :: utf8Bytes after) (sc :: scs) hposSeg hba1 rfl
            have hbody : EvStmts (strEnv src false doneBytes.length parts bHdr (doneBytes.length + (utf8Bytes (sc :: scs)).length) acc) io strLoopBody
                (.next (("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                  strEnv src true doneBytes.length (String.ofList (sc :: scs) :: parts) bHdr (doneBytes.length + (utf8Bytes (sc :: scs)).length + 1) acc) io) := by
              refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
              refine evStmts_single_next_ss (evStmt_if_true_same_ss
                (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 34), io) = _; rw [hbnat, h34])) ?_ rfl)
              refine evStmts_cons_next (evStmt_if_true_same_ss
                (env2 := (("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                  strEnv src false doneBytes.length (String.ofList (sc :: scs) :: parts) bHdr (doneBytes.length + (utf8Bytes (sc :: scs)).length) acc))
                (io2 := io)
                (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (doneBytes.length + 1 < doneBytes.length + (utf8Bytes (sc :: scs)).length + 1)), io) = _; rw [hgtT])) ?_ rfl) ?_
              · refine evStmts_cons_next (evStmt_set (evExpr_bin (evExpr_pure rfl) (evExpr_pure ?_) rfl) rfl) (evStmts_nil _ _)
                change (match (match (match countSubGuarded _ _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) with | Except.error e => Except.error e | Except.ok res => Except.ok (res, io)) with
                  | Except.error e => Except.error e
                  | Except.ok (lv, io3) => match evalTextSlice (SFTVal.vText src) (SFTVal.vCount _) lv with | Except.error e => Except.error e | Except.ok res => Except.ok (res, io3)) = Except.ok (SFTVal.vText (String.ofList (sc :: scs)), io)
                rw [hsub]; dsimp only [evalTextSlice]; rw [hslice]
              · exact evStmts_pure rfl
            refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool ((!false) && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
            exact evWhile_false (evExpr_pure rfl)
        · intro hn34; rw [hn34, ite_false_sh] at hlex
          apply bool_cases_sh (c.toNat == 92)
          · intro h92; rw [h92, ite_true_sh] at hlex
            have hc92 : c.toNat = 92 := of_decide_eq_true h92
            have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii c (by rw [hc92]; decide)
            cases rest with
            | nil => cases hlex
            | cons esc after0 =>
              (try dsimp only at hlex)
              have hba1 : src.toByteArray.data.toList = (doneBytes ++ utf8Bytes segChars) ++ UInt8.ofNat c.toNat :: utf8Bytes (esc :: after0) := by
                rw [hba, utf8Bytes_cons, henc]; rfl
              have hlenDS : (doneBytes ++ utf8Bytes segChars).length = doneBytes.length + (utf8Bytes segChars).length :=
                list_len_append doneBytes (utf8Bytes segChars)
              have hposC : 0 < (UInt8.ofNat c.toNat).toNat := by rw [hbnat, hc92]; decide
              have hhas1 : textHasOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1, Nat.succ_pos _⟩ = true := by
                rw [← hlenDS]; exact textHasOneBased_true src (doneBytes ++ utf8Bytes segChars) (utf8Bytes (esc :: after0)) (UInt8.ofNat c.toNat) hba1
              have hcc1 : textCharCodeOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1, Nat.succ_pos _⟩ = Except.ok ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩ := by
                rw [← hlenDS]; exact textCharCodeOneBased_at src (doneBytes ++ utf8Bytes segChars) (utf8Bytes (esc :: after0)) (UInt8.ofNat c.toNat) hposC hba1
              -- Helper for the 4 ASCII escape cases
              have handleEsc : ∀ (outCh : Char),
                  esc.toNat ≤ 127 →
                  ((esc.toNat == 110) = true ∧ outCh = Char.ofNat 10 ∨
                   (esc.toNat == 110) = false ∧ (esc.toNat == 116) = true ∧ outCh = Char.ofNat 9 ∨
                   (esc.toNat == 110) = false ∧ (esc.toNat == 116) = false ∧ (esc.toNat == 34) = true ∧ outCh = Char.ofNat 34 ∨
                   (esc.toNat == 110) = false ∧ (esc.toNat == 116) = false ∧ (esc.toNat == 34) = false ∧ (esc.toNat == 92) = true ∧ outCh = Char.ofNat 92) →
                  0 < esc.toNat →
                  lexStringAux f after0 (outCh :: accChars) = Except.ok (lit, after) →
                  ∃ (endBytes : List UInt8) (endSeg : Nat) (endParts : List String),
                    src.toByteArray.data.toList = endBytes ++ utf8Bytes after ∧
                    endParts.reverse.foldr strApp "" = lit ∧
                    EvWhile strLoopCond strLoopBody
                      (strEnv src false doneBytes.length parts bHdr (doneBytes.length + (utf8Bytes segChars).length) acc) io
                      (.next (strEnv src true endSeg endParts bHdr endBytes.length acc) io) := by
                intro outCh hescAsc hcases hposE hlexNext
                have ⟨hencE, hbnatE⟩ := utf8EncodeChar_ascii esc hescAsc
                have hposEb : 0 < (UInt8.ofNat esc.toNat).toNat := by rw [hbnatE]; exact hposE
                have hba2 : src.toByteArray.data.toList = (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]) ++ UInt8.ofNat esc.toNat :: utf8Bytes after0 := by
                  rw [hba1, utf8Bytes_cons, hencE, list_append_assoc (doneBytes ++ utf8Bytes segChars) [UInt8.ofNat c.toNat]]; rfl
                have hlenDS1 : (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat]).length = doneBytes.length + (utf8Bytes segChars).length + 1 := by
                  rw [list_len_append, list_len_append]; rfl
                have hhas2 : textHasOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1 + 1, Nat.succ_pos _⟩ = true := by
                  rw [← hlenDS1]; exact textHasOneBased_true src _ (utf8Bytes after0) (UInt8.ofNat esc.toNat) hba2
                have hcc2 : textCharCodeOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1 + 1, Nat.succ_pos _⟩ = Except.ok ⟨(UInt8.ofNat esc.toNat).toNat, hposEb⟩ := by
                  rw [← hlenDS1]; exact textCharCodeOneBased_at src _ (utf8Bytes after0) (UInt8.ofNat esc.toNat) hposEb hba2
                let done2 := doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat, UInt8.ofNat esc.toNat]
                have hbaDone2 : src.toByteArray.data.toList = done2 ++ utf8Bytes [] ++ utf8Bytes after0 := by
                  rw [utf8Bytes_nil, list_append_nil]
                  change _ = (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat, UInt8.ofNat esc.toNat]) ++ utf8Bytes after0
                  rw [hba2, list_append_assoc (doneBytes ++ utf8Bytes segChars) [UInt8.ofNat c.toNat],
                      list_append_assoc (doneBytes ++ utf8Bytes segChars) [UInt8.ofNat c.toNat, UInt8.ofNat esc.toNat]]; rfl
                have hlenDone2 : done2.length = doneBytes.length + (utf8Bytes segChars).length + 2 := by
                  change (doneBytes ++ utf8Bytes segChars ++ [UInt8.ofNat c.toNat, UInt8.ofNat esc.toNat]).length = _
                  rw [list_len_append, list_len_append]; rfl
                let partsFlushed := match segChars with | [] => parts | sc :: scs => String.ofList (sc :: scs) :: parts
                let partsNext := String.ofList [outCh] :: partsFlushed
                have hinvFlushed : partsFlushed.reverse.foldr strApp "" = String.ofList accChars.reverse := by
                  cases segChars with
                  | nil =>
                    change parts.reverse.foldr strApp "" = _; rw [← hinv]; change _ = strApp _ ""; rw [strApp_nil_right]
                  | cons sc scs =>
                    change (String.ofList (sc :: scs) :: parts).reverse.foldr strApp "" = _
                    rw [list_reverse_cons, foldr_strApp_append_ss]
                    change strApp (parts.reverse.foldr strApp "") (strApp (String.ofList (sc :: scs)) "") = _
                    rw [strApp_nil_right]; exact hinv
                have hinvNext : strApp (partsNext.reverse.foldr strApp "") (String.ofList []) = String.ofList (outCh :: accChars).reverse := by
                  change strApp ((String.ofList [outCh] :: partsFlushed).reverse.foldr strApp "") "" = _
                  rw [strApp_nil_right, list_reverse_cons, foldr_strApp_append_ss]
                  change strApp (partsFlushed.reverse.foldr strApp "") (strApp (String.ofList [outCh]) "") = _
                  rw [strApp_nil_right, hinvFlushed, list_reverse_cons, strApp_ofList]
                obtain ⟨endBytes, endSeg, endParts, hbaEnd, hlitEnd, hwNext⟩ :=
                  ih after0 done2 [] partsNext (outCh :: accChars) lit after hbaDone2 hinvNext hlexNext
                change EvWhile strLoopCond strLoopBody (strEnv src false done2.length partsNext bHdr (done2.length + 0) acc) io _ at hwNext
                rw [Nat.add_zero, hlenDone2] at hwNext
                have hbody : EvStmts (strEnv src false doneBytes.length parts bHdr (doneBytes.length + (utf8Bytes segChars).length) acc) io strLoopBody
                    (.next (("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                      strEnv src false (doneBytes.length + (utf8Bytes segChars).length + 2) partsNext bHdr (doneBytes.length + (utf8Bytes segChars).length + 2) acc) io) := by
                  refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                    (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc1]))) ?_
                  refine evStmts_single_next_ss (evStmt_if_false_same_ss
                    (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 34), io) = _; rw [hbnat, hc92]; rfl)) ?_ rfl)
                  exact evStmts_single_if_true_drop2_ss
                    (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 92), io) = _; rw [hbnat, h92])) (by
                    -- Flush segChars if nonempty
                    have hflush : EvStmt
                        (("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                          strEnv src false doneBytes.length parts bHdr (doneBytes.length + (utf8Bytes segChars).length) acc) io
                        (.sIf (.eBin .bGt (.eVar "pos") (.eVar "seg_start"))
                          [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eTextSlice (.eVar "src") (.eVar "seg_start") (.eBin .bSub (.eVar "pos") (.eVar "seg_start"))))] [])
                        (.next (("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                          strEnv src false doneBytes.length partsFlushed bHdr (doneBytes.length + (utf8Bytes segChars).length) acc) io) := by
                      cases segChars with
                      | nil =>
                        have hgtF : decide (doneBytes.length + 1 < doneBytes.length + 1) = false := decide_eq_false (Nat.lt_irrefl _)
                        exact evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (doneBytes.length + 1 < doneBytes.length + 1)), io) = _; rw [hgtF])) (evStmts_nil _ _) rfl
                      | cons sc scs =>
                        have hposSeg := utf8Bytes_cons_pos_ss sc scs
                        have hgtT : decide (doneBytes.length + 1 < doneBytes.length + (utf8Bytes (sc :: scs)).length + 1) = true :=
                          decide_eq_true (Nat.succ_lt_succ (Nat.lt_add_of_pos_right hposSeg))
                        have hsub := countSubGuarded_add_ss doneBytes.length (utf8Bytes (sc :: scs)).length hposSeg
                        have hslice := textSliceOneBased_utf8 src doneBytes (utf8Bytes (sc :: scs))
                          (UInt8.ofNat c.toNat :: utf8Bytes (esc :: after0)) (sc :: scs) hposSeg hba1 rfl
                        refine evStmt_if_true_same_ss
                          (env2 := (("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                            strEnv src false doneBytes.length (String.ofList (sc :: scs) :: parts) bHdr (doneBytes.length + (utf8Bytes (sc :: scs)).length) acc))
                          (io2 := io)
                          (evExpr_pure (by change Except.ok (SFTVal.vBool (decide (doneBytes.length + 1 < doneBytes.length + (utf8Bytes (sc :: scs)).length + 1)), io) = _; rw [hgtT])) ?_ rfl
                        refine evStmts_cons_next (evStmt_set (evExpr_bin (evExpr_pure rfl) (evExpr_pure ?_) rfl) rfl) (evStmts_nil _ _)
                        change (match (match (match countSubGuarded _ _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) with | Except.error e => Except.error e | Except.ok res => Except.ok (res, io)) with
                          | Except.error e => Except.error e
                          | Except.ok (lv, io3) => match evalTextSlice (SFTVal.vText src) (SFTVal.vCount _) lv with | Except.error e => Except.error e | Except.ok res => Except.ok (res, io3)) = Except.ok (SFTVal.vText (String.ofList (sc :: scs)), io)
                        rw [hsub]; dsimp only [evalTextSlice]; rw [hslice]
                    refine evStmts_cons_next hflush ?_
                    refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                    refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (!(textHasOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1 + 1, _⟩)), io) = _; rw [hhas2]; rfl)) ?_
                    refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                      (by change (match textCharCodeOneBased src ⟨doneBytes.length + (utf8Bytes segChars).length + 1 + 1, _⟩ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc2]))) ?_
                    -- Dispatch on escape character
                    have hescPush : EvStmt
                        (("eb", .vCount ⟨(UInt8.ofNat esc.toNat).toNat, hposEb⟩) ::
                         ("np", .vCount ⟨doneBytes.length + (utf8Bytes segChars).length + 1 + 1, Nat.succ_pos _⟩) ::
                         ("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                          strEnv src false doneBytes.length partsFlushed bHdr (doneBytes.length + (utf8Bytes segChars).length) acc) io
                        (.sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨110, by decide⟩))
                          [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨10, by decide⟩)))]
                          [.sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨116, by decide⟩))
                             [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨9, by decide⟩)))]
                             [.sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨34, by decide⟩))
                                [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨34, by decide⟩)))]
                                [.sIf (.eBin .bEq (.eVar "eb") (.eCount ⟨92, by decide⟩))
                                   [.sSet "parts" (.eBin .bListPrepend (.eVar "parts") (.eUn .uCharFromCode (.eCount ⟨92, by decide⟩)))]
                                   [.sReturn (.eChoice "LexRes" "LexErr" [.eText "unsupported escape sequence in string literal"])]]]])
                        (.next (("eb", .vCount ⟨(UInt8.ofNat esc.toNat).toNat, hposEb⟩) ::
                         ("np", .vCount ⟨doneBytes.length + (utf8Bytes segChars).length + 1 + 1, Nat.succ_pos _⟩) ::
                         ("sb", .vCount ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩) ::
                          strEnv src false doneBytes.length partsNext bHdr (doneBytes.length + (utf8Bytes segChars).length) acc) io) := by
                      cases hcases with
                      | inl h110 =>
                        rcases h110 with ⟨h110, hout⟩; subst hout
                        exact evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 110), io) = _; rw [hbnatE, h110])) (evStmts_pure rfl) rfl
                      | inr hrest =>
                        cases hrest with
                        | inl h116 =>
                          rcases h116 with ⟨hn110, h116, hout⟩; subst hout
                          refine evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 110), io) = _; rw [hbnatE, hn110])) ?_ rfl
                          exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 116), io) = _; rw [hbnatE, h116])) (evStmts_pure rfl) rfl)
                        | inr hrest2 =>
                          cases hrest2 with
                          | inl h34e =>
                            rcases h34e with ⟨hn110, hn116, h34e, hout⟩; subst hout
                            refine evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 110), io) = _; rw [hbnatE, hn110])) ?_ rfl
                            refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 116), io) = _; rw [hbnatE, hn116])) ?_ rfl)
                            exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 34), io) = _; rw [hbnatE, h34e])) (evStmts_pure rfl) rfl)
                          | inr h92e =>
                            rcases h92e with ⟨hn110, hn116, hn34e, h92e, hout⟩; subst hout
                            refine evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 110), io) = _; rw [hbnatE, hn110])) ?_ rfl
                            refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 116), io) = _; rw [hbnatE, hn116])) ?_ rfl)
                            refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 34), io) = _; rw [hbnatE, hn34e])) ?_ rfl)
                            exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat esc.toNat).toNat == 92), io) = _; rw [hbnatE, h92e])) (evStmts_pure rfl) rfl)
                    refine evStmts_cons_next hescPush ?_
                    exact evStmts_pure rfl
                    ) rfl
                refine ⟨endBytes, endSeg, endParts, hbaEnd, hlitEnd, ?_⟩
                refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool ((!false) && textHasOneBased src _), io) = _; rw [hhas1]; rfl)) hbody ?_
                exact hwNext
              apply bool_cases_sh (esc.toNat == 110)
              · intro h110; rw [h110, ite_true_sh] at hlex
                have he := of_decide_eq_true h110
                exact handleEsc (Char.ofNat 10) (by rw [he]; decide) (Or.inl ⟨h110, rfl⟩) (by rw [he]; decide) hlex
              · intro hn110; rw [hn110, ite_false_sh] at hlex
                apply bool_cases_sh (esc.toNat == 116)
                · intro h116; rw [h116, ite_true_sh] at hlex
                  have he := of_decide_eq_true h116
                  exact handleEsc (Char.ofNat 9) (by rw [he]; decide) (Or.inr (Or.inl ⟨hn110, h116, rfl⟩)) (by rw [he]; decide) hlex
                · intro hn116; rw [hn116, ite_false_sh] at hlex
                  apply bool_cases_sh (esc.toNat == 34)
                  · intro h34e; rw [h34e, ite_true_sh] at hlex
                    have he := of_decide_eq_true h34e
                    exact handleEsc (Char.ofNat 34) (by rw [he]; decide) (Or.inr (Or.inr (Or.inl ⟨hn110, hn116, h34e, rfl⟩))) (by rw [he]; decide) hlex
                  · intro hn34e; rw [hn34e, ite_false_sh] at hlex
                    apply bool_cases_sh (esc.toNat == 92)
                    · intro h92e; rw [h92e, ite_true_sh] at hlex
                      have he := of_decide_eq_true h92e
                      exact handleEsc (Char.ofNat 92) (by rw [he]; decide) (Or.inr (Or.inr (Or.inr ⟨hn110, hn116, hn34e, h92e, rfl⟩))) (by rw [he]; decide) hlex
                    · intro hn92e; rw [hn92e, ite_false_sh] at hlex; cases hlex
          · intro hn92; rw [hn92, ite_false_sh] at hlex
            have hplain : ∀ b, b ∈ String.utf8EncodeChar c → 0 < b.toNat ∧ (b.toNat == 34) = false ∧ (b.toNat == 92) = false := by
              cases hlt : decide (c.toNat ≤ 127) with
              | true =>
                have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii c (of_decide_eq_true hlt)
                rw [henc]; intro b hm
                cases hm with
                | tail _ h2 => cases h2
                | head => rw [hbnat]; exact ⟨Nat.pos_of_ne_zero hcne0, hn34, hn92⟩
              | false =>
                intro b hm
                have hge := utf8EncodeChar_nonAscii_ge128 c (of_decide_eq_false hlt) b hm
                exact ⟨Nat.lt_of_lt_of_le (by decide : 0 < 128) hge,
                       decide_eq_false (fun heq => by rw [heq] at hge; exact Nat.not_lt_of_ge hge (by decide)),
                       decide_eq_false (fun heq => by rw [heq] at hge; exact Nat.not_lt_of_ge hge (by decide))⟩
            have hba1 : src.toByteArray.data.toList = doneBytes ++ utf8Bytes segChars ++ String.utf8EncodeChar c ++ utf8Bytes rest := by
              rw [hba, utf8Bytes_cons, ← list_append_assoc]
            have hbaNext : src.toByteArray.data.toList = doneBytes ++ utf8Bytes (segChars ++ [c]) ++ utf8Bytes rest := by
              rw [utf8Bytes_append]
              have h1 : utf8Bytes [c] = String.utf8EncodeChar c := list_append_nil _
              rw [h1, ← list_append_assoc]; exact hba1
            have hinvNext : strApp (parts.reverse.foldr strApp "") (String.ofList (segChars ++ [c])) = String.ofList (c :: accChars).reverse := by
              rw [list_reverse_cons, ← strApp_ofList accChars.reverse [c], ← hinv, strApp_assoc_sh, strApp_ofList]
            obtain ⟨endBytes, endSeg, endParts, hbaEnd, hlitEnd, hwNext⟩ :=
              ih rest doneBytes (segChars ++ [c]) parts (c :: accChars) lit after hbaNext hinvNext hlex
            have hlenNext : (utf8Bytes (segChars ++ [c])).length = (utf8Bytes segChars).length + (String.utf8EncodeChar c).length := by
              rw [utf8Bytes_append, list_len_append]
              have h1 : utf8Bytes [c] = String.utf8EncodeChar c := list_append_nil _
              rw [h1]
            rw [hlenNext, ← Nat.add_assoc] at hwNext
            exact ⟨endBytes, endSeg, endParts, hbaEnd, hlitEnd,
              str_skip_plain_bytes src io bHdr acc doneBytes (utf8Bytes segChars) (String.utf8EncodeChar c) (utf8Bytes rest) parts hba1 hplain hwNext⟩

private def numLoopCond : Expr :=
  .eBin .bAnd (.eVar "reading_num") (.eBin .bTextHas (.eVar "src") (.eVar "pos"))

private def numLoopBody : List Stmt :=
  [.sLet "db" (.eBin .bCharCode (.eVar "src") (.eVar "pos")),
   .sIf (.eCall "is_digit_byte" [.eVar "db"])
     [.sIf (.eBin .bEq (.eVar "db") (.eCount ⟨48, by decide⟩))
        [.sSet "num_val" (.eBin .bMul (.eVar "num_val") (.eCount ⟨10, by decide⟩))]
        [.sSet "num_val" (.eBin .bAdd (.eBin .bMul (.eVar "num_val") (.eCount ⟨10, by decide⟩)) (.eBin .bSub (.eVar "db") (.eCount ⟨48, by decide⟩)))],
      .sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩))]
     [.sSet "reading_num" (.eBool false)]]

private def numEnv (src : String) (reading : Bool) (nv : Count) (bHdr : Count) (pos : Nat) (acc : List Token) : Env :=
  [("reading_num", .vBool reading), ("num_val", .vCount nv), ("b", .vCount bHdr),
   ("acc", encToks acc), ("pos", .vCount ⟨pos + 1, Nat.succ_pos _⟩), ("src", .vText src)]

private theorem digitsToNat_pos (ds : List Char) :
    ∀ (acc : Nat), 0 < acc → 0 < digitsToNat ds acc := by
  induction ds with
  | nil => intro acc h; exact h
  | cons d rest ih =>
    intro acc h
    exact ih (acc * 10 + (d.toNat - 48)) (Nat.add_pos_left (Nat.mul_pos h (by decide)) _)

private theorem ev_num_while (src : String) (io : IOState) (bHdr : Count) (acc : List Token) :
    ∀ (rem : List Char) (done : List UInt8) (nv : Count),
      src.toByteArray.data.toList = done ++ utf8Bytes rem →
      AllNonNulChars rem →
      let td := takeDigitChars rem
      ∃ (endBytes : List UInt8) (readEnd : Bool) (hpos : 0 < digitsToNat td.1 nv.val),
        src.toByteArray.data.toList = endBytes ++ utf8Bytes td.2 ∧
        EvWhile numLoopCond numLoopBody
          (numEnv src true nv bHdr done.length acc) io
          (.next (numEnv src readEnd ⟨digitsToNat td.1 nv.val, hpos⟩ bHdr endBytes.length acc) io) := by
  intro rem
  induction rem with
  | nil =>
    intro done nv hba _
    have hsz : src.toByteArray.size = done.length := by
      change src.toByteArray.data.toList.length = _
      rw [hba, utf8Bytes_nil, list_append_nil]
    have hhasF : textHasOneBased src ⟨done.length + 1, Nat.succ_pos _⟩ = false := by
      rw [← hsz]; exact textHasOneBased_false src
    refine ⟨done, true, nv.pos, hba, ?_⟩
    exact evWhile_false (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhasF]; rfl))
  | cons d rest ih =>
    intro done nv hba hnn
    dsimp only
    rw [takeDigitChars_cons_ss]
    apply bool_cases_sh (isDigitChar d)
    · intro hdg
      rw [hdg, ite_true_sh]; dsimp only
      have ⟨hge48, hle57⟩ := isDigitChar_bounds hdg
      have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii d (Nat.le_trans hle57 (by decide))
      have hposD : 0 < (UInt8.ofNat d.toNat).toNat := by rw [hbnat]; exact Nat.lt_of_lt_of_le (by decide : 0 < 48) hge48
      have hba1 : src.toByteArray.data.toList = done ++ UInt8.ofNat d.toNat :: utf8Bytes rest := by
        rw [hba, utf8Bytes_cons, henc]; rfl
      have hhas := textHasOneBased_true src done (utf8Bytes rest) (UInt8.ofNat d.toNat) hba1
      have hcc := textCharCodeOneBased_at src done (utf8Bytes rest) (UInt8.ofNat d.toNat) hposD hba1
      have hdgNat : isDigitNat (UInt8.ofNat d.toNat).toNat = true := by rw [hbnat]; exact hdg
      have hnvNextPos : 0 < nv.val * 10 + (d.toNat - 48) := Nat.add_pos_left (Nat.mul_pos nv.pos (by decide)) _
      let nvNext : Count := ⟨nv.val * 10 + (d.toNat - 48), hnvNextPos⟩
      have hbaNext : src.toByteArray.data.toList = (done ++ [UInt8.ofNat d.toNat]) ++ utf8Bytes rest := by
        rw [list_append_assoc]; exact hba1
      have hlenNext : (done ++ [UInt8.ofNat d.toNat]).length = done.length + 1 := by
        rw [list_len_append]; rfl
      obtain ⟨endBytes, readEnd, hposEnd, hbaEnd, hwRest⟩ := ih (done ++ [UInt8.ofNat d.toNat]) nvNext hbaNext hnn.2
      rw [hlenNext] at hwRest
      refine ⟨endBytes, readEnd, hposEnd, hbaEnd, ?_⟩
      have hbody : EvStmts (numEnv src true nv bHdr done.length acc) io numLoopBody
          (.next (("db", .vCount ⟨(UInt8.ofNat d.toNat).toNat, hposD⟩) :: numEnv src true nvNext bHdr (done.length + 1) acc) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
          (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
        refine evStmts_single_next_ss (evStmt_if_true_same_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_digit_byte ⟨(UInt8.ofNat d.toNat).toNat, hposD⟩ io; rw [hdgNat] at this; exact this))
          ?_ rfl)
        apply bool_cases_sh (d.toNat == 48)
        · intro h48
          have hd48 : d.toNat = 48 := of_decide_eq_true h48
          have hnvEq : countMul nv ⟨10, by decide⟩ = nvNext := by
            apply Count.mk.inj_iff.mpr
            change nv.val * 10 = nv.val * 10 + (d.toNat - 48)
            rw [hd48]; exact (Nat.add_zero _).symm
          refine evStmts_cons_next (evStmt_if_true_same_ss
            (env2 := ("db", .vCount ⟨(UInt8.ofNat d.toNat).toNat, hposD⟩) :: numEnv src true nvNext bHdr done.length acc)
            (io2 := io)
            (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat d.toNat).toNat == 48), io) = _; rw [hbnat, h48]))
            (evStmts_cons_next (evStmt_set (evExpr_pure (by change Except.ok (SFTVal.vCount (countMul nv ⟨10, _⟩), io) = _; rw [hnvEq])) rfl) (evStmts_nil _ _))
            rfl) ?_
          exact evStmts_pure rfl
        · intro hn48
          have hgt48 : 48 < (UInt8.ofNat d.toNat).toNat := by
            rw [hbnat]
            cases Nat.eq_or_lt_of_le hge48 with
            | inl he => exact False.elim (by rw [← he] at hn48; exact Bool.noConfusion hn48)
            | inr hlt => exact hlt
          have hsub : countSubGuarded ⟨(UInt8.ofNat d.toNat).toNat, hposD⟩ ⟨48, by decide⟩ =
              Except.ok ⟨d.toNat - 48, nat_sub_pos_of_lt_ss (by rw [← hbnat]; exact hgt48)⟩ := by
            unfold countSubGuarded; rw [dite_eq_left hgt48]
            exact congrArg Except.ok (Count.mk.inj_iff.mpr (by change (UInt8.ofNat d.toNat).toNat - 48 = d.toNat - 48; rw [hbnat]))
          have hnvEq : countAdd (countMul nv ⟨10, by decide⟩) ⟨d.toNat - 48, nat_sub_pos_of_lt_ss (by rw [← hbnat]; exact hgt48)⟩ = nvNext :=
            Count.mk.inj_iff.mpr rfl
          refine evStmts_cons_next (evStmt_if_false_same_ss
            (env2 := ("db", .vCount ⟨(UInt8.ofNat d.toNat).toNat, hposD⟩) :: numEnv src true nvNext bHdr done.length acc)
            (io2 := io)
            (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat d.toNat).toNat == 48), io) = _; rw [hbnat, hn48]))
            (evStmts_cons_next (evStmt_set (evExpr_bin (evExpr_pure rfl) (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
              (by change (match countSubGuarded _ _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hsub]))
              (by change Except.ok (SFTVal.vCount (countAdd _ _)) = _; rw [hnvEq])) rfl) (evStmts_nil _ _))
            rfl) ?_
          exact evStmts_pure rfl
      refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
      exact hwRest
    · intro hndg
      rw [hndg, ite_false_sh]; dsimp only
      obtain ⟨b0, restB, henc, hpos0, hasc, hnonasc⟩ := firstByte_of_nonNul_char d hnn.1
      have hba1 : src.toByteArray.data.toList = done ++ b0 :: (restB ++ utf8Bytes rest) := by
        rw [hba, utf8Bytes_cons, henc]; rfl
      have hhas := textHasOneBased_true src done (restB ++ utf8Bytes rest) b0 hba1
      have hcc := textCharCodeOneBased_at src done (restB ++ utf8Bytes rest) b0 hpos0 hba1
      have hndgB : isDigitNat b0.toNat = false := by
        cases hlt : decide (d.toNat ≤ 127) with
        | true => rw [(hasc (of_decide_eq_true hlt)).1]; exact hndg
        | false => exact isDigitNat_ge128 (hnonasc (of_decide_eq_false hlt))
      refine ⟨done, false, nv.pos, hba, ?_⟩
      have hbody : EvStmts (numEnv src true nv bHdr done.length acc) io numLoopBody
          (.next (("db", .vCount ⟨b0.toNat, hpos0⟩) :: numEnv src false nv bHdr done.length acc) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
          (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
        exact evStmts_single_next_ss (evStmt_if_false_same_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_digit_byte ⟨b0.toNat, hpos0⟩ io; rw [hndgB] at this; exact this))
          (evStmts_pure rfl) rfl)
      refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
      exact evWhile_false (evExpr_pure rfl)

private def wordLoopCond : Expr :=
  .eBin .bAnd (.eVar "reading_w") (.eBin .bTextHas (.eVar "src") (.eVar "pos"))

private def wordLoopBody : List Stmt :=
  [.sLet "wb" (.eBin .bCharCode (.eVar "src") (.eVar "pos")),
   .sIf (.eCall "is_word_byte" [.eVar "wb"])
     [.sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩))]
     [.sSet "reading_w" (.eBool false)]]

private def wordEnv (src : String) (reading : Bool) (startP : Nat) (bHdr : Count) (pos : Nat) (acc : List Token) : Env :=
  [("reading_w", .vBool reading), ("start_p", .vCount ⟨startP + 1, Nat.succ_pos _⟩), ("b", .vCount bHdr),
   ("acc", encToks acc), ("pos", .vCount ⟨pos + 1, Nat.succ_pos _⟩), ("src", .vText src)]

private theorem ev_word_while (src : String) (io : IOState) (startP : Nat) (bHdr : Count) (acc : List Token) :
    ∀ (rem : List Char) (done : List UInt8),
      src.toByteArray.data.toList = done ++ utf8Bytes rem →
      AllNonNulChars rem →
      let tw := takeWordChars rem
      ∃ (readEnd : Bool),
        src.toByteArray.data.toList = (done ++ utf8Bytes tw.1) ++ utf8Bytes tw.2 ∧
        EvWhile wordLoopCond wordLoopBody
          (wordEnv src true startP bHdr done.length acc) io
          (.next (wordEnv src readEnd startP bHdr (done ++ utf8Bytes tw.1).length acc) io) := by
  intro rem
  induction rem with
  | nil =>
    intro done hba _
    have hsz : src.toByteArray.size = done.length := by
      change src.toByteArray.data.toList.length = _
      rw [hba, utf8Bytes_nil, list_append_nil]
    have hhasF : textHasOneBased src ⟨done.length + 1, Nat.succ_pos _⟩ = false := by
      rw [← hsz]; exact textHasOneBased_false src
    dsimp only; rw [takeWordChars_nil_ss]; dsimp only
    refine ⟨true, by rw [utf8Bytes_nil, list_append_nil]; exact hba, ?_⟩
    rw [utf8Bytes_nil, list_append_nil]
    exact evWhile_false (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhasF]; rfl))
  | cons ch rest ih =>
    intro done hba hnn
    dsimp only
    rw [takeWordChars_cons_ss]
    apply bool_cases_sh (isIdentContChar ch)
    · intro hw
      rw [hw, ite_true_sh]; dsimp only
      have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii ch (isIdentContChar_ascii hw)
      have hposW : 0 < (UInt8.ofNat ch.toNat).toNat := by rw [hbnat]; exact Nat.pos_of_ne_zero hnn.1
      have hba1 : src.toByteArray.data.toList = done ++ UInt8.ofNat ch.toNat :: utf8Bytes rest := by
        rw [hba, utf8Bytes_cons, henc]; rfl
      have hhas := textHasOneBased_true src done (utf8Bytes rest) (UInt8.ofNat ch.toNat) hba1
      have hcc := textCharCodeOneBased_at src done (utf8Bytes rest) (UInt8.ofNat ch.toNat) hposW hba1
      have hwNat : isWordNat (UInt8.ofNat ch.toNat).toNat = true := by rw [hbnat]; exact hw
      have hbaNext : src.toByteArray.data.toList = (done ++ [UInt8.ofNat ch.toNat]) ++ utf8Bytes rest := by
        rw [list_append_assoc]; exact hba1
      have hlenNext : (done ++ [UInt8.ofNat ch.toNat]).length = done.length + 1 := by
        rw [list_len_append]; rfl
      obtain ⟨readEnd, hbaEnd, hwRest⟩ := ih (done ++ [UInt8.ofNat ch.toNat]) hbaNext hnn.2
      rw [hlenNext] at hwRest
      have hbaEnd' : src.toByteArray.data.toList = (done ++ utf8Bytes (ch :: (takeWordChars rest).1)) ++ utf8Bytes (takeWordChars rest).2 := by
        rw [utf8Bytes_cons, henc, ← list_append_assoc]; exact hbaEnd
      have hlenEq : (done ++ utf8Bytes (ch :: (takeWordChars rest).1)).length =
          ((done ++ [UInt8.ofNat ch.toNat]) ++ utf8Bytes (takeWordChars rest).1).length := by
        rw [utf8Bytes_cons, henc, list_append_assoc]
      refine ⟨readEnd, hbaEnd', ?_⟩
      rw [hlenEq]
      have hbody : EvStmts (wordEnv src true startP bHdr done.length acc) io wordLoopBody
          (.next (("wb", .vCount ⟨(UInt8.ofNat ch.toNat).toNat, hposW⟩) :: wordEnv src true startP bHdr (done.length + 1) acc) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
          (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
        exact evStmts_single_next_ss (evStmt_if_true_same_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_word_byte ⟨(UInt8.ofNat ch.toNat).toNat, hposW⟩ io; rw [hwNat] at this; exact this))
          (evStmts_pure rfl) rfl)
      refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
      exact hwRest
    · intro hnw
      rw [hnw, ite_false_sh]; dsimp only
      obtain ⟨b0, restB, henc, hpos0, hasc, hnonasc⟩ := firstByte_of_nonNul_char ch hnn.1
      have hba1 : src.toByteArray.data.toList = done ++ b0 :: (restB ++ utf8Bytes rest) := by
        rw [hba, utf8Bytes_cons, henc]; rfl
      have hhas := textHasOneBased_true src done (restB ++ utf8Bytes rest) b0 hba1
      have hcc := textCharCodeOneBased_at src done (restB ++ utf8Bytes rest) b0 hpos0 hba1
      have hnwB : isWordNat b0.toNat = false := by
        cases hlt : decide (ch.toNat ≤ 127) with
        | true => rw [(hasc (of_decide_eq_true hlt)).1]; exact hnw
        | false => exact isWordNat_ge128 (hnonasc (of_decide_eq_false hlt))
      refine ⟨false, by rw [utf8Bytes_nil, list_append_nil]; exact hba, ?_⟩
      rw [utf8Bytes_nil, list_append_nil]
      have hbody : EvStmts (wordEnv src true startP bHdr done.length acc) io wordLoopBody
          (.next (("wb", .vCount ⟨b0.toNat, hpos0⟩) :: wordEnv src false startP bHdr done.length acc) io) := by
        refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
          (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
        exact evStmts_single_next_ss (evStmt_if_false_same_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_word_byte ⟨b0.toNat, hpos0⟩ io; rw [hnwB] at this; exact this))
          (evStmts_pure rfl) rfl)
      refine evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (true && textHasOneBased src _), io) = _; rw [hhas]; rfl)) hbody ?_
      exact evWhile_false (evExpr_pure rfl)

private theorem allNonNul_of_suffix {a b : List Char} (h : AllNonNulChars (a ++ b)) : AllNonNulChars b := by
  induction a with
  | nil => exact h
  | cons _ xs ih => exact ih h.2

private theorem skipLineComment_preserves_nonNul :
    ∀ (cs after : List Char), AllNonNulChars cs → skipLineComment cs = Except.ok after → AllNonNulChars after
  | [], _, _, h => by cases h; trivial
  | c :: cs, after, hnn, h => by
    change (if (c.toNat == 0) = true then Except.error _ else if (c.toNat == 10) = true then Except.ok cs else skipLineComment cs) = _ at h
    apply bool_cases_sh (c.toNat == 0)
    · intro h0; rw [h0, ite_true_sh] at h; cases h
    · intro hn0; rw [hn0, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 10)
      · intro h10; rw [h10, ite_true_sh] at h; cases h; exact hnn.2
      · intro hn10; rw [hn10, ite_false_sh] at h; exact skipLineComment_preserves_nonNul cs after hnn.2 h

private theorem lexStringAux_preserves_nonNul (fuel : Nat) :
    ∀ (cs acc : List Char) (s : String) (after : List Char),
      AllNonNulChars cs → lexStringAux fuel cs acc = Except.ok (s, after) → AllNonNulChars after := by
  induction fuel with
  | zero => intro _ _ _ _ _ h; cases h
  | succ f ih =>
    intro cs acc s after hnn h
    cases cs with
    | nil => cases h
    | cons c rest =>
      change (if (c.toNat == 0) = true then Except.error _
        else if (c.toNat == 34) = true then Except.ok (String.ofList acc.reverse, rest)
        else if (c.toNat == 92) = true then
          match rest with
          | [] => Except.error _
          | esc :: after0 =>
            if (esc.toNat == 110) = true then lexStringAux f after0 (Char.ofNat 10 :: acc)
            else if (esc.toNat == 116) = true then lexStringAux f after0 (Char.ofNat 9 :: acc)
            else if (esc.toNat == 34) = true then lexStringAux f after0 (Char.ofNat 34 :: acc)
            else if (esc.toNat == 92) = true then lexStringAux f after0 (Char.ofNat 92 :: acc)
            else Except.error _
        else lexStringAux f rest (c :: acc)) = Except.ok (s, after) at h
      apply bool_cases_sh (c.toNat == 0); · intro h0; rw [h0, ite_true_sh] at h; cases h
      intro hn0; rw [hn0, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 34); · intro h34; rw [h34, ite_true_sh] at h; cases h; exact hnn.2
      intro hn34; rw [hn34, ite_false_sh] at h
      apply bool_cases_sh (c.toNat == 92)
      · intro h92; rw [h92, ite_true_sh] at h
        cases rest with | nil => cases h | cons esc after0 =>
          (try dsimp only at h)
          apply bool_cases_sh (esc.toNat == 110); · intro e; rw [e, ite_true_sh] at h; exact ih after0 _ s after hnn.2.2 h
          intro e; rw [e, ite_false_sh] at h
          apply bool_cases_sh (esc.toNat == 116); · intro e2; rw [e2, ite_true_sh] at h; exact ih after0 _ s after hnn.2.2 h
          intro e2; rw [e2, ite_false_sh] at h
          apply bool_cases_sh (esc.toNat == 34); · intro e3; rw [e3, ite_true_sh] at h; exact ih after0 _ s after hnn.2.2 h
          intro e3; rw [e3, ite_false_sh] at h
          apply bool_cases_sh (esc.toNat == 92); · intro e4; rw [e4, ite_true_sh] at h; exact ih after0 _ s after hnn.2.2 h
          intro e4; rw [e4, ite_false_sh] at h; cases h
      · intro hn92; rw [hn92, ite_false_sh] at h; exact ih rest (c :: acc) s after hnn.2 h

private theorem takeDigitChars_preserves_nonNul :
    ∀ (cs : List Char), AllNonNulChars cs → AllNonNulChars (takeDigitChars cs).2
  | [], _ => trivial
  | c :: rest, hnn => by
    change AllNonNulChars (if isDigitChar c = true then let res := takeDigitChars rest; (c :: res.1, res.2) else ([], c :: rest)).2
    cases isDigitChar c with
    | true => exact takeDigitChars_preserves_nonNul rest hnn.2
    | false => exact hnn

private theorem takeWordChars_preserves_nonNul :
    ∀ (cs : List Char), AllNonNulChars cs → AllNonNulChars (takeWordChars cs).2
  | [], _ => trivial
  | c :: rest, hnn => by
    change AllNonNulChars (if isIdentContChar c = true then let res := takeWordChars rest; (c :: res.1, res.2) else ([], c :: rest)).2
    cases isIdentContChar c with
    | true => exact takeWordChars_preserves_nonNul rest hnn.2
    | false => exact hnn

private theorem ev_lex_while (src : String) (io : IOState) (fuel : Nat) :
    ∀ (rem : List Char) (done : List UInt8) (acc ts : List Token),
      src.toByteArray.data.toList = done ++ utf8Bytes rem →
      AllNonNulChars rem →
      lexCharsAux fuel rem acc = Except.ok ts →
      EvWhile lexLoopCond lexLoopBody
        (lexEnv src done.length acc) io
        (.next (lexEnv src src.toByteArray.size ts.reverse) io) := by
  induction fuel with
  | zero =>
    intro rem done acc ts hba _ h
    cases rem with
    | cons _ _ => cases h
    | nil =>
      cases h
      have hsz : src.toByteArray.size = done.length := by
        change src.toByteArray.data.toList.length = _
        rw [hba, utf8Bytes_nil, list_append_nil]
      have hrev : acc.reverse.reverse = acc := by
        induction acc with | nil => rfl | cons x xs iha => rw [list_reverse_cons, list_reverse_append, iha]; rfl
      rw [hsz, hrev]
      have hhasF : textHasOneBased src ⟨done.length + 1, Nat.succ_pos _⟩ = false := by
        rw [← hsz]; exact textHasOneBased_false src
      exact evWhile_false (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src _), io) = _; rw [hhasF]))
  | succ f ih =>
    intro rem done acc ts hba hnn h
    cases rem with
    | nil =>
      cases h
      have hsz : src.toByteArray.size = done.length := by
        change src.toByteArray.data.toList.length = _
        rw [hba, utf8Bytes_nil, list_append_nil]
      have hrev : acc.reverse.reverse = acc := by
        induction acc with | nil => rfl | cons x xs iha => rw [list_reverse_cons, list_reverse_append, iha]; rfl
      rw [hsz, hrev]
      have hhasF : textHasOneBased src ⟨done.length + 1, Nat.succ_pos _⟩ = false := by
        rw [← hsz]; exact textHasOneBased_false src
      exact evWhile_false (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src _), io) = _; rw [hhasF]))
    | cons c rest =>
      rw [lexCharsAux_cons_step] at h
      have hn0 : (c.toNat == 0) = false := decide_eq_false hnn.1
      rw [hn0, ite_false_sh] at h
      -- Every accepted starting character c is ASCII (c.toNat ≤ 127)
      have hcAscii : c.toNat ≤ 127 := by
        apply bool_cases_sh (isSpaceChar c); · intro hs; exact isSpaceChar_ascii hs
        intro hns; rw [hns, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 35); · intro h35; rw [of_decide_eq_true h35]; decide
        intro hn35; rw [hn35, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 45); · intro h45; rw [h45, ite_true_sh] at h; cases h
        intro hn45; rw [hn45, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 46); · intro h46; rw [of_decide_eq_true h46]; decide
        intro hn46; rw [hn46, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 44); · intro h44; rw [of_decide_eq_true h44]; decide
        intro hn44; rw [hn44, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 40); · intro h40; rw [of_decide_eq_true h40]; decide
        intro hn40; rw [hn40, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 41); · intro h41; rw [of_decide_eq_true h41]; decide
        intro hn41; rw [hn41, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 39); · intro h39; rw [of_decide_eq_true h39]; decide
        intro hn39; rw [hn39, ite_false_sh] at h
        apply bool_cases_sh (c.toNat == 34); · intro h34; rw [of_decide_eq_true h34]; decide
        intro hn34; rw [hn34, ite_false_sh] at h
        apply bool_cases_sh (isDigitChar c); · intro hd; exact isDigitChar_ascii hd
        intro hnd; rw [hnd, ite_false_sh] at h
        apply bool_cases_sh (isAlphaChar c); · intro ha; exact isAlphaChar_ascii ha
        intro hna; rw [hna, ite_false_sh] at h; cases h
      have ⟨henc, hbnat⟩ := utf8EncodeChar_ascii c hcAscii
      have hposC : 0 < (UInt8.ofNat c.toNat).toNat := by rw [hbnat]; exact Nat.pos_of_ne_zero hnn.1
      let bC : Count := ⟨(UInt8.ofNat c.toNat).toNat, hposC⟩
      have hba1 : src.toByteArray.data.toList = done ++ UInt8.ofNat c.toNat :: utf8Bytes rest := by
        rw [hba, utf8Bytes_cons, henc]; rfl
      have hhas := textHasOneBased_true src done (utf8Bytes rest) (UInt8.ofNat c.toNat) hba1
      have hcc := textCharCodeOneBased_at src done (utf8Bytes rest) (UInt8.ofNat c.toNat) hposC hba1
      have hbaStep1 : src.toByteArray.data.toList = (done ++ [UInt8.ofNat c.toNat]) ++ utf8Bytes rest := by
        rw [list_append_assoc]; exact hba1
      have hlenStep1 : (done ++ [UInt8.ofNat c.toNat]).length = done.length + 1 := by
        rw [list_len_append]; rfl
      have stepOuter : ∀ (posNext : Nat) (accNext : List Token),
          EvStmt (("b", .vCount bC) :: lexEnv src done.length acc) io
            (nthStmt 1 lexLoopBody)
            (.next (("b", .vCount bC) :: lexEnv src posNext accNext) io) →
          EvWhile lexLoopCond lexLoopBody (lexEnv src posNext accNext) io
            (.next (lexEnv src src.toByteArray.size ts.reverse) io) →
          EvWhile lexLoopCond lexLoopBody (lexEnv src done.length acc) io
            (.next (lexEnv src src.toByteArray.size ts.reverse) io) := by
        intro posNext accNext hif hcont
        have hbody : EvStmts (lexEnv src done.length acc) io lexLoopBody
            (.next (("b", .vCount bC) :: lexEnv src posNext accNext) io) := by
          refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
            (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc]))) ?_
          exact evStmts_cons_next hif (evStmts_nil _ _)
        exact evWhile_true_next (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src _), io) = _; rw [hhas])) hbody hcont
      -- Branch 1: whitespace
      apply bool_cases_sh (isSpaceChar c)
      · intro hsp; rw [hsp, ite_true_sh] at h
        have hspB : isSpaceNat bC.val = true := by change isSpaceNat (UInt8.ofNat c.toNat).toNat = true; rw [hbnat]; exact hsp
        refine stepOuter (done.length + 1) acc ?_ (by rw [← hlenStep1]; exact ih rest (done ++ [UInt8.ofNat c.toNat]) acc ts hbaStep1 hnn.2 h)
        exact evStmt_if_true_same_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_space_byte bC io; rw [hspB] at this; exact this))
          (evStmts_pure rfl) rfl
      intro hnsp; rw [hnsp, ite_false_sh] at h
      have hnspB : isSpaceNat bC.val = false := by change isSpaceNat (UInt8.ofNat c.toNat).toNat = false; rw [hbnat]; exact hnsp
      -- Branch 2: '#' comment
      apply bool_cases_sh (c.toNat == 35)
      · intro h35; rw [h35, ite_true_sh] at h
        cases hsk : skipLineComment rest with
        | error _ => rw [hsk] at h; cases h
        | ok after =>
          rw [hsk] at h
          obtain ⟨cmtBytes, inCmtEnd, hbaAfter, hwCmt⟩ := ev_cmt_while src io bC acc rest (done ++ [UInt8.ofNat c.toNat]) after hbaStep1 hsk
          rw [hlenStep1] at hwCmt
          have hcont := ih after ((done ++ [UInt8.ofNat c.toNat]) ++ cmtBytes) acc ts hbaAfter (skipLineComment_preserves_nonNul rest after hnn.2 hsk) h
          refine stepOuter ((done ++ [UInt8.ofNat c.toNat]) ++ cmtBytes).length acc ?_ hcont
          refine evStmt_if_false_same_ss (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_space_byte bC io; rw [hnspB] at this; exact this)) ?_ rfl
          exact evStmts_single_if_true_drop1_ss
            (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 35), io) = _; rw [hbnat, h35])) (by
              refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              exact evStmts_cons_next (evStmt_while hwCmt) (evStmts_nil _ _)) rfl
      intro hn35; rw [hn35, ite_false_sh] at h
      -- Branch '-': rejected by Lexer.lex
      apply bool_cases_sh (c.toNat == 45)
      · intro h45; rw [h45, ite_true_sh] at h; cases h
      intro hn45; rw [hn45, ite_false_sh] at h
      -- Helper to peel off space + '#' + single-char punctuation branches cleanly
      have hskip2 : ∀ {tb eb env2},
          EvStmts (("b", .vCount bC) :: lexEnv src done.length acc) io eb (.next env2 io) →
          env2.length = (("b", .vCount bC) :: lexEnv src done.length acc).length →
          EvStmt (("b", .vCount bC) :: lexEnv src done.length acc) io
            (.sIf (.eCall "is_space_byte" [.eVar "b"]) tb
              [.sIf (.eBin .bEq (.eVar "b") (.eCount ⟨35, by decide⟩))
                 [.sSet "pos" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩)),
                  .sLet "in_cmt" (.eBool true),
                  .sWhile cmtLoopCond cmtLoopBody]
                 eb]) (.next env2 io) := by
        intro tb eb env2 heb hlen
        refine evStmt_if_false_same_ss (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
          (by have := ev_is_space_byte bC io; rw [hnspB] at this; exact this)) ?_ hlen.symm
        exact evStmts_single_next_ss (evStmt_if_false_same_ss
          (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 35), io) = _; rw [hbnat, hn35]))
          heb hlen.symm)
      -- Branch 3: '.' (46)
      apply bool_cases_sh (c.toNat == 46)
      · intro h46; rw [h46, ite_true_sh] at h
        refine stepOuter (done.length + 1) (.tDot :: acc) ?_ (by rw [← hlenStep1]; exact ih rest (done ++ [UInt8.ofNat c.toNat]) (.tDot :: acc) ts hbaStep1 hnn.2 h)
        refine hskip2 ?_ rfl
        exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 46), io) = _; rw [hbnat, h46])) (evStmts_pure rfl) rfl)
      intro hn46; rw [hn46, ite_false_sh] at h
      -- Branch 4: ',' (44)
      apply bool_cases_sh (c.toNat == 44)
      · intro h44; rw [h44, ite_true_sh] at h
        refine stepOuter (done.length + 1) (.tComma :: acc) ?_ (by rw [← hlenStep1]; exact ih rest (done ++ [UInt8.ofNat c.toNat]) (.tComma :: acc) ts hbaStep1 hnn.2 h)
        refine hskip2 ?_ rfl
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 46), io) = _; rw [hbnat, hn46])) ?_ rfl)
        exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 44), io) = _; rw [hbnat, h44])) (evStmts_pure rfl) rfl)
      intro hn44; rw [hn44, ite_false_sh] at h
      -- Branch 5: '(' (40)
      apply bool_cases_sh (c.toNat == 40)
      · intro h40; rw [h40, ite_true_sh] at h
        refine stepOuter (done.length + 1) (.tLParen :: acc) ?_ (by rw [← hlenStep1]; exact ih rest (done ++ [UInt8.ofNat c.toNat]) (.tLParen :: acc) ts hbaStep1 hnn.2 h)
        refine hskip2 ?_ rfl
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 46), io) = _; rw [hbnat, hn46])) ?_ rfl)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 44), io) = _; rw [hbnat, hn44])) ?_ rfl)
        exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 40), io) = _; rw [hbnat, h40])) (evStmts_pure rfl) rfl)
      intro hn40; rw [hn40, ite_false_sh] at h
      -- Branch 6: ')' (41)
      apply bool_cases_sh (c.toNat == 41)
      · intro h41; rw [h41, ite_true_sh] at h
        refine stepOuter (done.length + 1) (.tRParen :: acc) ?_ (by rw [← hlenStep1]; exact ih rest (done ++ [UInt8.ofNat c.toNat]) (.tRParen :: acc) ts hbaStep1 hnn.2 h)
        refine hskip2 ?_ rfl
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 46), io) = _; rw [hbnat, hn46])) ?_ rfl)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 44), io) = _; rw [hbnat, hn44])) ?_ rfl)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 40), io) = _; rw [hbnat, hn40])) ?_ rfl)
        exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 41), io) = _; rw [hbnat, h41])) (evStmts_pure rfl) rfl)
      intro hn41; rw [hn41, ite_false_sh] at h
      -- Branch 7: possessive 's (39)
      apply bool_cases_sh (c.toNat == 39)
      · intro h39; rw [h39, ite_true_sh] at h
        cases rest with
        | nil => cases h
        | cons sc after =>
          (try dsimp only at h)
          apply bool_cases_sh (sc.toNat == 115)
          · intro h115; rw [h115, ite_true_sh] at h
            have hsc115 : sc.toNat = 115 := of_decide_eq_true h115
            have ⟨hencS, hbnatS⟩ := utf8EncodeChar_ascii sc (by rw [hsc115]; decide)
            have hposS : 0 < (UInt8.ofNat sc.toNat).toNat := by rw [hbnatS, hsc115]; decide
            have hba2 : src.toByteArray.data.toList = (done ++ [UInt8.ofNat c.toNat]) ++ UInt8.ofNat sc.toNat :: utf8Bytes after := by
              rw [hbaStep1, utf8Bytes_cons, hencS]; rfl
            have hhas2 : textHasOneBased src ⟨done.length + 1 + 1, Nat.succ_pos _⟩ = true := by
              rw [← hlenStep1]; exact textHasOneBased_true src _ (utf8Bytes after) (UInt8.ofNat sc.toNat) hba2
            have hcc2 : textCharCodeOneBased src ⟨done.length + 1 + 1, Nat.succ_pos _⟩ = Except.ok ⟨(UInt8.ofNat sc.toNat).toNat, hposS⟩ := by
              rw [← hlenStep1]; exact textCharCodeOneBased_at src _ (utf8Bytes after) (UInt8.ofNat sc.toNat) hposS hba2
            have hbaStep2 : src.toByteArray.data.toList = (done ++ [UInt8.ofNat c.toNat, UInt8.ofNat sc.toNat]) ++ utf8Bytes after := by
              rw [hba2, list_append_assoc done [UInt8.ofNat c.toNat], list_append_assoc done [UInt8.ofNat c.toNat, UInt8.ofNat sc.toNat]]; rfl
            have hlenStep2 : (done ++ [UInt8.ofNat c.toNat, UInt8.ofNat sc.toNat]).length = done.length + 2 := by
              rw [list_len_append]; rfl
            refine stepOuter (done.length + 2) (.tAposS :: acc) ?_ (by rw [← hlenStep2]; exact ih after (done ++ [UInt8.ofNat c.toNat, UInt8.ofNat sc.toNat]) (.tAposS :: acc) ts hbaStep2 hnn.2.2 h)
            refine hskip2 ?_ rfl
            refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 46), io) = _; rw [hbnat, hn46])) ?_ rfl)
            refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 44), io) = _; rw [hbnat, hn44])) ?_ rfl)
            refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 40), io) = _; rw [hbnat, hn40])) ?_ rfl)
            refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 41), io) = _; rw [hbnat, hn41])) ?_ rfl)
            exact evStmts_single_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 39), io) = _; rw [hbnat, h39])) (by
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              exact evStmts_single_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src ⟨done.length + 1 + 1, _⟩), io) = _; rw [hhas2])) (by
                refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                  (by change (match textCharCodeOneBased src ⟨done.length + 1 + 1, _⟩ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc2]))) ?_
                exact evStmts_single_next_ss (evStmt_if_true_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat sc.toNat).toNat == 115), io) = _; rw [hbnatS, h115])) (evStmts_pure rfl) rfl)) rfl) rfl
          · intro hn115; rw [hn115, ite_false_sh] at h; cases h
      intro hn39; rw [hn39, ite_false_sh] at h
      -- Helper to skip space, '#', '.', ',', '(', ')', ''', '-' (8 outer false branches)
      have hskip8 : ∀ {env2},
          EvStmts (("b", .vCount bC) :: lexEnv src done.length acc) io
            (peelIfElse 8 [nthStmt 1 lexLoopBody])
            (.next env2 io) →
          env2.length = (("b", .vCount bC) :: lexEnv src done.length acc).length →
          EvStmt (("b", .vCount bC) :: lexEnv src done.length acc) io
            (nthStmt 1 lexLoopBody)
            (.next env2 io) := by
        intro env2 heb8 hlen
        refine hskip2 ?_ hlen
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 46), io) = _; rw [hbnat, hn46])) ?_ hlen.symm)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 44), io) = _; rw [hbnat, hn44])) ?_ hlen.symm)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 40), io) = _; rw [hbnat, hn40])) ?_ hlen.symm)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 41), io) = _; rw [hbnat, hn41])) ?_ hlen.symm)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 39), io) = _; rw [hbnat, hn39])) ?_ hlen.symm)
        exact evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 45), io) = _; rw [hbnat, hn45])) heb8 hlen.symm)
      -- Branch 9: '"' string literal (34)
      apply bool_cases_sh (c.toNat == 34)
      · intro h34; rw [h34, ite_true_sh] at h
        cases hs : lexStringAux (rest.length + 1) rest [] with
        | error _ => rw [hs] at h; cases h
        | ok p =>
          rw [hs, prod_eta_ss p] at h; (try dsimp only at h)
          have hbaStr0 : src.toByteArray.data.toList = (done ++ [UInt8.ofNat c.toNat]) ++ utf8Bytes [] ++ utf8Bytes rest := by
            rw [utf8Bytes_nil, list_append_nil]; exact hbaStep1
          obtain ⟨endBytes, endSeg, endParts, hbaEnd, hlitEnd, hwStr⟩ :=
            ev_str_while src io bC acc (rest.length + 1) rest (done ++ [UInt8.ofNat c.toNat]) [] [] [] p.1 p.2 hbaStr0 rfl hs
          change EvWhile strLoopCond strLoopBody (strEnv src false (done ++ [UInt8.ofNat c.toNat]).length [] bC ((done ++ [UInt8.ofNat c.toNat]).length + 0) acc) io _ at hwStr
          rw [Nat.add_zero, hlenStep1] at hwStr
          have hcont := ih p.2 endBytes (.tText p.1 :: acc) ts hbaEnd (lexStringAux_preserves_nonNul _ _ [] p.1 p.2 hnn.2 hs) h
          refine stepOuter endBytes.length (.tText p.1 :: acc) ?_ hcont
          refine hskip8 ?_ rfl
          exact evStmts_single_if_true_drop4_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 34), io) = _; rw [hbnat, h34])) (by
            refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_while hwStr) ?_
            refine evStmts_skip_if (evExpr_pure rfl) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_un (evExpr_pure rfl) (by
              change (match extractTextVals ((endParts.map SFTVal.vText).reverse) with | Except.error e => Except.error e | Except.ok ss => Except.ok (SFTVal.vText (textJoinList ss))) = Except.ok (SFTVal.vText p.1)
              rw [← list_map_reverse SFTVal.vText endParts, extractTextVals_map]
              dsimp only; rw [textJoinList_eq_foldr, hlitEnd]))) ?_
            exact evStmts_pure rfl) rfl
      intro hn34; rw [hn34, ite_false_sh] at h
      -- Branch 10: positive Count literal (isDigitChar c)
      apply bool_cases_sh (isDigitChar c)
      · intro hdg; rw [hdg, ite_true_sh] at h
        apply bool_cases_sh (c.toNat == 48)
        · intro h48; rw [h48, ite_true_sh] at h; cases h
        intro hn48; rw [hn48, ite_false_sh] at h; (try dsimp only at h)
        have ⟨hge48, _⟩ := isDigitChar_bounds hdg
        have hgt48 : 48 < (UInt8.ofNat c.toNat).toNat := by
          rw [hbnat]
          cases Nat.eq_or_lt_of_le hge48 with
          | inl he => exact False.elim (by rw [← he] at hn48; exact Bool.noConfusion hn48)
          | inr hlt => exact hlt
        have hposInit : 0 < c.toNat - 48 := nat_sub_pos_of_lt_ss (by rw [← hbnat]; exact hgt48)
        let nvInit : Count := ⟨c.toNat - 48, hposInit⟩
        have hsubInit : countSubGuarded bC ⟨48, by decide⟩ = Except.ok nvInit := by
          unfold countSubGuarded; rw [dite_eq_left hgt48]
          exact congrArg Except.ok (Count.mk.inj_iff.mpr (by change (UInt8.ofNat c.toNat).toNat - 48 = c.toNat - 48; rw [hbnat]))
        have hdgB : isDigitNat bC.val = true := by change isDigitNat (UInt8.ofNat c.toNat).toNat = true; rw [hbnat]; exact hdg
        have htdEq : takeDigitChars (c :: rest) = (c :: (takeDigitChars rest).1, (takeDigitChars rest).2) := by
          change (if isDigitChar c = true then let res := takeDigitChars rest; (c :: res.1, res.2) else _) = _
          rw [hdg, ite_true_sh]
        rw [htdEq] at h; dsimp only at h
        obtain ⟨endBytes, readEnd, hposFinal, hbaEnd, hwNum⟩ :=
          ev_num_while src io bC acc rest (done ++ [UInt8.ofNat c.toNat]) nvInit hbaStep1 hnn.2
        rw [hlenStep1] at hwNum
        have hdigEq : digitsToNat (c :: (takeDigitChars rest).1) 0 = digitsToNat (takeDigitChars rest).1 nvInit.val := by
          change digitsToNat (takeDigitChars rest).1 (0 * 10 + (c.toNat - 48)) = _
          rw [Nat.zero_mul, Nat.zero_add]
        let cntFinal : Count := ⟨digitsToNat (takeDigitChars rest).1 nvInit.val, hposFinal⟩
        have hmkCnt : mkCount? (digitsToNat (c :: (takeDigitChars rest).1) 0) = some cntFinal := by
          rw [hdigEq]; unfold mkCount?; rw [dite_eq_left hposFinal]
        have hremNN := takeDigitChars_preserves_nonNul rest hnn.2
        -- Prove both the float-check skip and lexCharsAux continuation across the 4 cases of (takeDigitChars rest).2
        have hfloatAndCont :
            EvStmt (("reading_num", .vBool readEnd) :: ("num_val", .vCount cntFinal) :: ("b", .vCount bC) :: lexEnv src endBytes.length acc) io
              (.sIf (.eBin .bTextHas (.eVar "src") (.eVar "pos"))
                [.sLet "maybe_dot" (.eBin .bCharCode (.eVar "src") (.eVar "pos")),
                 .sIf (.eBin .bEq (.eVar "maybe_dot") (.eCount ⟨46, by decide⟩))
                   [.sLet "after_dot" (.eBin .bAdd (.eVar "pos") (.eCount ⟨1, by decide⟩)),
                    .sIf (.eBin .bTextHas (.eVar "src") (.eVar "after_dot"))
                      [.sLet "frac_b" (.eBin .bCharCode (.eVar "src") (.eVar "after_dot")),
                       .sIf (.eCall "is_digit_byte" [.eVar "frac_b"])
                         [.sReturn (.eChoice "LexRes" "LexErr" [.eText "SFT forbids floating-point literals"])] []] []] []] [])
              (.next (("reading_num", .vBool readEnd) :: ("num_val", .vCount cntFinal) :: ("b", .vCount bC) :: lexEnv src endBytes.length acc) io) ∧
            lexCharsAux f (takeDigitChars rest).2 (.tCount cntFinal :: acc) = Except.ok ts := by
          cases hrem : (takeDigitChars rest).2 with
          | nil =>
            rw [hrem] at h hbaEnd; rw [hmkCnt] at h
            have hsz : src.toByteArray.size = endBytes.length := by
              change src.toByteArray.data.toList.length = _
              rw [hbaEnd, utf8Bytes_nil, list_append_nil]
            have hhasF : textHasOneBased src ⟨endBytes.length + 1, Nat.succ_pos _⟩ = false := by
              rw [← hsz]; exact textHasOneBased_false src
            exact ⟨evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src _), io) = _; rw [hhasF])) (evStmts_nil _ _) rfl, h⟩
          | cons nextCh afterDot =>
            rw [hrem] at h hbaEnd hremNN; dsimp only at h
            apply bool_cases_sh (nextCh.toNat == 46)
            · intro h46; rw [h46, ite_true_sh] at h
              have hn46v : nextCh.toNat = 46 := of_decide_eq_true h46
              have ⟨hencD, hbnatD⟩ := utf8EncodeChar_ascii nextCh (by rw [hn46v]; decide)
              have hposDot : 0 < (UInt8.ofNat nextCh.toNat).toNat := by rw [hbnatD, hn46v]; decide
              have hbaD : src.toByteArray.data.toList = endBytes ++ UInt8.ofNat nextCh.toNat :: utf8Bytes afterDot := by
                rw [hbaEnd, utf8Bytes_cons, hencD]; rfl
              have hhasD := textHasOneBased_true src endBytes (utf8Bytes afterDot) (UInt8.ofNat nextCh.toNat) hbaD
              have hccD := textCharCodeOneBased_at src endBytes (utf8Bytes afterDot) (UInt8.ofNat nextCh.toNat) hposDot hbaD
              cases afterDot with
              | nil =>
                rw [hmkCnt] at h
                have hsz2 : src.toByteArray.size = endBytes.length + 1 := by
                  change src.toByteArray.data.toList.length = _
                  rw [hbaD, utf8Bytes_nil, list_len_append]; rfl
                have hhasF2 : textHasOneBased src ⟨endBytes.length + 1 + 1, Nat.succ_pos _⟩ = false := by
                  rw [← hsz2]; exact textHasOneBased_false src
                refine ⟨?_, h⟩
                exact evStmt_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src _), io) = _; rw [hhasD])) (by
                  refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                    (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hccD]))) ?_
                  exact evStmts_single_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat nextCh.toNat).toNat == 46), io) = _; rw [hbnatD, h46])) (by
                    refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                    exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src ⟨endBytes.length + 1 + 1, _⟩), io) = _; rw [hhasF2])) (evStmts_nil _ _)) rfl) rfl
              | cons d2 afterD2 =>
                (try dsimp only at h)
                apply bool_cases_sh (isDigitChar d2)
                · intro hd2; rw [hd2, ite_true_sh] at h; cases h
                · intro hnd2; rw [hnd2, ite_false_sh] at h; rw [hmkCnt] at h
                  obtain ⟨b2, restB2, henc2, hpos2, hasc2, hnonasc2⟩ := firstByte_of_nonNul_char d2 hremNN.2.1
                  have hbaD2 : src.toByteArray.data.toList = (endBytes ++ [UInt8.ofNat nextCh.toNat]) ++ b2 :: (restB2 ++ utf8Bytes afterD2) := by
                    rw [hbaD, utf8Bytes_cons, henc2, list_append_assoc endBytes [UInt8.ofNat nextCh.toNat]]; rfl
                  have hlenE1 : (endBytes ++ [UInt8.ofNat nextCh.toNat]).length = endBytes.length + 1 := by
                    rw [list_len_append]; rfl
                  have hhasD2 : textHasOneBased src ⟨endBytes.length + 1 + 1, Nat.succ_pos _⟩ = true := by
                    rw [← hlenE1]; exact textHasOneBased_true src _ _ b2 hbaD2
                  have hccD2 : textCharCodeOneBased src ⟨endBytes.length + 1 + 1, Nat.succ_pos _⟩ = Except.ok ⟨b2.toNat, hpos2⟩ := by
                    rw [← hlenE1]; exact textCharCodeOneBased_at src _ _ b2 hpos2 hbaD2
                  have hnd2B : isDigitNat b2.toNat = false := by
                    cases hlt : decide (d2.toNat ≤ 127) with
                    | true => rw [(hasc2 (of_decide_eq_true hlt)).1]; exact hnd2
                    | false => exact isDigitNat_ge128 (hnonasc2 (of_decide_eq_false hlt))
                  refine ⟨?_, h⟩
                  exact evStmt_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src _), io) = _; rw [hhasD])) (by
                    refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                      (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hccD]))) ?_
                    exact evStmts_single_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat nextCh.toNat).toNat == 46), io) = _; rw [hbnatD, h46])) (by
                      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                      exact evStmts_single_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src ⟨endBytes.length + 1 + 1, _⟩), io) = _; rw [hhasD2])) (by
                        refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                          (by change (match textCharCodeOneBased src ⟨endBytes.length + 1 + 1, _⟩ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hccD2]))) ?_
                        exact evStmts_skip_if (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
                          (by have := ev_is_digit_byte ⟨b2.toNat, hpos2⟩ io; rw [hnd2B] at this; exact this)) (evStmts_nil _ _)) rfl) rfl) rfl
            · intro hn46; rw [hn46, ite_false_sh] at h; rw [hmkCnt] at h
              obtain ⟨b0, restB0, henc0, hpos0, hasc0, hnonasc0⟩ := firstByte_of_nonNul_char nextCh hremNN.1
              have hba0 : src.toByteArray.data.toList = endBytes ++ b0 :: (restB0 ++ utf8Bytes afterDot) := by
                rw [hbaEnd, utf8Bytes_cons, henc0]; rfl
              have hhas0 := textHasOneBased_true src endBytes (restB0 ++ utf8Bytes afterDot) b0 hba0
              have hcc0 := textCharCodeOneBased_at src endBytes (restB0 ++ utf8Bytes afterDot) b0 hpos0 hba0
              have hn46B : (b0.toNat == 46) = false := by
                cases hlt : decide (nextCh.toNat ≤ 127) with
                | true => rw [(hasc0 (of_decide_eq_true hlt)).1]; exact hn46
                | false =>
                  have hge := hnonasc0 (of_decide_eq_false hlt)
                  exact decide_eq_false (fun heq => by rw [heq] at hge; exact Nat.not_lt_of_ge hge (by decide))
              refine ⟨?_, h⟩
              exact evStmt_if_true_drop1_ss (evExpr_pure (by change Except.ok (SFTVal.vBool (textHasOneBased src _), io) = _; rw [hhas0])) (by
                refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
                  (by change (match textCharCodeOneBased src _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hcc0]))) ?_
                exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (b0.toNat == 46), io) = _; rw [hn46B])) (evStmts_nil _ _)) rfl
        have hcont := ih (takeDigitChars rest).2 endBytes (.tCount cntFinal :: acc) ts hbaEnd hremNN hfloatAndCont.2
        refine stepOuter endBytes.length (.tCount cntFinal :: acc) ?_ hcont
        refine hskip8 ?_ rfl
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 34), io) = _; rw [hbnat, hn34])) ?_ rfl)
        exact evStmts_single_if_true_drop2_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_digit_byte bC io; rw [hdgB] at this; exact this)) (by
            refine evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 48), io) = _; rw [hbnat, hn48])) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
              (by change (match countSubGuarded bC ⟨48, _⟩ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hsubInit]))) ?_
            refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_while hwNum) ?_
            refine evStmts_cons_next hfloatAndCont.1 ?_
            exact evStmts_pure rfl) rfl
      intro hndg; rw [hndg, ite_false_sh] at h
      have hndgB : isDigitNat bC.val = false := by change isDigitNat (UInt8.ofNat c.toNat).toNat = false; rw [hbnat]; exact hndg
      -- Branch 11: identifier / word (isAlphaChar c)
      apply bool_cases_sh (isAlphaChar c)
      · intro hal; rw [hal, ite_true_sh] at h; (try dsimp only at h)
        have halB : isAlphaNat bC.val = true := by change isAlphaNat (UInt8.ofNat c.toNat).toNat = true; rw [hbnat]; exact hal
        have htwEq : takeWordChars (c :: rest) = (c :: (takeWordChars rest).1, (takeWordChars rest).2) := by
          change (if isIdentContChar c = true then let res := takeWordChars rest; (c :: res.1, res.2) else _) = _
          have hic : isIdentContChar c = true := by unfold isIdentContChar; rw [hal]; rfl
          rw [hic, ite_true_sh]
        rw [htwEq] at h; dsimp only at h
        obtain ⟨readEnd, hbaEnd, hwWord⟩ :=
          ev_word_while src io done.length bC acc rest (done ++ [UInt8.ofNat c.toNat]) hbaStep1 hnn.2
        rw [hlenStep1] at hwWord
        let wChars := c :: (takeWordChars rest).1
        have hbaSlice : src.toByteArray.data.toList = done ++ utf8Bytes wChars ++ utf8Bytes (takeWordChars rest).2 := by
          rw [utf8Bytes_cons, henc, ← list_append_assoc]; exact hbaEnd
        have hposW := utf8Bytes_cons_pos_ss c (takeWordChars rest).1
        have hlenEnd : ((done ++ [UInt8.ofNat c.toNat]) ++ utf8Bytes (takeWordChars rest).1).length = done.length + (utf8Bytes wChars).length := by
          rw [list_append_assoc]; change (done ++ ([UInt8.ofNat c.toNat] ++ utf8Bytes (takeWordChars rest).1)).length = _
          rw [list_len_append, utf8Bytes_cons, henc]
        rw [hlenEnd] at hwWord
        have hsubW := countSubGuarded_add_ss done.length (utf8Bytes wChars).length hposW
        have hsliceW := textSliceOneBased_utf8 src done (utf8Bytes wChars) (utf8Bytes (takeWordChars rest).2) wChars hposW hbaSlice rfl
        have hcont := ih (takeWordChars rest).2 (done ++ utf8Bytes wChars) (.tWord (String.ofList wChars) :: acc) ts hbaSlice (takeWordChars_preserves_nonNul rest hnn.2) h
        rw [list_len_append] at hcont
        refine stepOuter (done.length + (utf8Bytes wChars).length) (.tWord (String.ofList wChars) :: acc) ?_ hcont
        refine hskip8 ?_ rfl
        refine evStmts_single_next_ss (evStmt_if_false_same_ss (evExpr_pure (by change Except.ok (SFTVal.vBool ((UInt8.ofNat c.toNat).toNat == 34), io) = _; rw [hbnat, hn34])) ?_ rfl)
        refine evStmts_single_next_ss (evStmt_if_false_same_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_digit_byte bC io; rw [hndgB] at this; exact this)) ?_ rfl)
        exact evStmts_single_if_true_drop4_ss
          (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))
            (by have := ev_is_alpha_byte bC io; rw [halB] at this; exact this)) (by
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_set (evExpr_pure rfl) rfl) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_while hwWord) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
              (by change (match countSubGuarded _ _ with | Except.error e => Except.error e | Except.ok c => Except.ok (SFTVal.vCount c)) = _; rw [hsubW]))) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_pure (by
              change (match evalTextSlice (SFTVal.vText src) (SFTVal.vCount _) (SFTVal.vCount _) with | Except.error e => Except.error e | Except.ok res => Except.ok (res, io)) = _
              dsimp only [evalTextSlice]; rw [hsliceW]))) ?_
            exact evStmts_pure rfl) rfl
      · intro hnal; rw [hnal, ite_false_sh] at h; cases h

/-- **Stage 1 Universal Lexer Equivalence Theorem (Zero Axioms, Full Unicode)**:
    For EVERY FoldProse source string `src` accepted by `Lexer.lex`, the self-hosted compiler's
    `lex_source` returns `LexOk (encToks ts)` with the exact same token stream `ts`. -/
theorem ev_lex_source (src : String) (ts : List Token) (h : Lexer.lex src = Except.ok ts) :
    EvPureCall "lex_source" [.vText src] (.vChoice "LexRes" "LexOk" [encToks ts]) := fun io => by
  have hnn : AllNonNulChars (SFT.Host.Text.chars src) := lex_ok_no_nul src ts h
  have hba0 : src.toByteArray.data.toList = [] ++ utf8Bytes (SFT.Host.Text.chars src) :=
    strBytes_eq_utf8Bytes src
  have hw := ev_lex_while src io ((SFT.Host.Text.chars src).length + 1) (SFT.Host.Text.chars src) [] [] ts hba0 hnn h
  refine evCall_of_body lkFn_lex_source rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while hw) ?_
  refine evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) ?_) (evExprList_nil _ _))))
  change Except.ok (SFTVal.vList (List.reverse (ts.reverse.map encTok))) = Except.ok (encToks ts)
  rw [← list_map_reverse encTok ts.reverse]
  rw [list_reverse_reverse_ss]; rfl

/-! ### 4. Complete Self-Hosted Compiler Driver (`ev_main`) & Headline Fixpoint Theorems -/

theorem ev_main (src : String) (ast checked : Program)
    (hp : parseSource src = Except.ok ast)
    (hc : checkProgram ast = Except.ok checked) :
    EvCall "main" [] (emptyIO [] src)
      (.vCount countOne, ⟨[encodeProgram (compileProgram checked)], [], src⟩) := by
  unfold parseSource at hp
  cases hl : Lexer.lex src with
  | error _ => rw [hl] at hp; cases hp
  | ok ts =>
    rw [hl] at hp; (try dsimp only at hp)
    have hnnToks : ToksNoNul ts := lex_ok_toks_noNul src ts hl
    have hnnAst : ProgNoNul ast := parseTokens_preserves_noNul ts ast hnnToks hp
    have hnnChk : ProgNoNul checked := checkProgram_preserves_noNul ast checked hnnAst hc
    refine evCall_of_body lkFn_main rfl ?_
    refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_lex_source src ts hl (emptyIO [] src)))) ?_
    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_parse_program ts ast hp (emptyIO [] src)))) ?_
    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_check_program ast checked hc (emptyIO [] src)))) ?_
    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
    refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_emit_program_bc checked hnnChk (emptyIO [] src)))) ?_
    refine evStmts_cons_next (evStmt_say (evExpr_pure rfl)) ?_
    exact evStmts_cons_ret (evStmt_ret (evExpr_pure rfl))

/-- **Headline Theorem 1 — Universal Source-Semantics Self-Host Equivalence (Zero Axioms)**:
    For EVERY valid FoldProse source program `src` (full multi-byte UTF-8) with
    `parseSource src = .ok ast` and `checkProgram ast = .ok checked`, evaluating the
    self-hosted compiler `selfHostCompilerNorm` on `src` returns exit count `1` and outputs
    the exact reference Lean `.sftbc` bytecode `encodeProgram (compileProgram checked)`. -/
theorem selfHost_eval_sound (src : String) (ast checked : Program)
    (hp : parseSource src = Except.ok ast)
    (hc : checkProgram ast = Except.ok checked) :
    ∃ f0, ∀ f, f0 ≤ f →
      evalProgram selfHostCompilerNorm f (emptyIO [] src) =
        Except.ok ⟨.vCount countOne, [encodeProgram (compileProgram checked)], []⟩ := by
  obtain ⟨f0, hf0⟩ := ev_main src ast checked hp hc
  refine ⟨f0, fun f hf => ?_⟩
  unfold evalProgram
  change (match evalCallFuel selfHostFns f "main" [] (emptyIO [] src) with
    | Except.error e => Except.error e
    | Except.ok (v, ioFinal) => Except.ok (EvalOutcome.mk v ioFinal.outputRev.reverse ioFinal.inputLines)) = _
  rw [hf0 f hf]; rfl

/-- Canonical Stage 1 `SFT-VM` compiled self-hosted compiler. -/
def stage1VM : VMProgram := compileProgram selfHostCompilerNorm

/-- Canonical Stage 1 `.sftbc` bytecode wire string of the self-hosted compiler. -/
def stage1BC : String := encodeProgram stage1VM

/-- Decoding `stage1BC` recovers `stage1VM` identically (zero axioms). -/
theorem stage1BC_decode : decodeProgram stage1BC = Except.ok stage1VM :=
  decodeProgram_encodeProgram_universal stage1VM selfHostCompiler_wfVM

private theorem compileSource_of_parse_check (src : String) (ast checked : Program)
    (hp : parseSource src = Except.ok ast)
    (hc : checkProgram ast = Except.ok checked) :
    compileSource src = Except.ok (encodeProgram (compileProgram checked)) := by
  unfold compileSource compileSourceToVM
  rw [hp]; dsimp only
  rw [hc]

/-- **Headline Theorem 2 — Universal Stage 1 `SFT-VM` Compiler Equivalence (Zero Axioms)**:
    Decoding the canonical `.sftbc` wire artifact `stage1BC` and running it on `SFT-VM`
    with ANY valid FoldProse source `src` produces the EXACT same `.sftbc` bytecode as
    the reference Lean compiler `encodeProgram (compileProgram checked)`. -/
theorem selfHost_stage1_vm_sound (src : String) (ast checked : Program)
    (hp : parseSource src = Except.ok ast)
    (hc : checkProgram ast = Except.ok checked) :
    ∃ f0, ∀ f, f0 ≤ f →
      (match decodeProgram stage1BC with
       | Except.error e => Except.error e
       | Except.ok vmp => runVM vmp f (emptyIO [] src)) =
        Except.ok ⟨.vCount countOne, [encodeProgram (compileProgram checked)], []⟩ := by
  obtain ⟨f0, hf0⟩ := selfHost_eval_sound src ast checked hp hc
  refine ⟨f0, fun f hf => ?_⟩
  have h := compile_encodeProgram_decodeProgram_run_sound selfHostCompilerNorm f (emptyIO [] src) selfHostCompiler_wfVM
  have hdec : decodeProgram (encodeProgram (compileProgram selfHostCompilerNorm)) = Except.ok (compileProgram selfHostCompilerNorm) := stage1BC_decode
  rw [stage1BC_decode]
  rw [hdec] at h
  exact h.trans (hf0 f hf)

private theorem selfHost_fixpoint_of_parts (src bc : String) (ast checked : Program)
    (hp : parseSource src = Except.ok ast)
    (hc : checkProgram ast = Except.ok checked)
    (hbc : encodeProgram (compileProgram checked) = bc)
    (hvm : ∃ f0, ∀ f, f0 ≤ f →
      (match decodeProgram bc with
       | Except.error e => Except.error e
       | Except.ok vmp => runVM vmp f (emptyIO [] src)) =
        Except.ok ⟨.vCount countOne, [encodeProgram (compileProgram checked)], []⟩) :
    compileSource src = Except.ok bc ∧
    ∃ f0, ∀ f, f0 ≤ f →
      (match decodeProgram bc with
       | Except.error e => Except.error e
       | Except.ok vmp => runVM vmp f (emptyIO [] src)) =
        Except.ok ⟨.vCount countOne, [bc], []⟩ := by
  have hcs := compileSource_of_parse_check src ast checked hp hc
  rw [hbc] at hcs hvm
  exact ⟨hcs, hvm⟩

/-- **Headline Theorem 3 — Machine-Checked Zero-Axiom Self-Hosting Fixpoint Theorem**:
    1. Compiling the canonical plain-English Fluid Prose source `selfHostSource` via the
       reference Lean compiler `Compiler.compileSource` produces `Except.ok stage1BC`.
    2. Decoding `stage1BC` and executing it on `SFT-VM` with `selfHostSource` as input
       produces `[stage1BC]` identically (`stage1BC = stage2BC = stage3BC`). -/
theorem selfHost_fixpoint_theorem :
    compileSource selfHostSource = Except.ok stage1BC ∧
    ∃ f0, ∀ f, f0 ≤ f →
      (match decodeProgram stage1BC with
       | Except.error e => Except.error e
       | Except.ok vmp => runVM vmp f (emptyIO [] selfHostSource)) =
        Except.ok ⟨.vCount countOne, [stage1BC], []⟩ :=
  have hp : parseSource selfHostSource = Except.ok selfHostCompiler :=
    parseSource_emitProgram_universal selfHostCompiler selfHostCompiler_wfProse
  selfHost_fixpoint_of_parts selfHostSource stage1BC selfHostCompiler selfHostCompilerNorm
    hp selfHostCompiler_checks rfl
    (selfHost_stage1_vm_sound selfHostSource selfHostCompiler selfHostCompilerNorm hp selfHostCompiler_checks)

/-- Abstract `k`-th iterated self-compilation helper (parametric so Lean never reduces concrete `stage1BC`). -/
def iteratedStageAux (src initBC : String) (fuel : Nat) : Nat → Except String String
  | 0 => Except.ok initBC
  | k + 1 =>
    match iteratedStageAux src initBC fuel k with
    | Except.error e => Except.error e
    | Except.ok prevBC =>
      match decodeProgram prevBC with
      | Except.error e => Except.error e
      | Except.ok vmp =>
        match runVM vmp fuel (emptyIO [] src) with
        | Except.error e => Except.error e
        | Except.ok out =>
          match out.output with
          | [nextBC] => Except.ok nextBC
          | [] => Except.error "self-host compiler produced empty output"
          | _ :: _ :: _ => Except.error "self-host compiler produced multiple outputs"

private theorem iteratedStageAux_fixpoint (src initBC : String) (vmp : VMProgram)
    (hdec : decodeProgram initBC = Except.ok vmp) (f : Nat)
    (hrun : (match decodeProgram initBC with
             | Except.error e => Except.error e
             | Except.ok v => runVM v f (emptyIO [] src)) =
            Except.ok ⟨.vCount countOne, [initBC], []⟩) :
    ∀ k : Nat, iteratedStageAux src initBC f k = Except.ok initBC := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    change (match iteratedStageAux src initBC f k with
      | Except.error e => Except.error e
      | Except.ok prevBC =>
        match decodeProgram prevBC with
        | Except.error e => Except.error e
        | Except.ok v =>
          match runVM v f (emptyIO [] src) with
          | Except.error e => Except.error e
          | Except.ok out =>
            match out.output with
            | [nextBC] => Except.ok nextBC
            | [] => Except.error "self-host compiler produced empty output"
            | _ :: _ :: _ => Except.error "self-host compiler produced multiple outputs") = Except.ok initBC
    rw [ih]; dsimp only
    rw [hdec] at hrun ⊢
    dsimp only at hrun ⊢
    rw [hrun]

/-- **Corollary — Arbitrary-Generation Self-Hosting Fixpoint (`stage_k = stage1BC` for all `k`)**:
    Defines the `k`-th iterated self-compilation bytecode `iteratedStageBC fuel k` starting
    from `stage1BC` and proves that for sufficient fuel `f0`, EVERY generation `k : Nat`
    produces `Except.ok stage1BC` identically (zero axioms). -/
def iteratedStageBC (fuel : Nat) (k : Nat) : Except String String :=
  iteratedStageAux selfHostSource stage1BC fuel k

theorem selfHost_fixpoint_iterated :
    ∃ f0, ∀ f, f0 ≤ f → ∀ k : Nat, iteratedStageBC f k = Except.ok stage1BC := by
  obtain ⟨_, f0, hf0⟩ := selfHost_fixpoint_theorem
  exact ⟨f0, fun f hf => iteratedStageAux_fixpoint selfHostSource stage1BC stage1VM stage1BC_decode f (hf0 f hf)⟩

end SFT.Applications.FoldProse.SelfHostSoundness
