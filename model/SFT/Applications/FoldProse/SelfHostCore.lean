import SFT.Applications.FoldProse.SelfHostCompiler

/-!
# FoldProse Layer 12f: Fuel-Polymorphic Self-Host Semantics, AST Encodings & UTF-8 Lemmas

Zero-axiom constructive foundation for machine-checked equivalence of the self-hosted
FoldProse compiler (`SelfHostCompiler.selfHostCompilerNorm`):
1. Fuel monotonicity (`evalCallFuel_mono`, `evalWhileFuel_mono`) and stepping lemmas.
2. Fuel-polymorphic combinator algebra (`EvExpr`, `EvStmt`, `EvStmts`, `EvWhile`, `EvCall`,
   `EvPureCall`) eliminating manual fuel arithmetic across all 86 compiler functions.
3. Exact `SFTVal` encodings of every FoldProse AST/token/type/context schema and proof of
   `valBeq_encFType : valBeq (encFType t1) (encFType t2) = ftypeBeq t1 t2`.
4. Full multi-byte UTF-8 byte-slice & `textJoinList` correspondence lemmas.
-/

namespace SFT.Applications.FoldProse.SelfHostCore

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
open SFT.Applications.FoldProse.Compiler
open SFT.Applications.FoldProse.CodecSoundness
open SFT.Applications.FoldProse.CheckerSoundness
open SFT.Applications.FoldProse.ProseSoundness
open SFT.Applications.FoldProse.SelfHostCompiler

/-! ### 1. Constructive Arithmetic, Bool, List & String Helpers -/

def natMax (a b : Nat) : Nat := if a ≤ b then b else a

theorem nat_le_max_left (a b : Nat) : a ≤ natMax a b := by
  unfold natMax
  cases h : decide (a ≤ b) with
  | true =>
    have hle : a ≤ b := of_decide_eq_true h
    rw [ite_eq_left hle]; exact hle
  | false =>
    have hnle : ¬ (a ≤ b) := of_decide_eq_false h
    rw [ite_eq_right hnle]; exact Nat.le_refl a

theorem nat_le_max_right (a b : Nat) : b ≤ natMax a b := by
  unfold natMax
  cases h : decide (a ≤ b) with
  | true =>
    have hle : a ≤ b := of_decide_eq_true h
    rw [ite_eq_left hle]; exact Nat.le_refl b
  | false =>
    have hnle : ¬ (a ≤ b) := of_decide_eq_false h
    rw [ite_eq_right hnle]
    cases Nat.lt_or_ge b a with
    | inl hlt => exact Nat.le_of_lt hlt
    | inr hge => exact False.elim (hnle hge)

theorem bool_cases_sh {P : Prop} (b : Bool) (ht : b = true → P) (hf : b = false → P) : P := by
  cases b with
  | true => exact ht rfl
  | false => exact hf rfl

theorem ite_true_sh {α : Sort u} (a b : α) : (if (true = true) then a else b) = a := rfl
theorem ite_false_sh {α : Sort u} (a b : α) : (if (false = true) then a else b) = b := rfl

theorem list_append_nil {α : Type} : ∀ (xs : List α), xs ++ [] = xs
  | [] => rfl
  | x :: xs => congrArg (List.cons x) (list_append_nil xs)

theorem list_append_assoc {α : Type} : ∀ (a b c : List α), (a ++ b) ++ c = a ++ (b ++ c)
  | [], _, _ => rfl
  | x :: xs, b, c => congrArg (List.cons x) (list_append_assoc xs b c)

theorem list_len_append {α : Type} : ∀ (a b : List α), (a ++ b).length = a.length + b.length
  | [], b => (Nat.zero_add b.length).symm
  | _ :: xs, b => (congrArg Nat.succ (list_len_append xs b)).trans (Nat.succ_add xs.length b.length).symm

theorem list_reverseAux_eq {α : Type} : ∀ (xs acc : List α), List.reverseAux xs acc = xs.reverse ++ acc
  | [], acc => rfl
  | x :: xs, acc => by
    change List.reverseAux xs (x :: acc) = List.reverseAux xs [x] ++ acc
    rw [list_reverseAux_eq xs (x :: acc), list_reverseAux_eq xs [x], list_append_assoc]
    rfl

theorem list_reverse_cons {α : Type} (x : α) (xs : List α) :
    (x :: xs).reverse = xs.reverse ++ [x] :=
  list_reverseAux_eq xs [x]

theorem list_reverse_append {α : Type} : ∀ (a b : List α), (a ++ b).reverse = b.reverse ++ a.reverse
  | [], b => (list_append_nil b.reverse).symm
  | x :: xs, b => by
    change (x :: (xs ++ b)).reverse = b.reverse ++ (x :: xs).reverse
    rw [list_reverse_cons, list_reverse_cons, list_reverse_append xs b, list_append_assoc]

theorem list_map_append {α β : Type} (f : α → β) :
    ∀ (a b : List α), (a ++ b).map f = a.map f ++ b.map f
  | [], _ => rfl
  | x :: xs, b => congrArg (List.cons (f x)) (list_map_append f xs b)

theorem list_map_reverse {α β : Type} (f : α → β) :
    ∀ (xs : List α), xs.reverse.map f = (xs.map f).reverse
  | [] => rfl
  | x :: xs => by
    rw [list_reverse_cons, list_map_append, list_map_reverse f xs]
    change (xs.map f).reverse ++ [f x] = (f x :: xs.map f).reverse
    rw [list_reverse_cons]

theorem list_drop_add {α : Type} : ∀ (n m : Nat) (xs : List α), (xs.drop n).drop m = xs.drop (n + m)
  | 0, m, xs => by rw [Nat.zero_add]; rfl
  | n + 1, m, [] => by rw [Nat.succ_add]; cases m <;> rfl
  | n + 1, m, _ :: xs => by
    rw [Nat.succ_add]
    exact list_drop_add n m xs

theorem list_drop_len_prefix {α : Type} : ∀ (p s : List α), (p ++ s).drop p.length = s
  | [], _ => rfl
  | _ :: p, s => list_drop_len_prefix p s

theorem envTrim_cons (outer : Env) (x : String × SFTVal) :
    envTrim outer.length (x :: outer) = outer := by
  unfold envTrim
  have hsub : outer.length + 1 - outer.length = 1 := by
    induction outer.length with
    | zero => rfl
    | succ k ih => rw [Nat.succ_add, Nat.succ_sub_succ_eq_sub]; exact ih
  change (x :: outer).drop (outer.length + 1 - outer.length) = outer
  rw [hsub]
  rfl

theorem envTrim_same (env : Env) : envTrim env.length env = env := by
  unfold envTrim
  have hsub : env.length - env.length = 0 := Nat.sub_self env.length
  rw [hsub]
  rfl

theorem envTrim_prefix (pre outer : Env) :
    envTrim outer.length (pre ++ outer) = outer := by
  unfold envTrim
  rw [list_len_append]
  have hsub : pre.length + outer.length - outer.length = pre.length := by
    induction outer.length with
    | zero => rfl
    | succ k ih => rw [Nat.add_succ, Nat.succ_sub_succ_eq_sub]; exact ih
  rw [hsub]
  exact list_drop_len_prefix pre outer

/-! ### 2. Zero-Axiom Fuel Monotonicity & Stepping Lemmas -/

theorem evalCallFuel_step (fns : List FnDef) (f : Nat) (fname : String) (args : List SFTVal) (io : IOState) :
    evalCallFuel fns (f + 1) fname args io =
      match lookupFn fns fname with
      | none => Except.error (strApp "unknown function at runtime: " fname)
      | some fn =>
        match envBindMany [] (fn.params.map Prod.fst) args with
        | Except.error err => Except.error err
        | Except.ok initEnv =>
          match evalStmtsWith (evalCallFuel fns f) (evalWhileFuel fns f) initEnv io fn.body with
          | Except.error err => Except.error err
          | Except.ok (.ret rv io1) => Except.ok (rv, io1)
          | Except.ok (.next _ _) => Except.error (strApp "function exited without Give back: " fname) := rfl

theorem evalWhileFuel_step (fns : List FnDef) (f : Nat) (cond : Expr) (body : List Stmt) (env : Env) (io : IOState) :
    evalWhileFuel fns (f + 1) cond body env io =
      match evalExprWith (evalCallFuel fns f) env io cond with
      | Except.error err => Except.error err
      | Except.ok (cv, io1) =>
        match cv with
        | .vBool false => Except.ok (.next env io1)
        | .vBool true =>
          match evalStmtsWith (evalCallFuel fns f) (evalWhileFuel fns f) env io1 body with
          | Except.error err => Except.error err
          | Except.ok (.ret rv io2) => Except.ok (.ret rv io2)
          | Except.ok (.next env2 io2) =>
            evalWhileFuel fns f cond body (envTrim env.length env2) io2
        | .vCount _ => Except.error "While condition requires Bool"
        | .vPart _ => Except.error "While condition requires Bool"
        | .vRatio _ => Except.error "While condition requires Bool"
        | .vScalar _ => Except.error "While condition requires Bool"
        | .vText _ => Except.error "While condition requires Bool"
        | .vList _ => Except.error "While condition requires Bool"
        | .vRecord _ _ => Except.error "While condition requires Bool"
        | .vChoice _ _ _ => Except.error "While condition requires Bool" := rfl

mutual
  theorem evalExprWith_mono {c1 c2 : CallFn}
      (hc : ∀ fn args io res, c1 fn args io = Except.ok res → c2 fn args io = Except.ok res)
      (env : Env) (io : IOState) :
      ∀ (e : Expr) (res : SFTVal × IOState),
        evalExprWith c1 env io e = Except.ok res → evalExprWith c2 env io e = Except.ok res
    | .eCount _, _, h => h
    | .ePart _, _, h => h
    | .eRatio _, _, h => h
    | .eEmptyOne, _, h => h
    | .eBool _, _, h => h
    | .eText _, _, h => h
    | .eEmptyList _, _, h => h
    | .eVar _, _, h => h
    | .eReadLine, _, h => h
    | .eReadSource, _, h => h
    | .eUn op a, res, h => by
      change (match evalExprWith c1 env io a with | Except.error err => Except.error err | Except.ok (v, io1) => match evalUnOp op v with | Except.error err => Except.error err | Except.ok rv => Except.ok (rv, io1)) = Except.ok res at h
      cases ha : evalExprWith c1 env io a with
      | error _ => rw [ha] at h; cases h
      | ok p =>
        rw [ha] at h
        change (match evalExprWith c2 env io a with | Except.error err => Except.error err | Except.ok (v, io1) => match evalUnOp op v with | Except.error err => Except.error err | Except.ok rv => Except.ok (rv, io1)) = Except.ok res
        rw [evalExprWith_mono hc env io a p ha]
        exact h
    | .eBin op l r, res, h => by
      change (match evalExprWith c1 env io l with | Except.error err => Except.error err | Except.ok (lv, io1) => match evalExprWith c1 env io1 r with | Except.error err => Except.error err | Except.ok (rv, io2) => match evalBinOp op lv rv with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io2)) = Except.ok res at h
      cases hl : evalExprWith c1 env io l with
      | error _ => rw [hl] at h; cases h
      | ok pl =>
        cases pl with | mk lv io1 =>
          rw [hl] at h; dsimp only at h
          cases hr : evalExprWith c1 env io1 r with
          | error _ => rw [hr] at h; cases h
          | ok pr =>
            cases pr with | mk rv io2 =>
              rw [hr] at h; dsimp only at h
              change (match evalExprWith c2 env io l with | Except.error err => Except.error err | Except.ok (lv', io1') => match evalExprWith c2 env io1' r with | Except.error err => Except.error err | Except.ok (rv', io2') => match evalBinOp op lv' rv' with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io2')) = Except.ok res
              rw [evalExprWith_mono hc env io l (lv, io1) hl]; dsimp only
              rw [evalExprWith_mono hc env io1 r (rv, io2) hr]; exact h
    | .eListSet xs p v, res, h => by
      change (match evalExprWith c1 env io xs with | Except.error err => Except.error err | Except.ok (xsv, io1) => match evalExprWith c1 env io1 p with | Except.error err => Except.error err | Except.ok (pv, io2) => match evalExprWith c1 env io2 v with | Except.error err => Except.error err | Except.ok (vv, io3) => match evalListSet xsv pv vv with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io3)) = Except.ok res at h
      cases h1 : evalExprWith c1 env io xs with
      | error _ => rw [h1] at h; cases h
      | ok p1 =>
        cases p1 with | mk xsv io1 =>
          rw [h1] at h; dsimp only at h
          cases h2 : evalExprWith c1 env io1 p with
          | error _ => rw [h2] at h; cases h
          | ok p2 =>
            cases p2 with | mk pv io2 =>
              rw [h2] at h; dsimp only at h
              cases h3 : evalExprWith c1 env io2 v with
              | error _ => rw [h3] at h; cases h
              | ok p3 =>
                cases p3 with | mk vv io3 =>
                  rw [h3] at h; dsimp only at h
                  change (match evalExprWith c2 env io xs with | Except.error err => Except.error err | Except.ok (xsv', io1') => match evalExprWith c2 env io1' p with | Except.error err => Except.error err | Except.ok (pv', io2') => match evalExprWith c2 env io2' v with | Except.error err => Except.error err | Except.ok (vv', io3') => match evalListSet xsv' pv' vv' with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io3')) = Except.ok res
                  rw [evalExprWith_mono hc env io xs (xsv, io1) h1]; dsimp only
                  rw [evalExprWith_mono hc env io1 p (pv, io2) h2]; dsimp only
                  rw [evalExprWith_mono hc env io2 v (vv, io3) h3]; exact h
    | .eTextSlice t s l, res, h => by
      change (match evalExprWith c1 env io t with | Except.error err => Except.error err | Except.ok (tv, io1) => match evalExprWith c1 env io1 s with | Except.error err => Except.error err | Except.ok (sv, io2) => match evalExprWith c1 env io2 l with | Except.error err => Except.error err | Except.ok (lv, io3) => match evalTextSlice tv sv lv with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io3)) = Except.ok res at h
      cases h1 : evalExprWith c1 env io t with
      | error _ => rw [h1] at h; cases h
      | ok p1 =>
        cases p1 with | mk tv io1 =>
          rw [h1] at h; dsimp only at h
          cases h2 : evalExprWith c1 env io1 s with
          | error _ => rw [h2] at h; cases h
          | ok p2 =>
            cases p2 with | mk sv io2 =>
              rw [h2] at h; dsimp only at h
              cases h3 : evalExprWith c1 env io2 l with
              | error _ => rw [h3] at h; cases h
              | ok p3 =>
                cases p3 with | mk lv io3 =>
                  rw [h3] at h; dsimp only at h
                  change (match evalExprWith c2 env io t with | Except.error err => Except.error err | Except.ok (tv', io1') => match evalExprWith c2 env io1' s with | Except.error err => Except.error err | Except.ok (sv', io2') => match evalExprWith c2 env io2' l with | Except.error err => Except.error err | Except.ok (lv', io3') => match evalTextSlice tv' sv' lv' with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io3')) = Except.ok res
                  rw [evalExprWith_mono hc env io t (tv, io1) h1]; dsimp only
                  rw [evalExprWith_mono hc env io1 s (sv, io2) h2]; dsimp only
                  rw [evalExprWith_mono hc env io2 l (lv, io3) h3]; exact h
    | .eRecord rn fs, res, h => by
      change (match evalFieldExprsWith c1 env io fs with | Except.error err => Except.error err | Except.ok (fvals, io1) => Except.ok (.vRecord rn fvals, io1)) = Except.ok res at h
      cases hf : evalFieldExprsWith c1 env io fs with
      | error _ => rw [hf] at h; cases h
      | ok p =>
        rw [hf] at h
        change (match evalFieldExprsWith c2 env io fs with | Except.error err => Except.error err | Except.ok (fvals, io1) => Except.ok (.vRecord rn fvals, io1)) = Except.ok res
        rw [evalFieldExprsWith_mono hc env io fs p hf]
        exact h
    | .eField t fn, res, h => by
      change (match evalExprWith c1 env io t with | Except.error err => Except.error err | Except.ok (tv, io1) => match evalGetField tv fn with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io1)) = Except.ok res at h
      cases ht : evalExprWith c1 env io t with
      | error _ => rw [ht] at h; cases h
      | ok p =>
        rw [ht] at h
        change (match evalExprWith c2 env io t with | Except.error err => Except.error err | Except.ok (tv, io1) => match evalGetField tv fn with | Except.error err => Except.error err | Except.ok out => Except.ok (out, io1)) = Except.ok res
        rw [evalExprWith_mono hc env io t p ht]
        exact h
    | .eChoice cn vn args, res, h => by
      change (match evalExprListWith c1 env io args with | Except.error err => Except.error err | Except.ok (vals, io1) => Except.ok (.vChoice cn vn vals, io1)) = Except.ok res at h
      cases ha : evalExprListWith c1 env io args with
      | error _ => rw [ha] at h; cases h
      | ok p =>
        rw [ha] at h
        change (match evalExprListWith c2 env io args with | Except.error err => Except.error err | Except.ok (vals, io1) => Except.ok (.vChoice cn vn vals, io1)) = Except.ok res
        rw [evalExprListWith_mono hc env io args p ha]
        exact h
    | .eCall fn args, res, h => by
      change (match evalExprListWith c1 env io args with | Except.error err => Except.error err | Except.ok (vals, io1) => c1 fn vals io1) = Except.ok res at h
      cases ha : evalExprListWith c1 env io args with
      | error _ => rw [ha] at h; cases h
      | ok p =>
        rw [ha] at h
        change (match evalExprListWith c2 env io args with | Except.error err => Except.error err | Except.ok (vals, io1) => c2 fn vals io1) = Except.ok res
        rw [evalExprListWith_mono hc env io args p ha]
        exact hc fn p.1 p.2 res h

  theorem evalFieldExprsWith_mono {c1 c2 : CallFn}
      (hc : ∀ fn args io res, c1 fn args io = Except.ok res → c2 fn args io = Except.ok res)
      (env : Env) (io : IOState) :
      ∀ (fs : List (String × Expr)) (res : List (String × SFTVal) × IOState),
        evalFieldExprsWith c1 env io fs = Except.ok res → evalFieldExprsWith c2 env io fs = Except.ok res
    | [], _, h => h
    | (k, e) :: rest, res, h => by
      change (match evalExprWith c1 env io e with | Except.error err => Except.error err | Except.ok (v, io1) => match evalFieldExprsWith c1 env io1 rest with | Except.error err => Except.error err | Except.ok (rv, io2) => Except.ok ((k, v) :: rv, io2)) = Except.ok res at h
      cases h1 : evalExprWith c1 env io e with
      | error _ => rw [h1] at h; cases h
      | ok p1 =>
        cases p1 with | mk v io1 =>
          rw [h1] at h; dsimp only at h
          cases h2 : evalFieldExprsWith c1 env io1 rest with
          | error _ => rw [h2] at h; cases h
          | ok p2 =>
            cases p2 with | mk rv io2 =>
              rw [h2] at h; dsimp only at h
              change (match evalExprWith c2 env io e with | Except.error err => Except.error err | Except.ok (v', io1') => match evalFieldExprsWith c2 env io1' rest with | Except.error err => Except.error err | Except.ok (rv', io2') => Except.ok ((k, v') :: rv', io2')) = Except.ok res
              rw [evalExprWith_mono hc env io e (v, io1) h1]; dsimp only
              rw [evalFieldExprsWith_mono hc env io1 rest (rv, io2) h2]; exact h

  theorem evalExprListWith_mono {c1 c2 : CallFn}
      (hc : ∀ fn args io res, c1 fn args io = Except.ok res → c2 fn args io = Except.ok res)
      (env : Env) (io : IOState) :
      ∀ (es : List Expr) (res : List SFTVal × IOState),
        evalExprListWith c1 env io es = Except.ok res → evalExprListWith c2 env io es = Except.ok res
    | [], _, h => h
    | e :: rest, res, h => by
      change (match evalExprWith c1 env io e with | Except.error err => Except.error err | Except.ok (v, io1) => match evalExprListWith c1 env io1 rest with | Except.error err => Except.error err | Except.ok (rv, io2) => Except.ok (v :: rv, io2)) = Except.ok res at h
      cases h1 : evalExprWith c1 env io e with
      | error _ => rw [h1] at h; cases h
      | ok p1 =>
        cases p1 with | mk v io1 =>
          rw [h1] at h; dsimp only at h
          cases h2 : evalExprListWith c1 env io1 rest with
          | error _ => rw [h2] at h; cases h
          | ok p2 =>
            cases p2 with | mk rv io2 =>
              rw [h2] at h; dsimp only at h
              change (match evalExprWith c2 env io e with | Except.error err => Except.error err | Except.ok (v', io1') => match evalExprListWith c2 env io1' rest with | Except.error err => Except.error err | Except.ok (rv', io2') => Except.ok (v' :: rv', io2')) = Except.ok res
              rw [evalExprWith_mono hc env io e (v, io1) h1]; dsimp only
              rw [evalExprListWith_mono hc env io1 rest (rv, io2) h2]; exact h
end

mutual
  theorem evalStmtWith_mono {c1 c2 : CallFn} {w1 w2 : WhileFn}
      (hc : ∀ fn args io res, c1 fn args io = Except.ok res → c2 fn args io = Except.ok res)
      (hw : ∀ c b env io res, w1 c b env io = Except.ok res → w2 c b env io = Except.ok res)
      (env : Env) (io : IOState) :
      ∀ (s : Stmt) (res : StmtRes),
        evalStmtWith c1 w1 env io s = Except.ok res → evalStmtWith c2 w2 env io s = Except.ok res
    | .sLet v e, res, h => by
      change (match evalExprWith c1 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => Except.ok (.next (envBind env v val) io1)) = Except.ok res at h
      cases he : evalExprWith c1 env io e with
      | error _ => rw [he] at h; cases h
      | ok p =>
        rw [he] at h
        change (match evalExprWith c2 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => Except.ok (.next (envBind env v val) io1)) = Except.ok res
        rw [evalExprWith_mono hc env io e p he]; exact h
    | .sSet v e, res, h => by
      change (match evalExprWith c1 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => match envSet env v val with | Except.error err => Except.error err | Except.ok env1 => Except.ok (.next env1 io1)) = Except.ok res at h
      cases he : evalExprWith c1 env io e with
      | error _ => rw [he] at h; cases h
      | ok p =>
        rw [he] at h
        change (match evalExprWith c2 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => match envSet env v val with | Except.error err => Except.error err | Except.ok env1 => Except.ok (.next env1 io1)) = Except.ok res
        rw [evalExprWith_mono hc env io e p he]; exact h
    | .sSay e, res, h => by
      change (match evalExprWith c1 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => Except.ok (.next env (ioSay io1 (showVal val)))) = Except.ok res at h
      cases he : evalExprWith c1 env io e with
      | error _ => rw [he] at h; cases h
      | ok p =>
        rw [he] at h
        change (match evalExprWith c2 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => Except.ok (.next env (ioSay io1 (showVal val)))) = Except.ok res
        rw [evalExprWith_mono hc env io e p he]; exact h
    | .sReturn e, res, h => by
      change (match evalExprWith c1 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => Except.ok (.ret val io1)) = Except.ok res at h
      cases he : evalExprWith c1 env io e with
      | error _ => rw [he] at h; cases h
      | ok p =>
        rw [he] at h
        change (match evalExprWith c2 env io e with | Except.error err => Except.error err | Except.ok (val, io1) => Except.ok (.ret val io1)) = Except.ok res
        rw [evalExprWith_mono hc env io e p he]; exact h
    | .sIf cond tb eb, res, h => by
      change (match evalExprWith c1 env io cond with
        | Except.error err => Except.error err
        | Except.ok (cv, io1) =>
          match cv with
          | .vBool true => match evalStmtsWith c1 w1 env io1 tb with | Except.error err => Except.error err | Except.ok (.ret rv io2) => Except.ok (.ret rv io2) | Except.ok (.next env2 io2) => Except.ok (.next (envTrim env.length env2) io2)
          | .vBool false => match evalStmtsWith c1 w1 env io1 eb with | Except.error err => Except.error err | Except.ok (.ret rv io2) => Except.ok (.ret rv io2) | Except.ok (.next env2 io2) => Except.ok (.next (envTrim env.length env2) io2)
          | .vCount _ => Except.error _ | .vPart _ => Except.error _ | .vRatio _ => Except.error _ | .vScalar _ => Except.error _
          | .vText _ => Except.error _ | .vList _ => Except.error _ | .vRecord _ _ => Except.error _ | .vChoice _ _ _ => Except.error _) = Except.ok res at h
      cases he : evalExprWith c1 env io cond with
      | error _ => rw [he] at h; cases h
      | ok p =>
        cases p with | mk cv io1 =>
          rw [he] at h; dsimp only at h
          change (match evalExprWith c2 env io cond with
            | Except.error err => Except.error err
            | Except.ok (cv', io1') =>
              match cv' with
              | .vBool true => match evalStmtsWith c2 w2 env io1' tb with | Except.error err => Except.error err | Except.ok (.ret rv io2) => Except.ok (.ret rv io2) | Except.ok (.next env2 io2) => Except.ok (.next (envTrim env.length env2) io2)
              | .vBool false => match evalStmtsWith c2 w2 env io1' eb with | Except.error err => Except.error err | Except.ok (.ret rv io2) => Except.ok (.ret rv io2) | Except.ok (.next env2 io2) => Except.ok (.next (envTrim env.length env2) io2)
              | .vCount _ => Except.error _ | .vPart _ => Except.error _ | .vRatio _ => Except.error _ | .vScalar _ => Except.error _
              | .vText _ => Except.error _ | .vList _ => Except.error _ | .vRecord _ _ => Except.error _ | .vChoice _ _ _ => Except.error _) = Except.ok res
          rw [evalExprWith_mono hc env io cond (cv, io1) he]; dsimp only
          cases cv with
          | vBool b =>
            cases b with
            | true =>
              cases hb : evalStmtsWith c1 w1 env io1 tb with
              | error _ => rw [hb] at h; cases h
              | ok sr => rw [hb] at h; rw [evalStmtsWith_mono hc hw env io1 tb sr hb]; exact h
            | false =>
              cases hb : evalStmtsWith c1 w1 env io1 eb with
              | error _ => rw [hb] at h; cases h
              | ok sr => rw [hb] at h; rw [evalStmtsWith_mono hc hw env io1 eb sr hb]; exact h
          | vCount _ => cases h
          | vPart _ => cases h
          | vRatio _ => cases h
          | vScalar _ => cases h
          | vText _ => cases h
          | vList _ => cases h
          | vRecord _ _ => cases h
          | vChoice _ _ _ => cases h
    | .sWhile cond body, res, h => hw cond body env io res h
    | .sCheck scrut arms, res, h => by
      change (match evalExprWith c1 env io scrut with
        | Except.error err => Except.error err
        | Except.ok (sv, io1) =>
          match sv with
          | .vChoice _ vname payload => evalCheckArmWith c1 w1 env io1 vname payload arms
          | .vCount _ => Except.error _ | .vPart _ => Except.error _ | .vRatio _ => Except.error _ | .vScalar _ => Except.error _
          | .vBool _ => Except.error _ | .vText _ => Except.error _ | .vList _ => Except.error _ | .vRecord _ _ => Except.error _) = Except.ok res at h
      cases he : evalExprWith c1 env io scrut with
      | error _ => rw [he] at h; cases h
      | ok p =>
        cases p with | mk sv io1 =>
          rw [he] at h; dsimp only at h
          change (match evalExprWith c2 env io scrut with
            | Except.error err => Except.error err
            | Except.ok (sv', io1') =>
              match sv' with
              | .vChoice _ vname payload => evalCheckArmWith c2 w2 env io1' vname payload arms
              | .vCount _ => Except.error _ | .vPart _ => Except.error _ | .vRatio _ => Except.error _ | .vScalar _ => Except.error _
              | .vBool _ => Except.error _ | .vText _ => Except.error _ | .vList _ => Except.error _ | .vRecord _ _ => Except.error _) = Except.ok res
          rw [evalExprWith_mono hc env io scrut (sv, io1) he]; dsimp only
          cases sv with
          | vChoice _ vn pay => exact evalCheckArmWith_mono hc hw env io1 vn pay arms res h
          | vCount _ => cases h
          | vPart _ => cases h
          | vRatio _ => cases h
          | vScalar _ => cases h
          | vBool _ => cases h
          | vText _ => cases h
          | vList _ => cases h
          | vRecord _ _ => cases h

  theorem evalStmtsWith_mono {c1 c2 : CallFn} {w1 w2 : WhileFn}
      (hc : ∀ fn args io res, c1 fn args io = Except.ok res → c2 fn args io = Except.ok res)
      (hw : ∀ c b env io res, w1 c b env io = Except.ok res → w2 c b env io = Except.ok res)
      (env : Env) (io : IOState) :
      ∀ (ss : List Stmt) (res : StmtRes),
        evalStmtsWith c1 w1 env io ss = Except.ok res → evalStmtsWith c2 w2 env io ss = Except.ok res
    | [], _, h => h
    | s :: rest, res, h => by
      change (match evalStmtWith c1 w1 env io s with | Except.error err => Except.error err | Except.ok (.ret rv io1) => Except.ok (.ret rv io1) | Except.ok (.next env1 io1) => evalStmtsWith c1 w1 env1 io1 rest) = Except.ok res at h
      cases hs : evalStmtWith c1 w1 env io s with
      | error _ => rw [hs] at h; cases h
      | ok sr =>
        rw [hs] at h
        change (match evalStmtWith c2 w2 env io s with | Except.error err => Except.error err | Except.ok (.ret rv io1) => Except.ok (.ret rv io1) | Except.ok (.next env1 io1) => evalStmtsWith c2 w2 env1 io1 rest) = Except.ok res
        rw [evalStmtWith_mono hc hw env io s sr hs]
        cases sr with
        | ret _ _ => exact h
        | next env1 io1 => exact evalStmtsWith_mono hc hw env1 io1 rest res h

  theorem evalCheckArmWith_mono {c1 c2 : CallFn} {w1 w2 : WhileFn}
      (hc : ∀ fn args io res, c1 fn args io = Except.ok res → c2 fn args io = Except.ok res)
      (hw : ∀ c b env io res, w1 c b env io = Except.ok res → w2 c b env io = Except.ok res)
      (env : Env) (io : IOState) (vname : String) (payload : List SFTVal) :
      ∀ (arms : List (String × List String × List Stmt)) (res : StmtRes),
        evalCheckArmWith c1 w1 env io vname payload arms = Except.ok res →
        evalCheckArmWith c2 w2 env io vname payload arms = Except.ok res
    | [], _, h => by cases h
    | (armName, binders, body) :: rest, res, h => by
      change (if strEq armName vname = true then
        match envBindMany env binders payload with
        | Except.error err => Except.error err
        | Except.ok env1 => match evalStmtsWith c1 w1 env1 io body with | Except.error err => Except.error err | Except.ok (.ret rv io2) => Except.ok (.ret rv io2) | Except.ok (.next env2 io2) => Except.ok (.next (envTrim env.length env2) io2)
        else evalCheckArmWith c1 w1 env io vname payload rest) = Except.ok res at h
      change (if strEq armName vname = true then
        match envBindMany env binders payload with
        | Except.error err => Except.error err
        | Except.ok env1 => match evalStmtsWith c2 w2 env1 io body with | Except.error err => Except.error err | Except.ok (.ret rv io2) => Except.ok (.ret rv io2) | Except.ok (.next env2 io2) => Except.ok (.next (envTrim env.length env2) io2)
        else evalCheckArmWith c2 w2 env io vname payload rest) = Except.ok res
      apply bool_cases_sh (strEq armName vname)
      · intro ht
        rw [ht, ite_true_sh] at h ⊢
        cases hbm : envBindMany env binders payload with
        | error _ => rw [hbm] at h; cases h
        | ok env1 =>
          rw [hbm] at h; dsimp only at h ⊢
          cases hb : evalStmtsWith c1 w1 env1 io body with
          | error _ => rw [hb] at h; cases h
          | ok sr => rw [hb] at h; rw [evalStmtsWith_mono hc hw env1 io body sr hb]; exact h
      · intro hf
        rw [hf, ite_false_sh] at h ⊢
        exact evalCheckArmWith_mono hc hw env io vname payload rest res h
end

theorem evalFuel_mono (fns : List FnDef) (f1 : Nat) :
    ∀ (f2 : Nat), f1 ≤ f2 →
      (∀ fn args io res, evalCallFuel fns f1 fn args io = Except.ok res → evalCallFuel fns f2 fn args io = Except.ok res) ∧
      (∀ c b env io res, evalWhileFuel fns f1 c b env io = Except.ok res → evalWhileFuel fns f2 c b env io = Except.ok res) := by
  induction f1 with
  | zero =>
    intro f2 _
    exact ⟨(fun _ _ _ _ h => by cases h), (fun _ _ _ _ _ h => by cases h)⟩
  | succ f1 ih =>
    intro f2 hle
    cases f2 with
    | zero => exact False.elim (Nat.not_succ_le_zero f1 hle)
    | succ f2 =>
      have ⟨ihc, ihw⟩ := ih f2 (Nat.le_of_succ_le_succ hle)
      constructor
      · intro fn args io res h
        rw [evalCallFuel_step] at h ⊢
        cases hlk : lookupFn fns fn with
        | none => rw [hlk] at h; cases h
        | some fdef =>
          rw [hlk] at h; dsimp only at h ⊢
          cases hbm : envBindMany [] (fdef.params.map Prod.fst) args with
          | error _ => rw [hbm] at h; cases h
          | ok initEnv =>
            rw [hbm] at h; dsimp only at h ⊢
            cases hb : evalStmtsWith (evalCallFuel fns f1) (evalWhileFuel fns f1) initEnv io fdef.body with
            | error _ => rw [hb] at h; cases h
            | ok sr =>
              rw [hb] at h
              rw [evalStmtsWith_mono ihc ihw initEnv io fdef.body sr hb]
              exact h
      · intro c b env io res h
        rw [evalWhileFuel_step] at h ⊢
        cases hc : evalExprWith (evalCallFuel fns f1) env io c with
        | error _ => rw [hc] at h; cases h
        | ok p =>
          cases p with | mk cv io1 =>
            rw [hc] at h; dsimp only at h
            rw [evalExprWith_mono ihc env io c (cv, io1) hc]; dsimp only
            cases cv with
            | vBool bv =>
              cases bv with
              | false => exact h
              | true =>
                cases hb : evalStmtsWith (evalCallFuel fns f1) (evalWhileFuel fns f1) env io1 b with
                | error _ => rw [hb] at h; cases h
                | ok sr =>
                  rw [hb] at h
                  rw [evalStmtsWith_mono ihc ihw env io1 b sr hb]
                  cases sr with
                  | ret _ _ => exact h
                  | next env2 io2 => exact ihw c b (envTrim env.length env2) io2 res h
            | vCount _ => cases h
            | vPart _ => cases h
            | vRatio _ => cases h
            | vScalar _ => cases h
            | vText _ => cases h
            | vList _ => cases h
            | vRecord _ _ => cases h
            | vChoice _ _ _ => cases h

theorem evalCallFuel_mono {fns : List FnDef} {f1 f2 : Nat} (h : f1 ≤ f2) {fn args io res}
    (hok : evalCallFuel fns f1 fn args io = Except.ok res) : evalCallFuel fns f2 fn args io = Except.ok res :=
  (evalFuel_mono fns f1 f2 h).1 fn args io res hok

theorem evalWhileFuel_mono {fns : List FnDef} {f1 f2 : Nat} (h : f1 ≤ f2) {c b env io res}
    (hok : evalWhileFuel fns f1 c b env io = Except.ok res) : evalWhileFuel fns f2 c b env io = Except.ok res :=
  (evalFuel_mono fns f1 f2 h).2 c b env io res hok

/-! ### 3. Fuel-Polymorphic Evaluation Algebra for `selfHostFns` -/

def EvExpr (env : Env) (io : IOState) (e : Expr) (v : SFTVal) (io' : IOState) : Prop :=
  ∃ f0, ∀ f, f0 ≤ f → evalExprWith (evalCallFuel selfHostFns f) env io e = Except.ok (v, io')

def EvExprList (env : Env) (io : IOState) (es : List Expr) (vs : List SFTVal) (io' : IOState) : Prop :=
  ∃ f0, ∀ f, f0 ≤ f → evalExprListWith (evalCallFuel selfHostFns f) env io es = Except.ok (vs, io')

def EvFieldExprs (env : Env) (io : IOState) (fs : List (String × Expr)) (vs : List (String × SFTVal)) (io' : IOState) : Prop :=
  ∃ f0, ∀ f, f0 ≤ f → evalFieldExprsWith (evalCallFuel selfHostFns f) env io fs = Except.ok (vs, io')

def EvCall (fname : String) (args : List SFTVal) (io : IOState) (res : SFTVal × IOState) : Prop :=
  ∃ f0, ∀ f, f0 ≤ f → evalCallFuel selfHostFns f fname args io = Except.ok res

def EvPureCall (fname : String) (args : List SFTVal) (v : SFTVal) : Prop :=
  ∀ io, EvCall fname args io (v, io)

def EvStmt (env : Env) (io : IOState) (s : Stmt) (res : StmtRes) : Prop :=
  ∃ f0, ∀ f, f0 ≤ f → evalStmtWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env io s = Except.ok res

def EvStmts (env : Env) (io : IOState) (ss : List Stmt) (res : StmtRes) : Prop :=
  ∃ f0, ∀ f, f0 ≤ f → evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env io ss = Except.ok res

def EvWhile (cond : Expr) (body : List Stmt) (env : Env) (io : IOState) (res : StmtRes) : Prop :=
  ∃ f0, ∀ f, f0 ≤ f → evalWhileFuel selfHostFns f cond body env io = Except.ok res

theorem evExpr_pure {env io e v io'}
    (h : evalExprWith (evalCallFuel selfHostFns 0) env io e = Except.ok (v, io')) :
    EvExpr env io e v io' :=
  ⟨0, fun f _ => evalExprWith_mono (evalFuel_mono selfHostFns 0 f (Nat.zero_le f)).1 env io e (v, io') h⟩

theorem evStmts_pure {env io ss res}
    (h : evalStmtsWith (evalCallFuel selfHostFns 0) (evalWhileFuel selfHostFns 0) env io ss = Except.ok res) :
    EvStmts env io ss res :=
  ⟨0, fun f _ =>
    let hm := evalFuel_mono selfHostFns 0 f (Nat.zero_le f)
    evalStmtsWith_mono hm.1 hm.2 env io ss res h⟩

theorem evExprList_nil (env : Env) (io : IOState) : EvExprList env io [] [] io :=
  ⟨0, fun _ _ => rfl⟩

theorem evExprList_cons {env io e rest v io1 vs io2}
    (h1 : EvExpr env io e v io1) (h2 : EvExprList env io1 rest vs io2) :
    EvExprList env io (e :: rest) (v :: vs) io2 := by
  obtain ⟨f1, hf1⟩ := h1
  obtain ⟨f2, hf2⟩ := h2
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io e with
    | Except.error err => Except.error err
    | Except.ok (v1, i1) => match evalExprListWith (evalCallFuel selfHostFns f) env i1 rest with
      | Except.error err => Except.error err | Except.ok (vs1, i2) => Except.ok (v1 :: vs1, i2)) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evFieldExprs_nil (env : Env) (io : IOState) : EvFieldExprs env io [] [] io :=
  ⟨0, fun _ _ => rfl⟩

theorem evFieldExprs_cons {env io k e rest v io1 vs io2}
    (h1 : EvExpr env io e v io1) (h2 : EvFieldExprs env io1 rest vs io2) :
    EvFieldExprs env io ((k, e) :: rest) ((k, v) :: vs) io2 := by
  obtain ⟨f1, hf1⟩ := h1
  obtain ⟨f2, hf2⟩ := h2
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io e with
    | Except.error err => Except.error err
    | Except.ok (v1, i1) => match evalFieldExprsWith (evalCallFuel selfHostFns f) env i1 rest with
      | Except.error err => Except.error err | Except.ok (vs1, i2) => Except.ok ((k, v1) :: vs1, i2)) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evExpr_un {env io op a v io1 rv}
    (ha : EvExpr env io a v io1) (hop : evalUnOp op v = Except.ok rv) :
    EvExpr env io (.eUn op a) rv io1 := by
  obtain ⟨f0, hf0⟩ := ha
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io a with
    | Except.error err => Except.error err | Except.ok (v1, i1) => match evalUnOp op v1 with
      | Except.error err => Except.error err | Except.ok out => Except.ok (out, i1)) = _
  rw [hf0 f hf]; dsimp only; rw [hop]

theorem evExpr_bin {env io op l r lv io1 rv io2 out}
    (hl : EvExpr env io l lv io1) (hr : EvExpr env io1 r rv io2) (hop : evalBinOp op lv rv = Except.ok out) :
    EvExpr env io (.eBin op l r) out io2 := by
  obtain ⟨f1, hf1⟩ := hl
  obtain ⟨f2, hf2⟩ := hr
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io l with
    | Except.error err => Except.error err
    | Except.ok (v1, i1) => match evalExprWith (evalCallFuel selfHostFns f) env i1 r with
      | Except.error err => Except.error err | Except.ok (v2, i2) => match evalBinOp op v1 v2 with
        | Except.error err => Except.error err | Except.ok r' => Except.ok (r', i2)) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]; dsimp only; rw [hop]

theorem evExpr_record {env io rn fs fvals io1}
    (h : EvFieldExprs env io fs fvals io1) :
    EvExpr env io (.eRecord rn fs) (.vRecord rn fvals) io1 := by
  obtain ⟨f0, hf0⟩ := h
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalFieldExprsWith (evalCallFuel selfHostFns f) env io fs with
    | Except.error err => Except.error err | Except.ok (vs, i1) => Except.ok (SFTVal.vRecord rn vs, i1)) = _
  rw [hf0 f hf]

theorem evExpr_field {env io t fn tv io1 out}
    (ht : EvExpr env io t tv io1) (hg : evalGetField tv fn = Except.ok out) :
    EvExpr env io (.eField t fn) out io1 := by
  obtain ⟨f0, hf0⟩ := ht
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io t with
    | Except.error err => Except.error err | Except.ok (v1, i1) => match evalGetField v1 fn with
      | Except.error err => Except.error err | Except.ok r' => Except.ok (r', i1)) = _
  rw [hf0 f hf]; dsimp only; rw [hg]

theorem evExpr_choice {env io cn vn args vals io1}
    (h : EvExprList env io args vals io1) :
    EvExpr env io (.eChoice cn vn args) (.vChoice cn vn vals) io1 := by
  obtain ⟨f0, hf0⟩ := h
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalExprListWith (evalCallFuel selfHostFns f) env io args with
    | Except.error err => Except.error err | Except.ok (vs, i1) => Except.ok (SFTVal.vChoice cn vn vs, i1)) = _
  rw [hf0 f hf]

theorem evExpr_call {env io fn args vals io1 rv io2}
    (ha : EvExprList env io args vals io1) (hc : EvCall fn vals io1 (rv, io2)) :
    EvExpr env io (.eCall fn args) rv io2 := by
  obtain ⟨f1, hf1⟩ := ha
  obtain ⟨f2, hf2⟩ := hc
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprListWith (evalCallFuel selfHostFns f) env io args with
    | Except.error err => Except.error err | Except.ok (vs, i1) => evalCallFuel selfHostFns f fn vs i1) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evStmts_nil (env : Env) (io : IOState) : EvStmts env io [] (.next env io) :=
  ⟨0, fun _ _ => rfl⟩

theorem evStmts_cons_next {env io s rest env1 io1 res}
    (h1 : EvStmt env io s (.next env1 io1)) (h2 : EvStmts env1 io1 rest res) :
    EvStmts env io (s :: rest) res := by
  obtain ⟨f1, hf1⟩ := h1
  obtain ⟨f2, hf2⟩ := h2
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalStmtWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env io s with
    | Except.error err => Except.error err | Except.ok (StmtRes.ret rv i1) => Except.ok (StmtRes.ret rv i1)
    | Except.ok (StmtRes.next e1 i1) => evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) e1 i1 rest) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evStmts_cons_ret {env io s rest rv io1}
    (h1 : EvStmt env io s (.ret rv io1)) :
    EvStmts env io (s :: rest) (.ret rv io1) := by
  obtain ⟨f1, hf1⟩ := h1
  refine ⟨f1, fun f hf => ?_⟩
  change (match evalStmtWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env io s with
    | Except.error err => Except.error err | Except.ok (StmtRes.ret rv' i1) => Except.ok (StmtRes.ret rv' i1)
    | Except.ok (StmtRes.next e1 i1) => evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) e1 i1 rest) = _
  rw [hf1 f hf]

theorem evalStmtsWith_append_next {c : CallFn} {w : WhileFn} {env io env1 io1 res} :
    ∀ (p q : List Stmt),
      evalStmtsWith c w env io p = Except.ok (.next env1 io1) →
      evalStmtsWith c w env1 io1 q = Except.ok res →
      evalStmtsWith c w env io (p ++ q) = Except.ok res
  | [], _, hp, hq => by cases hp; exact hq
  | s :: rest, q, hp, hq => by
    change (match evalStmtWith c w env io s with
      | Except.error err => Except.error err | Except.ok (StmtRes.ret rv i1) => Except.ok (StmtRes.ret rv i1)
      | Except.ok (StmtRes.next e1 i1) => evalStmtsWith c w e1 i1 rest) = Except.ok (.next env1 io1) at hp
    change (match evalStmtWith c w env io s with
      | Except.error err => Except.error err | Except.ok (StmtRes.ret rv i1) => Except.ok (StmtRes.ret rv i1)
      | Except.ok (StmtRes.next e1 i1) => evalStmtsWith c w e1 i1 (rest ++ q)) = Except.ok res
    cases hs : evalStmtWith c w env io s with
    | error _ => rw [hs] at hp; cases hp
    | ok sr =>
      rw [hs] at hp
      cases sr with
      | ret _ _ => cases hp
      | next e1 i1 => exact evalStmtsWith_append_next rest q hp hq

theorem evStmts_append_next {env io p q env1 io1 res}
    (h1 : EvStmts env io p (.next env1 io1)) (h2 : EvStmts env1 io1 q res) :
    EvStmts env io (p ++ q) res := by
  obtain ⟨f1, hf1⟩ := h1
  obtain ⟨f2, hf2⟩ := h2
  exact ⟨natMax f1 f2, fun f hf =>
    evalStmtsWith_append_next p q
      (hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf))
      (hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf))⟩

theorem evStmt_let {env io v e val io1} (he : EvExpr env io e val io1) :
    EvStmt env io (.sLet v e) (.next (envBind env v val) io1) := by
  obtain ⟨f0, hf0⟩ := he
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io e with
    | Except.error err => Except.error err | Except.ok (val', io1') => Except.ok (StmtRes.next (envBind env v val') io1')) = _
  rw [hf0 f hf]

theorem evStmt_set {env io v e val io1 env1}
    (he : EvExpr env io e val io1) (hs : envSet env v val = Except.ok env1) :
    EvStmt env io (.sSet v e) (.next env1 io1) := by
  obtain ⟨f0, hf0⟩ := he
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io e with
    | Except.error err => Except.error err | Except.ok (val', io1') => match envSet env v val' with
      | Except.error err => Except.error err | Except.ok e1 => Except.ok (StmtRes.next e1 io1')) = _
  rw [hf0 f hf]; dsimp only; rw [hs]

theorem evStmt_say {env io e val io1} (he : EvExpr env io e val io1) :
    EvStmt env io (.sSay e) (.next env (ioSay io1 (showVal val))) := by
  obtain ⟨f0, hf0⟩ := he
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io e with
    | Except.error err => Except.error err | Except.ok (val', io1') => Except.ok (StmtRes.next env (ioSay io1' (showVal val')))) = _
  rw [hf0 f hf]

theorem evStmt_ret {env io e val io1} (he : EvExpr env io e val io1) :
    EvStmt env io (.sReturn e) (.ret val io1) := by
  obtain ⟨f0, hf0⟩ := he
  refine ⟨f0, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io e with
    | Except.error err => Except.error err | Except.ok (val', io1') => Except.ok (StmtRes.ret val' io1')) = _
  rw [hf0 f hf]

theorem evStmt_if_true_next {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.next env2 io2)) :
    EvStmt env io (.sIf c tb eb) (.next (envTrim env.length env2) io2) := by
  obtain ⟨f1, hf1⟩ := hc
  obtain ⟨f2, hf2⟩ := ht
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io c with
    | Except.error err => Except.error err
    | Except.ok (cv, i1) => match cv with
      | .vBool true => match evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env i1 tb with
        | Except.error err => Except.error err | Except.ok (StmtRes.ret rv i2) => Except.ok (StmtRes.ret rv i2) | Except.ok (StmtRes.next e2 i2) => Except.ok (StmtRes.next (envTrim env.length e2) i2)
      | .vBool false => _ | .vCount _ => _ | .vPart _ => _ | .vRatio _ => _ | .vScalar _ => _
      | .vText _ => _ | .vList _ => _ | .vRecord _ _ => _ | .vChoice _ _ _ => _) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evStmt_if_true_ret {env io c tb eb io1 rv io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.ret rv io2)) :
    EvStmt env io (.sIf c tb eb) (.ret rv io2) := by
  obtain ⟨f1, hf1⟩ := hc
  obtain ⟨f2, hf2⟩ := ht
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io c with
    | Except.error err => Except.error err
    | Except.ok (cv, i1) => match cv with
      | .vBool true => match evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env i1 tb with
        | Except.error err => Except.error err | Except.ok (StmtRes.ret rv' i2) => Except.ok (StmtRes.ret rv' i2) | Except.ok (StmtRes.next e2 i2) => Except.ok (StmtRes.next (envTrim env.length e2) i2)
      | .vBool false => _ | .vCount _ => _ | .vPart _ => _ | .vRatio _ => _ | .vScalar _ => _
      | .vText _ => _ | .vList _ => _ | .vRecord _ _ => _ | .vChoice _ _ _ => _) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evStmt_if_false_next {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool false) io1)
    (he : EvStmts env io1 eb (.next env2 io2)) :
    EvStmt env io (.sIf c tb eb) (.next (envTrim env.length env2) io2) := by
  obtain ⟨f1, hf1⟩ := hc
  obtain ⟨f2, hf2⟩ := he
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io c with
    | Except.error err => Except.error err
    | Except.ok (cv, i1) => match cv with
      | .vBool true => _
      | .vBool false => match evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env i1 eb with
        | Except.error err => Except.error err | Except.ok (StmtRes.ret rv i2) => Except.ok (StmtRes.ret rv i2) | Except.ok (StmtRes.next e2 i2) => Except.ok (StmtRes.next (envTrim env.length e2) i2)
      | .vCount _ => _ | .vPart _ => _ | .vRatio _ => _ | .vScalar _ => _
      | .vText _ => _ | .vList _ => _ | .vRecord _ _ => _ | .vChoice _ _ _ => _) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evStmt_if_false_ret {env io c tb eb io1 rv io2}
    (hc : EvExpr env io c (.vBool false) io1)
    (he : EvStmts env io1 eb (.ret rv io2)) :
    EvStmt env io (.sIf c tb eb) (.ret rv io2) := by
  obtain ⟨f1, hf1⟩ := hc
  obtain ⟨f2, hf2⟩ := he
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  change (match evalExprWith (evalCallFuel selfHostFns f) env io c with
    | Except.error err => Except.error err
    | Except.ok (cv, i1) => match cv with
      | .vBool true => _
      | .vBool false => match evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env i1 eb with
        | Except.error err => Except.error err | Except.ok (StmtRes.ret rv' i2) => Except.ok (StmtRes.ret rv' i2) | Except.ok (StmtRes.next e2 i2) => Except.ok (StmtRes.next (envTrim env.length e2) i2)
      | .vCount _ => _ | .vPart _ => _ | .vRatio _ => _ | .vScalar _ => _
      | .vText _ => _ | .vList _ => _ | .vRecord _ _ => _ | .vChoice _ _ _ => _) = _
  rw [hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)]; dsimp only
  rw [hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)]

theorem evStmt_while {env io c b res} (hw : EvWhile c b env io res) :
    EvStmt env io (.sWhile c b) res := hw

theorem evWhile_false {env io c b io1} (hc : EvExpr env io c (.vBool false) io1) :
    EvWhile c b env io (.next env io1) := by
  obtain ⟨f0, hf0⟩ := hc
  refine ⟨f0 + 1, fun f hf => ?_⟩
  cases f with
  | zero => exact False.elim (Nat.not_succ_le_zero f0 hf)
  | succ f' =>
    rw [evalWhileFuel_step, hf0 f' (Nat.le_of_succ_le_succ hf)]

theorem evWhile_true_ret {env io c b io1 rv io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (hb : EvStmts env io1 b (.ret rv io2)) :
    EvWhile c b env io (.ret rv io2) := by
  obtain ⟨f1, hf1⟩ := hc
  obtain ⟨f2, hf2⟩ := hb
  refine ⟨natMax f1 f2 + 1, fun f hf => ?_⟩
  cases f with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f' =>
    have hf' := Nat.le_of_succ_le_succ hf
    rw [evalWhileFuel_step, hf1 f' (Nat.le_trans (nat_le_max_left f1 f2) hf')]; dsimp only
    rw [hf2 f' (Nat.le_trans (nat_le_max_right f1 f2) hf')]

theorem evWhile_true_next {env io c b io1 env2 io2 res}
    (hc : EvExpr env io c (.vBool true) io1)
    (hb : EvStmts env io1 b (.next env2 io2))
    (hnext : EvWhile c b (envTrim env.length env2) io2 res) :
    EvWhile c b env io res := by
  obtain ⟨f1, hf1⟩ := hc
  obtain ⟨f2, hf2⟩ := hb
  obtain ⟨f3, hf3⟩ := hnext
  refine ⟨natMax (natMax f1 f2) f3 + 1, fun f hf => ?_⟩
  cases f with
  | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
  | succ f' =>
    have hf' := Nat.le_of_succ_le_succ hf
    have h12 := Nat.le_trans (nat_le_max_left _ f3) hf'
    rw [evalWhileFuel_step, hf1 f' (Nat.le_trans (nat_le_max_left f1 f2) h12)]; dsimp only
    rw [hf2 f' (Nat.le_trans (nat_le_max_right f1 f2) h12)]; dsimp only
    rw [hf3 f' (Nat.le_trans (nat_le_max_right _ f3) hf')]

theorem evStmt_check_arm {env io sc cn vn pay arms io1 binders body env1 res}
    (hsc : EvExpr env io sc (.vChoice cn vn pay) io1)
    (hlk : lookupArm arms vn = some (binders, body))
    (hbm : envBindMany env binders pay = Except.ok env1)
    (hb : EvStmts env1 io1 body res) :
    EvStmt env io (.sCheck sc arms)
      (match res with | .ret rv io2 => .ret rv io2 | .next env2 io2 => .next (envTrim env.length env2) io2) := by
  obtain ⟨f1, hf1⟩ := hsc
  obtain ⟨f2, hf2⟩ := hb
  refine ⟨natMax f1 f2, fun f hf => ?_⟩
  have he1 := hf1 f (Nat.le_trans (nat_le_max_left f1 f2) hf)
  have hb1 := hf2 f (Nat.le_trans (nat_le_max_right f1 f2) hf)
  change (match evalExprWith (evalCallFuel selfHostFns f) env io sc with
    | Except.error err => Except.error err
    | Except.ok (sv, i1) => match sv with
      | .vChoice _ vname payload => evalCheckArmWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env i1 vname payload arms
      | .vCount _ => _ | .vPart _ => _ | .vRatio _ => _ | .vScalar _ => _
      | .vBool _ => _ | .vText _ => _ | .vList _ => _ | .vRecord _ _ => _) = _
  rw [he1]; dsimp only
  induction arms with
  | nil => cases hlk
  | cons arm rest ih =>
    cases arm with
    | mk aname p =>
      cases p with
      | mk abs abody =>
        change (if strEq aname vn = true then some (abs, abody) else lookupArm rest vn) = some (binders, body) at hlk
        change (if strEq aname vn = true then
          match envBindMany env abs pay with
          | Except.error err => Except.error err
          | Except.ok e1 => match evalStmtsWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) e1 io1 abody with
            | Except.error err => Except.error err
            | Except.ok (StmtRes.ret rv io2) => Except.ok (StmtRes.ret rv io2)
            | Except.ok (StmtRes.next env2 io2) => Except.ok (StmtRes.next (envTrim env.length env2) io2)
          else evalCheckArmWith (evalCallFuel selfHostFns f) (evalWhileFuel selfHostFns f) env io1 vn pay rest) = _
        apply bool_cases_sh (strEq aname vn)
        · intro ht
          rw [ht, ite_true_sh] at hlk ⊢
          cases hlk
          rw [hbm]; dsimp only; rw [hb1]
          cases res with
          | ret _ _ => rfl
          | next _ _ => rfl
        · intro hfl
          rw [hfl, ite_false_sh] at hlk ⊢
          exact ih hlk

theorem evStmt_check_ret {env io sc cn vn pay arms io1 binders body env1 rv io2}
    (hsc : EvExpr env io sc (.vChoice cn vn pay) io1)
    (hlk : lookupArm arms vn = some (binders, body))
    (hbm : envBindMany env binders pay = Except.ok env1)
    (hb : EvStmts env1 io1 body (.ret rv io2)) :
    EvStmt env io (.sCheck sc arms) (.ret rv io2) :=
  evStmt_check_arm hsc hlk hbm hb

theorem evStmt_check_next {env io sc cn vn pay arms io1 binders body env1 env2 io2}
    (hsc : EvExpr env io sc (.vChoice cn vn pay) io1)
    (hlk : lookupArm arms vn = some (binders, body))
    (hbm : envBindMany env binders pay = Except.ok env1)
    (hb : EvStmts env1 io1 body (.next env2 io2)) :
    EvStmt env io (.sCheck sc arms) (.next (envTrim env.length env2) io2) :=
  evStmt_check_arm hsc hlk hbm hb

theorem evStmts_skip_if {env io c tb rest res}
    (hc : EvExpr env io c (.vBool false) io)
    (hr : EvStmts env io rest res) :
    EvStmts env io (.sIf c tb [] :: rest) res := by
  have h1 := evStmt_if_false_next (tb := tb) hc (evStmts_nil env io)
  rw [envTrim_same] at h1
  exact evStmts_cons_next h1 hr

theorem evStmt_if_true_eq {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool true) io1)
    (ht : EvStmts env io1 tb (.next env2 io2))
    (hlen : env.length = env2.length) :
    EvStmt env io (.sIf c tb eb) (.next env2 io2) := by
  have h := evStmt_if_true_next (eb := eb) hc ht
  rw [hlen, envTrim_same] at h
  exact h

theorem evStmt_if_false_eq {env io c tb eb io1 env2 io2}
    (hc : EvExpr env io c (.vBool false) io1)
    (he : EvStmts env io1 eb (.next env2 io2))
    (hlen : env.length = env2.length) :
    EvStmt env io (.sIf c tb eb) (.next env2 io2) := by
  have h := evStmt_if_false_next (tb := tb) hc he
  rw [hlen, envTrim_same] at h
  exact h

theorem evCall_of_body {fname args io fn initEnv rv io1}
    (hlk : lookupFn selfHostFns fname = some fn)
    (hbm : envBindMany [] (fn.params.map Prod.fst) args = Except.ok initEnv)
    (hb : EvStmts initEnv io fn.body (.ret rv io1)) :
    EvCall fname args io (rv, io1) := by
  obtain ⟨f0, hf0⟩ := hb
  refine ⟨f0 + 1, fun f hf => ?_⟩
  cases f with
  | zero => exact False.elim (Nat.not_succ_le_zero f0 hf)
  | succ f' =>
    rw [evalCallFuel_step, hlk]; dsimp only
    rw [hbm]; dsimp only
    rw [hf0 f' (Nat.le_of_succ_le_succ hf)]

/-! ### 4. Exact `SFTVal` Encodings of Self-Hosted Compiler Schemas -/

def encTok : Token → SFTVal
  | .tWord s => .vChoice "Tok" "TWord" [.vText s]
  | .tCount c => .vChoice "Tok" "TCount" [.vCount c]
  | .tText s => .vChoice "Tok" "TText" [.vText s]
  | .tDot => .vChoice "Tok" "TDot" []
  | .tComma => .vChoice "Tok" "TComma" []
  | .tLParen => .vChoice "Tok" "TLParen" []
  | .tRParen => .vChoice "Tok" "TRParen" []
  | .tAposS => .vChoice "Tok" "TAposS" []

def encToks (ts : List Token) : SFTVal := .vList (ts.map encTok)

def encFType : FType → SFTVal
  | .tCount => .vChoice "FType" "TyCount" []
  | .tPart => .vChoice "FType" "TyPart" []
  | .tRatio => .vChoice "FType" "TyRatio" []
  | .tScalar => .vChoice "FType" "TyScalar" []
  | .tBool => .vChoice "FType" "TyBool" []
  | .tText => .vChoice "FType" "TyText" []
  | .tList inner => .vChoice "FType" "TyList" [encFType inner]
  | .tRecord name => .vChoice "FType" "TyRecord" [.vText name]
  | .tChoice name => .vChoice "FType" "TyChoice" [.vText name]

def encFieldDecl (p : String × FType) : SFTVal :=
  .vRecord "FieldDecl" [("name", .vText p.1), ("ty", encFType p.2)]

def encFieldDecls (ps : List (String × FType)) : SFTVal :=
  .vList (ps.map encFieldDecl)

def encRecordDef (r : RecordDef) : SFTVal :=
  .vRecord "RecordDef" [("name", .vText r.name), ("fields", encFieldDecls r.fields)]

def encVariantDef (v : VariantDef) : SFTVal :=
  .vRecord "VariantDef" [("name", .vText v.name), ("payload", encFieldDecls v.payload)]

def encChoiceDef (c : ChoiceDef) : SFTVal :=
  .vRecord "ChoiceDef" [("name", .vText c.name), ("variants", .vList (c.variants.map encVariantDef))]

mutual
  def encExpr : Expr → SFTVal
    | .eCount c => .vChoice "Expr" "ECount" [.vCount c]
    | .ePart p => .vChoice "Expr" "EPart" [.vPart p]
    | .eRatio r => .vChoice "Expr" "ERatio" [.vRatio r]
    | .eEmptyOne => .vChoice "Expr" "EEmptyOne" []
    | .eBool b => .vChoice "Expr" "EBool" [.vBool b]
    | .eText s => .vChoice "Expr" "EText" [.vText s]
    | .eEmptyList ty => .vChoice "Expr" "EEmptyList" [encFType ty]
    | .eVar n => .vChoice "Expr" "EVar" [.vText n]
    | .eUn op a => .vChoice "Expr" "EUn" [.vText (unOpTag op), encExpr a]
    | .eBin op l r => .vChoice "Expr" "EBin" [.vText (binOpTag op), encExpr l, encExpr r]
    | .eListSet xs p v => .vChoice "Expr" "EListSet" [encExpr xs, encExpr p, encExpr v]
    | .eTextSlice t s l => .vChoice "Expr" "ETextSlice" [encExpr t, encExpr s, encExpr l]
    | .eRecord rn fs => .vChoice "Expr" "ERecord" [.vText rn, .vList (encFieldExprs fs)]
    | .eField t fn => .vChoice "Expr" "EField" [encExpr t, .vText fn]
    | .eChoice cn vn args => .vChoice "Expr" "EChoice" [.vText cn, .vText vn, .vList (encExprList args)]
    | .eCall fn args => .vChoice "Expr" "ECall" [.vText fn, .vList (encExprList args)]
    | .eReadLine => .vChoice "Expr" "EReadLine" []
    | .eReadSource => .vChoice "Expr" "EReadSource" []

  def encFieldExprs : List (String × Expr) → List SFTVal
    | [] => []
    | (k, e) :: rest => .vRecord "FieldExpr" [("name", .vText k), ("val", encExpr e)] :: encFieldExprs rest

  def encExprList : List Expr → List SFTVal
    | [] => []
    | e :: rest => encExpr e :: encExprList rest
end

mutual
  def encStmt : Stmt → SFTVal
    | .sLet n e => .vChoice "Stmt" "SLet" [.vText n, encExpr e]
    | .sSet n e => .vChoice "Stmt" "SSet" [.vText n, encExpr e]
    | .sSay e => .vChoice "Stmt" "SSay" [encExpr e]
    | .sReturn e => .vChoice "Stmt" "SReturn" [encExpr e]
    | .sIf c tb eb => .vChoice "Stmt" "SIf" [encExpr c, .vList (encStmts tb), .vList (encStmts eb)]
    | .sWhile c b => .vChoice "Stmt" "SWhile" [encExpr c, .vList (encStmts b)]
    | .sCheck sc arms => .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms)]

  def encStmts : List Stmt → List SFTVal
    | [] => []
    | s :: rest => encStmt s :: encStmts rest

  def encCheckArms : List (String × List String × List Stmt) → List SFTVal
    | [] => []
    | (vn, bs, bd) :: rest =>
      .vRecord "CheckArm" [("variant", .vText vn), ("binders", .vList (bs.map .vText)), ("body", .vList (encStmts bd))] ::
      encCheckArms rest
end

def encFnDef (f : FnDef) : SFTVal :=
  .vRecord "FnDef" [
    ("name", .vText f.name),
    ("params", encFieldDecls f.params),
    ("ret_ty", encFType f.retType),
    ("body", .vList (encStmts f.body))
  ]

def encProgram (p : Program) : SFTVal :=
  .vRecord "Prog" [
    ("records", .vList (p.records.map encRecordDef)),
    ("choices", .vList (p.choices.map encChoiceDef)),
    ("functions", .vList (p.functions.map encFnDef))
  ]

def encEnvEntry (p : String × FType) : SFTVal :=
  .vRecord "EnvEntry" [("name", .vText p.1), ("ty", encFType p.2)]

def encTypeEnv (env : List (String × FType)) : SFTVal :=
  .vList (env.map encEnvEntry)

def encCheckCtx (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) : SFTVal :=
  .vRecord "CheckCtx" [
    ("records", .vList (recs.map encRecordDef)),
    ("choices", .vList (chs.map encChoiceDef)),
    ("functions", .vList (fns.map encFnDef)),
    ("ret_ty", encFType rt)
  ]

theorem valBeq_encFType : ∀ (t1 t2 : FType), valBeq (encFType t1) (encFType t2) = ftypeBeq t1 t2
  | .tCount, .tCount => rfl
  | .tCount, .tPart => rfl | .tCount, .tRatio => rfl | .tCount, .tScalar => rfl
  | .tCount, .tBool => rfl | .tCount, .tText => rfl | .tCount, .tList _ => rfl
  | .tCount, .tRecord _ => rfl | .tCount, .tChoice _ => rfl
  | .tPart, .tCount => rfl | .tPart, .tPart => rfl | .tPart, .tRatio => rfl
  | .tPart, .tScalar => rfl | .tPart, .tBool => rfl | .tPart, .tText => rfl
  | .tPart, .tList _ => rfl | .tPart, .tRecord _ => rfl | .tPart, .tChoice _ => rfl
  | .tRatio, .tCount => rfl | .tRatio, .tPart => rfl | .tRatio, .tRatio => rfl
  | .tRatio, .tScalar => rfl | .tRatio, .tBool => rfl | .tRatio, .tText => rfl
  | .tRatio, .tList _ => rfl | .tRatio, .tRecord _ => rfl | .tRatio, .tChoice _ => rfl
  | .tScalar, .tCount => rfl | .tScalar, .tPart => rfl | .tScalar, .tRatio => rfl
  | .tScalar, .tScalar => rfl | .tScalar, .tBool => rfl | .tScalar, .tText => rfl
  | .tScalar, .tList _ => rfl | .tScalar, .tRecord _ => rfl | .tScalar, .tChoice _ => rfl
  | .tBool, .tCount => rfl | .tBool, .tPart => rfl | .tBool, .tRatio => rfl
  | .tBool, .tScalar => rfl | .tBool, .tBool => rfl | .tBool, .tText => rfl
  | .tBool, .tList _ => rfl | .tBool, .tRecord _ => rfl | .tBool, .tChoice _ => rfl
  | .tText, .tCount => rfl | .tText, .tPart => rfl | .tText, .tRatio => rfl
  | .tText, .tScalar => rfl | .tText, .tBool => rfl | .tText, .tText => rfl
  | .tText, .tList _ => rfl | .tText, .tRecord _ => rfl | .tText, .tChoice _ => rfl
  | .tList _, .tCount => rfl | .tList _, .tPart => rfl | .tList _, .tRatio => rfl
  | .tList _, .tScalar => rfl | .tList _, .tBool => rfl | .tList _, .tText => rfl
  | .tList a, .tList b => by
    change (true && true && (valBeq (encFType a) (encFType b) && true)) = ftypeBeq a b
    rw [valBeq_encFType a b]
    cases ftypeBeq a b <;> rfl
  | .tList _, .tRecord _ => rfl | .tList _, .tChoice _ => rfl
  | .tRecord _, .tCount => rfl | .tRecord _, .tPart => rfl | .tRecord _, .tRatio => rfl
  | .tRecord _, .tScalar => rfl | .tRecord _, .tBool => rfl | .tRecord _, .tText => rfl
  | .tRecord _, .tList _ => rfl
  | .tRecord a, .tRecord b => by
    change (true && true && (strEq a b && true)) = strEq a b
    cases strEq a b <;> rfl
  | .tRecord _, .tChoice _ => rfl
  | .tChoice _, .tCount => rfl | .tChoice _, .tPart => rfl | .tChoice _, .tRatio => rfl
  | .tChoice _, .tScalar => rfl | .tChoice _, .tBool => rfl | .tChoice _, .tText => rfl
  | .tChoice _, .tList _ => rfl | .tChoice _, .tRecord _ => rfl
  | .tChoice a, .tChoice b => by
    change (true && true && (strEq a b && true)) = strEq a b
    cases strEq a b <;> rfl

/-! ### 5. Full Multi-Byte UTF-8 Byte-Slice & `textJoinList` Helpers -/

def utf8Bytes (cs : List Char) : List UInt8 :=
  cs.flatMap String.utf8EncodeChar

theorem utf8Bytes_nil : utf8Bytes [] = [] := rfl

theorem utf8Bytes_cons (c : Char) (cs : List Char) :
    utf8Bytes (c :: cs) = String.utf8EncodeChar c ++ utf8Bytes cs := rfl

theorem utf8Bytes_append : ∀ (a b : List Char), utf8Bytes (a ++ b) = utf8Bytes a ++ utf8Bytes b
  | [], _ => rfl
  | c :: cs, b => by
    change String.utf8EncodeChar c ++ utf8Bytes (cs ++ b) =
      (String.utf8EncodeChar c ++ utf8Bytes cs) ++ utf8Bytes b
    rw [utf8Bytes_append cs b, list_append_assoc]

private theorem bytesLoop_eq (bs : List UInt8) (acc : ByteArray) :
    (List.toByteArray.loop bs acc).data.toList = acc.data.toList ++ bs := by
  have concatApp : ∀ (a : List UInt8) (x : UInt8) (xs : List UInt8), a.concat x ++ xs = a ++ x :: xs := by
    intro a x xs
    induction a with
    | nil => rfl
    | cons y _ ih => exact congrArg (List.cons y) ih
  induction bs generalizing acc with
  | nil => exact (list_append_nil _).symm
  | cons x xs ih => exact (ih (acc.push x)).trans (concatApp _ x xs)

theorem ofList_toByteArray_utf8 (cs : List Char) :
    (String.ofList cs).toByteArray.data.toList = utf8Bytes cs := by
  change (cs.utf8Encode).data.toList = utf8Bytes cs
  exact bytesLoop_eq (cs.flatMap String.utf8EncodeChar) ByteArray.empty

theorem strBytes_eq_utf8Bytes (s : String) :
    s.toByteArray.data.toList = utf8Bytes (SFT.Host.Text.chars s) := by
  have h := congrArg (fun x : String => x.toByteArray.data.toList) (string_ofList_chars s)
  rw [ofList_toByteArray_utf8] at h
  exact h.symm

theorem decode_utf8Bytes (cs : List Char) :
    String.ofList (SFT.Host.Text.decode (utf8Bytes cs).length (utf8Bytes cs)) = String.ofList cs := by
  have h1 := string_ofList_chars (String.ofList cs)
  unfold SFT.Host.Text.chars at h1
  change String.ofList (SFT.Host.Text.decode (String.ofList cs).toByteArray.data.toList.length (String.ofList cs).toByteArray.data.toList) = String.ofList cs at h1
  rw [ofList_toByteArray_utf8 cs] at h1
  exact h1

private theorem octetBelow_sh (k : Nat) (hk : k < 256) : (UInt8.ofNat k).toNat = k := by
  change k % 256 = k
  cases k with
  | zero => rfl
  | succ k =>
    change (if 256 ≤ k + 1 then _ else k + 1) = k + 1
    exact ite_eq_right (Nat.not_le_of_gt hk)

theorem utf8EncodeChar_ascii (c : Char) (h : c.toNat ≤ 127) :
    String.utf8EncodeChar c = [UInt8.ofNat c.toNat] ∧ (UInt8.ofNat c.toNat).toNat = c.toNat := by
  have hlt : c.toNat < 256 := Nat.lt_trans (Nat.lt_succ_of_le h) (by decide : 128 < 256)
  constructor
  · unfold String.utf8EncodeChar
    dsimp only
    exact ite_eq_left h
  · exact octetBelow_sh c.toNat hlt

theorem utf8EncodeChar_nonAscii_ge128 (c : Char) (h : ¬ c.toNat ≤ 127) :
    ∀ b, b ∈ String.utf8EncodeChar c → 128 ≤ b.toNat := by
  unfold String.utf8EncodeChar
  dsimp only
  have h' : ¬ c.val.toNat ≤ 127 := h
  rw [ite_eq_right h']
  let n := c.val.toNat
  cases h2 : decide (n ≤ 2047) with
  | true =>
    have hb2 : n ≤ 2047 := of_decide_eq_true h2
    rw [ite_eq_left hb2]
    intro b hm
    cases hm with
    | head =>
      rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 32)) 192) (by decide : 224 < 256))]
      exact Nat.le_trans (by decide : 128 ≤ 192) (Nat.le_add_left 192 _)
    | tail _ hm2 =>
      cases hm2 with
      | head =>
        rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 64)) 128) (by decide : 192 < 256))]
        exact Nat.le_add_left 128 _
      | tail _ hm3 => cases hm3
  | false =>
    have hnb2 : ¬ n ≤ 2047 := of_decide_eq_false h2
    rw [ite_eq_right hnb2]
    cases h3 : decide (n ≤ 65535) with
    | true =>
      have hb3 : n ≤ 65535 := of_decide_eq_true h3
      rw [ite_eq_left hb3]
      intro b hm
      cases hm with
      | head =>
        rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 16)) 224) (by decide : 240 < 256))]
        exact Nat.le_trans (by decide : 128 ≤ 224) (Nat.le_add_left 224 _)
      | tail _ hm2 =>
        cases hm2 with
        | head =>
          rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 64)) 128) (by decide : 192 < 256))]
          exact Nat.le_add_left 128 _
        | tail _ hm3 =>
          cases hm3 with
          | head =>
            rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 64)) 128) (by decide : 192 < 256))]
            exact Nat.le_add_left 128 _
          | tail _ hm4 => cases hm4
    | false =>
      have hnb3 : ¬ n ≤ 65535 := of_decide_eq_false h3
      rw [ite_eq_right hnb3]
      intro b hm
      cases hm with
      | head =>
        rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 8)) 240) (by decide : 248 < 256))]
        exact Nat.le_trans (by decide : 128 ≤ 240) (Nat.le_add_left 240 _)
      | tail _ hm2 =>
        cases hm2 with
        | head =>
          rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 64)) 128) (by decide : 192 < 256))]
          exact Nat.le_add_left 128 _
        | tail _ hm3 =>
          cases hm3 with
          | head =>
            rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 64)) 128) (by decide : 192 < 256))]
            exact Nat.le_add_left 128 _
          | tail _ hm4 =>
            cases hm4 with
            | head =>
              rw [octetBelow_sh _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 64)) 128) (by decide : 192 < 256))]
              exact Nat.le_add_left 128 _
            | tail _ hm5 => cases hm5

theorem ba_get_at_sh {ba : ByteArray} {pre suf : List UInt8} {b : UInt8} {idx : Nat}
    (hidx : idx = pre.length) (hba : ba.data.toList = pre ++ b :: suf) (hlt : idx < ba.size) :
    ba.get idx hlt = b := by
  have heq : ba.get idx hlt = ba.data.toList[idx]'(by exact hlt) := rfl
  rw [heq]
  cases hidx
  have get_app : ∀ (p s : List UInt8) (x : UInt8) (h : p.length < (p ++ x :: s).length),
      (p ++ x :: s)[p.length]'h = x := by
    intro p s x
    induction p with
    | nil => intro _; rfl
    | cons _ ps ih => intro h; exact ih (Nat.lt_of_succ_lt_succ h)
  have hlt2 : pre.length < (pre ++ b :: suf).length := by rw [← hba]; exact hlt
  have hmem : ∀ (l1 l2 : List UInt8) (hl : l1 = l2) (i : Nat) (h1 : i < l1.length) (h2 : i < l2.length),
      l1[i]'h1 = l2[i]'h2 := by intro l1 l2 hl; cases hl; intro _ _ _; rfl
  exact (hmem ba.data.toList (pre ++ b :: suf) hba pre.length hlt hlt2).trans (get_app pre suf b hlt2)

theorem extractBytesAux_slice_sh (ba : ByteArray) (pre mid suf acc : List UInt8)
    (hba : ba.data.toList = pre ++ mid ++ suf) :
    extractBytesAux ba mid.length pre.length acc = acc.reverse ++ mid := by
  induction mid generalizing pre acc with
  | nil => exact (list_append_nil acc.reverse).symm
  | cons b rest ih =>
    have hlt : pre.length < ba.size := by
      change pre.length < ba.data.toList.length
      rw [hba, list_len_append, list_len_append]
      exact Nat.lt_of_lt_of_le (Nat.lt_add_of_pos_right (Nat.zero_lt_succ rest.length)) (Nat.le_add_right _ _)
    have hba1 : ba.data.toList = pre ++ b :: (rest ++ suf) := by
      rw [hba, list_append_assoc]; rfl
    have hget : ba.get pre.length hlt = b := ba_get_at_sh rfl hba1 hlt
    change (if h : pre.length < ba.size then
      extractBytesAux ba rest.length (pre.length + 1) (ba.get pre.length h :: acc) else _) = _
    rw [dite_eq_left hlt, hget]
    have hba2 : ba.data.toList = (pre ++ [b]) ++ rest ++ suf := by
      rw [list_append_assoc, list_append_assoc]; exact hba1
    have hlen : (pre ++ [b]).length = pre.length + 1 := by
      rw [list_len_append]; rfl
    rw [← hlen, ih (pre ++ [b]) (b :: acc) hba2, list_reverse_cons, list_append_assoc]
    rfl

theorem textHasOneBased_true (s : String) (pre suf : List UInt8) (b : UInt8)
    (hba : s.toByteArray.data.toList = pre ++ b :: suf) :
    textHasOneBased s ⟨pre.length + 1, Nat.succ_pos _⟩ = true := by
  unfold textHasOneBased
  apply decide_eq_true
  change pre.length + 1 ≤ s.toByteArray.data.toList.length
  rw [hba, list_len_append]
  exact Nat.add_le_add_left (Nat.succ_le_succ (Nat.zero_le suf.length)) pre.length

theorem textHasOneBased_false (s : String) :
    textHasOneBased s ⟨s.toByteArray.size + 1, Nat.succ_pos _⟩ = false := by
  unfold textHasOneBased
  exact decide_eq_false (Nat.not_succ_le_self _)

theorem textCharCodeOneBased_at (s : String) (pre suf : List UInt8) (b : UInt8) (hpos : 0 < b.toNat)
    (hba : s.toByteArray.data.toList = pre ++ b :: suf) :
    textCharCodeOneBased s ⟨pre.length + 1, Nat.succ_pos _⟩ = Except.ok ⟨b.toNat, hpos⟩ := by
  unfold textCharCodeOneBased
  dsimp only
  have hlt : pre.length < s.toByteArray.size := by
    change pre.length < s.toByteArray.data.toList.length
    rw [hba, list_len_append]
    exact Nat.lt_add_of_pos_right (Nat.zero_lt_succ suf.length)
  change (if h : pre.length < s.toByteArray.size then
    match mkCount? (s.toByteArray.get pre.length h).toNat with
    | none => Except.error "NUL byte rejected by SFT positivity constraint"
    | some c => Except.ok c
    else Except.error "character position out of bounds") = _
  rw [dite_eq_left hlt, ba_get_at_sh rfl hba hlt]
  unfold mkCount?
  rw [dite_eq_left hpos]

theorem textSliceOneBased_utf8 (s : String) (pre mid suf : List UInt8) (cs : List Char)
    (hlen : 0 < mid.length) (hba : s.toByteArray.data.toList = pre ++ mid ++ suf)
    (hmid : mid = utf8Bytes cs) :
    textSliceOneBased s ⟨pre.length + 1, Nat.succ_pos _⟩ ⟨mid.length, hlen⟩ = Except.ok (String.ofList cs) := by
  unfold textSliceOneBased
  dsimp only
  have hle : pre.length + mid.length ≤ s.toByteArray.size := by
    change pre.length + mid.length ≤ s.toByteArray.data.toList.length
    rw [hba, list_len_append, list_len_append]
    exact Nat.le_add_right _ _
  change (if pre.length + mid.length ≤ s.toByteArray.size then
    Except.ok (String.ofList (SFT.Host.Text.decode mid.length (extractBytesAux s.toByteArray mid.length pre.length [])))
    else Except.error "text slice out of bounds") = _
  rw [ite_eq_left hle, extractBytesAux_slice_sh s.toByteArray pre mid suf [] hba]
  change Except.ok (String.ofList (SFT.Host.Text.decode mid.length mid)) = Except.ok (String.ofList cs)
  rw [hmid, decode_utf8Bytes cs]

theorem strApp_nil_left (s : String) : strApp "" s = s := by
  rw [← string_ofList_chars s]
  exact strApp_ofList [] (SFT.Host.Text.chars s)

theorem strApp_nil_right (s : String) : strApp s "" = s := by
  rw [← string_ofList_chars s]
  exact (strApp_ofList (SFT.Host.Text.chars s) []).trans (congrArg String.ofList (list_append_nil _))

theorem strApp_assoc_sh (a b c : String) : strApp (strApp a b) c = strApp a (strApp b c) := by
  rw [← string_ofList_chars a, ← string_ofList_chars b, ← string_ofList_chars c]
  rw [strApp_ofList, strApp_ofList, strApp_ofList, strApp_ofList, list_append_assoc]

private theorem joinPairs_foldr : ∀ (xs : List String),
    (joinPairs xs).foldr strApp "" = xs.foldr strApp ""
  | [] => rfl
  | [a] => rfl
  | a :: b :: rest => by
    change strApp (strApp a b) ((joinPairs rest).foldr strApp "") =
      strApp a (strApp b (rest.foldr strApp ""))
    rw [joinPairs_foldr rest, strApp_assoc_sh]

private theorem joinPairs_len_lt : ∀ (a b : String) (rest : List String),
    (joinPairs (a :: b :: rest)).length < (a :: b :: rest).length
  | _, _, [] => Nat.lt_succ_self 1
  | _, _, [_] => Nat.lt_succ_self 2
  | _, _, c :: d :: tail =>
    Nat.succ_lt_succ (Nat.lt_trans (joinPairs_len_lt c d tail) (Nat.lt_succ_self _))

private theorem textJoinListAux_eq_foldr (fuel : Nat) :
    ∀ (xs : List String), xs.length ≤ fuel → textJoinListAux fuel xs = xs.foldr strApp "" := by
  induction fuel with
  | zero =>
    intro xs hle
    cases xs with
    | nil => rfl
    | cons _ _ => exact False.elim (Nat.not_succ_le_zero _ hle)
  | succ f ih =>
    intro xs hle
    cases xs with
    | nil => rfl
    | cons a rest =>
      cases rest with
      | nil => exact (strApp_nil_right a).symm
      | cons b tail =>
        change textJoinListAux f (joinPairs (a :: b :: tail)) = _
        have hlt : (joinPairs (a :: b :: tail)).length < (a :: b :: tail).length :=
          joinPairs_len_lt a b tail
        have hle' : (joinPairs (a :: b :: tail)).length ≤ f :=
          Nat.le_of_succ_le_succ (Nat.le_trans hlt hle)
        rw [ih (joinPairs (a :: b :: tail)) hle', joinPairs_foldr]

theorem textJoinList_eq_foldr (xs : List String) :
    textJoinList xs = xs.foldr strApp "" :=
  textJoinListAux_eq_foldr (xs.length + 1) xs (Nat.le_succ xs.length)

/-! ### 5. Wildcard-Free AST Extractors (Zero `_sparseCasesOn` / Zero `propext`) -/

def takeStmts : Nat → List Stmt → List Stmt
  | 0, _ => []
  | _ + 1, [] => []
  | k + 1, s :: rest => s :: takeStmts k rest

def nthStmt : Nat → List Stmt → Stmt
  | _, [] => .sSay (.eBool false)
  | 0, s :: _ => s
  | k + 1, _ :: rest => nthStmt k rest

def stmtWhileBody : Stmt → List Stmt
  | .sLet _ _ => []
  | .sSet _ _ => []
  | .sSay _ => []
  | .sReturn _ => []
  | .sIf _ _ _ => []
  | .sWhile _ wb => wb
  | .sCheck _ _ => []

def stmtIfThen : Stmt → List Stmt
  | .sLet _ _ => []
  | .sSet _ _ => []
  | .sSay _ => []
  | .sReturn _ => []
  | .sIf _ tb _ => tb
  | .sWhile _ _ => []
  | .sCheck _ _ => []

def stmtIfElse : Stmt → List Stmt
  | .sLet _ _ => []
  | .sSet _ _ => []
  | .sSay _ => []
  | .sReturn _ => []
  | .sIf _ _ eb => eb
  | .sWhile _ _ => []
  | .sCheck _ _ => []

def stmtCheckArms : Stmt → List (String × List String × List Stmt)
  | .sLet _ _ => []
  | .sSet _ _ => []
  | .sSay _ => []
  | .sReturn _ => []
  | .sIf _ _ _ => []
  | .sWhile _ _ => []
  | .sCheck _ arms => arms

def nthCheckArmBody : Nat → List (String × List String × List Stmt) → List Stmt
  | _, [] => []
  | 0, (_, _, body) :: _ => body
  | k + 1, _ :: rest => nthCheckArmBody k rest

def stmtCheckArmBody (k : Nat) (s : Stmt) : List Stmt :=
  nthCheckArmBody k (stmtCheckArms s)

end SFT.Applications.FoldProse.SelfHostCore
