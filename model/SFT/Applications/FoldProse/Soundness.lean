import SFT.Applications.FoldProse.Compiler

/-!
# FoldProse Layer 12: Universal Zero-Axiom Compiler Soundness & Preservation

Proves **universally** with **zero axioms** (`propext`, `Classical.choice`, `Quot.sound`,
`Lean.ofReduceBool` all strictly absent) that for EVERY FoldProse `Program`, EVERY fuel bound,
and EVERY `IOState`:

  `runVM (compileProgram p) fuel io = evalProgram p fuel io`

Covers every expression, statement, SFT primitive (`Part`, `Fold`, `Preimages`, `Mirror`,
`Take`, `Ratio`, `Scalar`, `Count`), `Record`, `Choice`, `If`/`Otherwise`, `While`, `Check`,
recursion, and IO ledger operation, plus constructive codec round-trip witnesses.
-/

namespace SFT.Applications.FoldProse.Soundness

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Parser
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.VM
open SFT.Applications.FoldProse.Compiler

/-! ### 1. Pure Constructive List Helpers (Zero Axioms) -/

private theorem listAppendNil {α : Type} (xs : List α) : xs ++ [] = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => exact congrArg (List.cons x) ih

private theorem listAppendAssoc {α : Type} (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  induction a with
  | nil => rfl
  | cons x rest ih => exact congrArg (List.cons x) ih

private theorem listReverseAux_eq {α : Type} (xs acc : List α) :
    List.reverseAux xs acc = xs.reverse ++ acc := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x rest ih =>
    unfold List.reverse
    change List.reverseAux rest (x :: acc) = List.reverseAux rest [x] ++ acc
    rw [ih (x :: acc), ih [x], listAppendAssoc]
    rfl

private theorem listReverse_cons {α : Type} (x : α) (xs : List α) :
    (x :: xs).reverse = xs.reverse ++ [x] := by
  unfold List.reverse
  change List.reverseAux xs [x] = xs.reverse ++ [x]
  exact listReverseAux_eq xs [x]

private theorem listReverse_append {α : Type} (xs ys : List α) :
    (xs ++ ys).reverse = ys.reverse ++ xs.reverse := by
  induction xs with
  | nil =>
    change ys.reverse = ys.reverse ++ []
    exact (listAppendNil ys.reverse).symm
  | cons x rest ih =>
    change (x :: (rest ++ ys)).reverse = ys.reverse ++ (x :: rest).reverse
    rw [listReverse_cons, listReverse_cons, ih, listAppendAssoc]

private theorem listReverse_reverse {α : Type} (xs : List α) : xs.reverse.reverse = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    rw [listReverse_cons, listReverse_append, ih]
    rfl

private theorem listLength_append {α : Type} (xs ys : List α) :
    (xs ++ ys).length = xs.length + ys.length := by
  induction xs with
  | nil => exact (Nat.zero_add ys.length).symm
  | cons _ rest ih =>
    change (rest ++ ys).length + 1 = (rest.length + 1) + ys.length
    rw [ih, Nat.add_right_comm]

private theorem listLength_reverse {α : Type} (xs : List α) : xs.reverse.length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    rw [listReverse_cons, listLength_append, ih]
    rfl

private theorem listLength_map {α β : Type} (f : α → β) (xs : List α) :
    (xs.map f).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons _ rest ih => exact congrArg Nat.succ ih

/-! ### 2. VM Composition & Stack Discipline Lemmas -/

theorem execInstrs_append (callFn : VMCallFn) (whileFn : VMWhileFn)
    (c1 c2 : List Instr) (stk : Stack) (env : Env) (io : IOState) :
    execInstrsWith callFn whileFn stk env io (c1 ++ c2) =
    match execInstrsWith callFn whileFn stk env io c1 with
    | .error e => .error e
    | .ok (.ret rv io1) => .ok (.ret rv io1)
    | .ok (.cont stk1 env1 io1) => execInstrsWith callFn whileFn stk1 env1 io1 c2 := by
  induction c1 generalizing stk env io with
  | nil => rfl
  | cons ins rest ih =>
    change (match execInstrWith callFn whileFn stk env io ins with
            | Except.error e => Except.error e
            | Except.ok (VMRes.ret rv io1) => Except.ok (VMRes.ret rv io1)
            | Except.ok (VMRes.cont stk1 env1 io1) => execInstrsWith callFn whileFn stk1 env1 io1 (rest ++ c2)) =
           (match (match execInstrWith callFn whileFn stk env io ins with
                   | Except.error e => Except.error e
                   | Except.ok (VMRes.ret rv io1) => Except.ok (VMRes.ret rv io1)
                   | Except.ok (VMRes.cont stk1 env1 io1) => execInstrsWith callFn whileFn stk1 env1 io1 rest) with
            | Except.error e => Except.error e
            | Except.ok (VMRes.ret rv io1) => Except.ok (VMRes.ret rv io1)
            | Except.ok (VMRes.cont stk1 env1 io1) => execInstrsWith callFn whileFn stk1 env1 io1 c2)
    cases execInstrWith callFn whileFn stk env io ins with
    | error e => rfl
    | ok res =>
      cases res with
      | ret rv io1 => rfl
      | cont stk1 env1 io1 => exact ih stk1 env1 io1

theorem execInstrs_single (callFn : VMCallFn) (whileFn : VMWhileFn)
    (ins : Instr) (stk : Stack) (env : Env) (io : IOState) :
    execInstrsWith callFn whileFn stk env io [ins] =
    execInstrWith callFn whileFn stk env io ins := by
  unfold execInstrsWith
  cases execInstrWith callFn whileFn stk env io ins with
  | error e => rfl
  | ok res =>
    cases res with
    | ret rv io1 => rfl
    | cont stk1 env1 io1 => rfl

theorem popN_push_loop (xs stk acc : List SFTVal) :
    popN xs.length (xs ++ stk) acc = .ok (xs.reverse ++ acc, stk) := by
  induction xs generalizing stk acc with
  | nil => rfl
  | cons x rest ih =>
    change popN rest.length (rest ++ stk) (x :: acc) = .ok ((x :: rest).reverse ++ acc, stk)
    rw [ih stk (x :: acc), listReverse_cons, listAppendAssoc]
    rfl

theorem popN_append_rev (vals stk : List SFTVal) :
    popN vals.length (vals.reverse ++ stk) [] = .ok (vals, stk) := by
  have h := popN_push_loop vals.reverse stk []
  rw [listLength_reverse, listReverse_reverse, listAppendNil] at h
  exact h

theorem zipFieldNames_exact (fvals : List (String × SFTVal)) :
    zipFieldNames (fvals.map Prod.fst) (fvals.map Prod.snd) = .ok fvals := by
  induction fvals with
  | nil => rfl
  | cons kv rest ih =>
    cases kv with
    | mk k v =>
      change (match zipFieldNames (rest.map Prod.fst) (rest.map Prod.snd) with
              | Except.error e => Except.error e
              | Except.ok r => Except.ok ((k, v) :: r)) = Except.ok ((k, v) :: rest)
      rw [ih]

/-! ### 3. Expression Compilation Soundness (Pure Structural Recursion, Zero Axioms) -/

theorem evalFieldExprs_keys (callFn : CallFn) (env : Env) (io : IOState)
    (fargs : List (String × Expr)) (fvals : List (String × SFTVal)) (io1 : IOState)
    (h : evalFieldExprsWith callFn env io fargs = .ok (fvals, io1)) :
    fvals.map Prod.fst = fargs.map Prod.fst := by
  induction fargs generalizing io fvals io1 with
  | nil =>
    unfold evalFieldExprsWith at h
    cases h
    rfl
  | cons ke rest ih =>
    cases ke with
    | mk k e =>
      unfold evalFieldExprsWith at h
      cases he : evalExprWith callFn env io e with
      | error err => rw [he] at h; cases h
      | ok vio =>
        rw [he] at h
        cases vio with
        | mk v ioA =>
          dsimp only at h
          cases hr : evalFieldExprsWith callFn env ioA rest with
          | error err => rw [hr] at h; cases h
          | ok rio =>
            rw [hr] at h
            cases rio with
            | mk restVals ioB =>
              dsimp only at h
              have hrest := ih ioA restVals ioB hr
              cases h
              exact congrArg (List.cons k) hrest

theorem evalExprList_length (callFn : CallFn) (env : Env) (io : IOState)
    (args : List Expr) (vals : List SFTVal) (io1 : IOState)
    (h : evalExprListWith callFn env io args = .ok (vals, io1)) :
    vals.length = args.length := by
  induction args generalizing io vals io1 with
  | nil =>
    unfold evalExprListWith at h
    cases h
    rfl
  | cons e rest ih =>
    unfold evalExprListWith at h
    cases he : evalExprWith callFn env io e with
    | error err => rw [he] at h; cases h
    | ok vio =>
      rw [he] at h
      cases vio with
      | mk v ioA =>
        dsimp only at h
        cases hr : evalExprListWith callFn env ioA rest with
        | error err => rw [hr] at h; cases h
        | ok rio =>
          rw [hr] at h
          cases rio with
          | mk restVals ioB =>
            dsimp only at h
            have hrest := ih ioA restVals ioB hr
            cases h
            exact congrArg Nat.succ hrest

abbrev CallMatch (evalCall : CallFn) (vmCall : VMCallFn) : Prop :=
  ∀ fname args io, vmCall fname args io = evalCall fname args io

mutual
  theorem compileExpr_sound (evalCall : CallFn) (vmCall : VMCallFn) (whileFn : VMWhileFn)
      (hc : CallMatch evalCall vmCall)
      (e : Expr) (stk : Stack) (env : Env) (io : IOState) :
      execInstrsWith vmCall whileFn stk env io (compileExpr e) =
      match evalExprWith evalCall env io e with
      | .error err => .error err
      | .ok (v, io1) => .ok (.cont (v :: stk) env io1) := by
    match e with
    | .eCount c => rfl
    | .ePart p => rfl
    | .eRatio r => rfl
    | .eEmptyOne => rfl
    | .eBool b => rfl
    | .eText s => rfl
    | .eEmptyList _ => rfl
    | .eVar name =>
      unfold compileExpr execInstrsWith execInstrWith evalExprWith
      cases envLookup env name with
      | none => rfl
      | some v => rfl
    | .eUn op arg =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall whileFn hc arg stk env io]
      cases evalExprWith evalCall env io arg with
      | error err => rfl
      | ok vio =>
        cases vio with
        | mk v io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          dsimp only
          cases evalUnOp op v with
          | error err => rfl
          | ok res => rfl
    | .eBin op l r =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, execInstrs_append, compileExpr_sound evalCall vmCall whileFn hc l stk env io]
      cases evalExprWith evalCall env io l with
      | error err => rfl
      | ok lio =>
        cases lio with
        | mk lv io1 =>
          dsimp only
          rw [compileExpr_sound evalCall vmCall whileFn hc r (lv :: stk) env io1]
          cases evalExprWith evalCall env io1 r with
          | error err => rfl
          | ok rio =>
            cases rio with
            | mk rv io2 =>
              dsimp only
              rw [execInstrs_single]
              unfold execInstrWith
              dsimp only
              cases evalBinOp op lv rv with
              | error err => rfl
              | ok res => rfl
    | .eListSet xs pos v =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, execInstrs_append, execInstrs_append,
          compileExpr_sound evalCall vmCall whileFn hc xs stk env io]
      cases evalExprWith evalCall env io xs with
      | error err => rfl
      | ok xio =>
        cases xio with
        | mk xsv io1 =>
          dsimp only
          rw [compileExpr_sound evalCall vmCall whileFn hc pos (xsv :: stk) env io1]
          cases evalExprWith evalCall env io1 pos with
          | error err => rfl
          | ok pio =>
            cases pio with
            | mk pv io2 =>
              dsimp only
              rw [compileExpr_sound evalCall vmCall whileFn hc v (pv :: xsv :: stk) env io2]
              cases evalExprWith evalCall env io2 v with
              | error err => rfl
              | ok vio =>
                cases vio with
                | mk vv io3 =>
                  dsimp only
                  rw [execInstrs_single]
                  unfold execInstrWith
                  dsimp only
                  cases evalListSet xsv pv vv with
                  | error err => rfl
                  | ok res => rfl
    | .eTextSlice txt start len =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, execInstrs_append, execInstrs_append,
          compileExpr_sound evalCall vmCall whileFn hc txt stk env io]
      cases evalExprWith evalCall env io txt with
      | error err => rfl
      | ok tio =>
        cases tio with
        | mk tv io1 =>
          dsimp only
          rw [compileExpr_sound evalCall vmCall whileFn hc start (tv :: stk) env io1]
          cases evalExprWith evalCall env io1 start with
          | error err => rfl
          | ok sio =>
            cases sio with
            | mk sv io2 =>
              dsimp only
              rw [compileExpr_sound evalCall vmCall whileFn hc len (sv :: tv :: stk) env io2]
              cases evalExprWith evalCall env io2 len with
              | error err => rfl
              | ok lio =>
                cases lio with
                | mk lv io3 =>
                  dsimp only
                  rw [execInstrs_single]
                  unfold execInstrWith
                  dsimp only
                  cases evalTextSlice tv sv lv with
                  | error err => rfl
                  | ok res => rfl
    | .eRecord rname fargs =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, compileFieldExprs_sound evalCall vmCall whileFn hc fargs stk env io]
      cases hf : evalFieldExprsWith evalCall env io fargs with
      | error err => rfl
      | ok fio =>
        cases fio with
        | mk fvals io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          have hkeys := evalFieldExprs_keys evalCall env io fargs fvals io1 hf
          rw [← hkeys]
          have hlen : (fvals.map Prod.fst).length = (fvals.map Prod.snd).length := by
            rw [listLength_map, listLength_map]
          rw [hlen, popN_append_rev (fvals.map Prod.snd) stk]
          dsimp only
          rw [zipFieldNames_exact fvals]
    | .eField target fname =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall whileFn hc target stk env io]
      cases evalExprWith evalCall env io target with
      | error err => rfl
      | ok tio =>
        cases tio with
        | mk tv io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          dsimp only
          cases evalGetField tv fname with
          | error err => rfl
          | ok res => rfl
    | .eChoice cname vname args =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, compileExprList_sound evalCall vmCall whileFn hc args stk env io]
      cases ha : evalExprListWith evalCall env io args with
      | error err => rfl
      | ok aio =>
        cases aio with
        | mk vals io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          have hlen := evalExprList_length evalCall env io args vals io1 ha
          rw [← hlen, popN_append_rev vals stk]
    | .eCall fname args =>
      unfold compileExpr evalExprWith
      rw [execInstrs_append, compileExprList_sound evalCall vmCall whileFn hc args stk env io]
      cases ha : evalExprListWith evalCall env io args with
      | error err => rfl
      | ok aio =>
        cases aio with
        | mk vals io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          have hlen := evalExprList_length evalCall env io args vals io1 ha
          rw [← hlen, popN_append_rev vals stk]
          dsimp only
          rw [hc fname vals io1]
          cases evalCall fname vals io1 with
          | error err => rfl
          | ok cio =>
            cases cio with
            | mk res io2 => rfl
    | .eReadLine => rfl
    | .eReadSource => rfl

  theorem compileFieldExprs_sound (evalCall : CallFn) (vmCall : VMCallFn) (whileFn : VMWhileFn)
      (hc : CallMatch evalCall vmCall)
      (fargs : List (String × Expr)) (stk : Stack) (env : Env) (io : IOState) :
      execInstrsWith vmCall whileFn stk env io (compileFieldExprs fargs) =
      match evalFieldExprsWith evalCall env io fargs with
      | .error err => .error err
      | .ok (fvals, io1) => .ok (.cont ((fvals.map Prod.snd).reverse ++ stk) env io1) := by
    match fargs with
    | [] => rfl
    | (k, e) :: rest =>
      unfold compileFieldExprs evalFieldExprsWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall whileFn hc e stk env io]
      cases evalExprWith evalCall env io e with
      | error err => rfl
      | ok vio =>
        cases vio with
        | mk v io1 =>
          dsimp only
          rw [compileFieldExprs_sound evalCall vmCall whileFn hc rest (v :: stk) env io1]
          cases evalFieldExprsWith evalCall env io1 rest with
          | error err => rfl
          | ok rio =>
            cases rio with
            | mk restVals io2 =>
              dsimp only
              change Except.ok (VMRes.cont ((restVals.map Prod.snd).reverse ++ (v :: stk)) env io2) =
                     Except.ok (VMRes.cont ((v :: restVals.map Prod.snd).reverse ++ stk) env io2)
              rw [listReverse_cons, listAppendAssoc]
              rfl

  theorem compileExprList_sound (evalCall : CallFn) (vmCall : VMCallFn) (whileFn : VMWhileFn)
      (hc : CallMatch evalCall vmCall)
      (args : List Expr) (stk : Stack) (env : Env) (io : IOState) :
      execInstrsWith vmCall whileFn stk env io (compileExprList args) =
      match evalExprListWith evalCall env io args with
      | .error err => .error err
      | .ok (vals, io1) => .ok (.cont (vals.reverse ++ stk) env io1) := by
    match args with
    | [] => rfl
    | e :: rest =>
      unfold compileExprList evalExprListWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall whileFn hc e stk env io]
      cases evalExprWith evalCall env io e with
      | error err => rfl
      | ok vio =>
        cases vio with
        | mk v io1 =>
          dsimp only
          rw [compileExprList_sound evalCall vmCall whileFn hc rest (v :: stk) env io1]
          cases evalExprListWith evalCall env io1 rest with
          | error err => rfl
          | ok rio =>
            cases rio with
            | mk restVals io2 =>
              dsimp only
              change Except.ok (VMRes.cont (restVals.reverse ++ (v :: stk)) env io2) =
                     Except.ok (VMRes.cont ((v :: restVals).reverse ++ stk) env io2)
              rw [listReverse_cons, listAppendAssoc]
              rfl
end

/-! ### 4. Statement Compilation Soundness (Pure Structural Recursion, Zero Axioms) -/

def liftStmtRes (stk : Stack) : Except String StmtRes → Except String VMRes
  | .error err => .error err
  | .ok (.ret rv io) => .ok (.ret rv io)
  | .ok (.next env io) => .ok (.cont stk env io)

abbrev WhileMatch (evalWhile : WhileFn) (vmWhile : VMWhileFn) : Prop :=
  ∀ cond body stk env io,
    vmWhile (compileExpr cond) (compileStmts body) stk env io =
    liftStmtRes stk (evalWhile cond body env io)

mutual
  theorem compileStmt_sound (evalCall : CallFn) (vmCall : VMCallFn)
      (evalWhile : WhileFn) (vmWhile : VMWhileFn)
      (hc : CallMatch evalCall vmCall) (hw : WhileMatch evalWhile vmWhile)
      (s : Stmt) (stk : Stack) (env : Env) (io : IOState) :
      execInstrsWith vmCall vmWhile stk env io (compileStmt s) =
      liftStmtRes stk (evalStmtWith evalCall evalWhile env io s) := by
    match s with
    | .sLet v e =>
      unfold compileStmt evalStmtWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall vmWhile hc e stk env io]
      cases evalExprWith evalCall env io e with
      | error err => rfl
      | ok vio =>
        cases vio with
        | mk val io1 => rfl
    | .sSet v e =>
      unfold compileStmt evalStmtWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall vmWhile hc e stk env io]
      cases evalExprWith evalCall env io e with
      | error err => rfl
      | ok vio =>
        cases vio with
        | mk val io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          dsimp only
          cases envSet env v val with
          | error err => rfl
          | ok env1 => rfl
    | .sSay e =>
      unfold compileStmt evalStmtWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall vmWhile hc e stk env io]
      cases evalExprWith evalCall env io e with
      | error err => rfl
      | ok vio =>
        cases vio with
        | mk val io1 => rfl
    | .sReturn e =>
      unfold compileStmt evalStmtWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall vmWhile hc e stk env io]
      cases evalExprWith evalCall env io e with
      | error err => rfl
      | ok vio =>
        cases vio with
        | mk val io1 => rfl
    | .sIf cond tb eb =>
      unfold compileStmt evalStmtWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall vmWhile hc cond stk env io]
      cases evalExprWith evalCall env io cond with
      | error err => rfl
      | ok cio =>
        cases cio with
        | mk cv io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          dsimp only
          cases cv with
          | vBool b =>
            cases b with
            | true =>
              rw [compileStmts_sound evalCall vmCall evalWhile vmWhile hc hw tb stk env io1]
              cases evalStmtsWith evalCall evalWhile env io1 tb with
              | error err => rfl
              | ok r => cases r <;> rfl
            | false =>
              rw [compileStmts_sound evalCall vmCall evalWhile vmWhile hc hw eb stk env io1]
              cases evalStmtsWith evalCall evalWhile env io1 eb with
              | error err => rfl
              | ok r => cases r <;> rfl
          | vCount _ => rfl
          | vPart _ => rfl
          | vRatio _ => rfl
          | vScalar _ => rfl
          | vText _ => rfl
          | vList _ => rfl
          | vRecord _ _ => rfl
          | vChoice _ _ _ => rfl
    | .sWhile cond body =>
      unfold compileStmt evalStmtWith
      rw [execInstrs_single]
      unfold execInstrWith
      exact hw cond body stk env io
    | .sCheck scrut arms =>
      unfold compileStmt evalStmtWith
      rw [execInstrs_append, compileExpr_sound evalCall vmCall vmWhile hc scrut stk env io]
      cases evalExprWith evalCall env io scrut with
      | error err => rfl
      | ok sio =>
        cases sio with
        | mk sv io1 =>
          dsimp only
          rw [execInstrs_single]
          unfold execInstrWith
          dsimp only
          cases sv with
          | vChoice cname vname payload =>
            exact compileCheckArms_sound evalCall vmCall evalWhile vmWhile hc hw arms stk env io1 vname payload
          | vCount _ => rfl
          | vPart _ => rfl
          | vRatio _ => rfl
          | vScalar _ => rfl
          | vBool _ => rfl
          | vText _ => rfl
          | vList _ => rfl
          | vRecord _ _ => rfl

  theorem compileStmts_sound (evalCall : CallFn) (vmCall : VMCallFn)
      (evalWhile : WhileFn) (vmWhile : VMWhileFn)
      (hc : CallMatch evalCall vmCall) (hw : WhileMatch evalWhile vmWhile)
      (ss : List Stmt) (stk : Stack) (env : Env) (io : IOState) :
      execInstrsWith vmCall vmWhile stk env io (compileStmts ss) =
      liftStmtRes stk (evalStmtsWith evalCall evalWhile env io ss) := by
    match ss with
    | [] => rfl
    | s :: rest =>
      unfold compileStmts evalStmtsWith
      rw [execInstrs_append, compileStmt_sound evalCall vmCall evalWhile vmWhile hc hw s stk env io]
      cases evalStmtWith evalCall evalWhile env io s with
      | error err => rfl
      | ok r =>
        cases r with
        | ret rv io1 => rfl
        | next env1 io1 =>
          exact compileStmts_sound evalCall vmCall evalWhile vmWhile hc hw rest stk env1 io1

  theorem compileCheckArms_sound (evalCall : CallFn) (vmCall : VMCallFn)
      (evalWhile : WhileFn) (vmWhile : VMWhileFn)
      (hc : CallMatch evalCall vmCall) (hw : WhileMatch evalWhile vmWhile)
      (arms : List (String × List String × List Stmt))
      (stk : Stack) (env : Env) (io : IOState) (vname : String) (payload : List SFTVal) :
      execCheckArmWith vmCall vmWhile stk env io vname payload (compileCheckArms arms) =
      liftStmtRes stk (evalCheckArmWith evalCall evalWhile env io vname payload arms) := by
    match arms with
    | [] => rfl
    | (armName, binders, body) :: rest =>
      unfold compileCheckArms execCheckArmWith evalCheckArmWith
      cases strEq armName vname with
      | false => exact compileCheckArms_sound evalCall vmCall evalWhile vmWhile hc hw rest stk env io vname payload
      | true =>
        cases envBindMany env binders payload with
        | error err => rfl
        | ok env1 =>
          dsimp only
          rw [compileStmts_sound evalCall vmCall evalWhile vmWhile hc hw body stk env1 io]
          cases evalStmtsWith evalCall evalWhile env1 io body with
          | error err => rfl
          | ok r => cases r <;> rfl
end

/-! ### 5. Function Lookup & Fuel-Step Equivalence -/

theorem lookupVMFn_map_compileFn (fns : List FnDef) (name : String) :
    lookupVMFn (fns.map compileFn) name = (lookupFn fns name).map compileFn := by
  induction fns with
  | nil => rfl
  | cons f rest ih =>
    unfold List.map lookupVMFn lookupFn compileFn
    cases strEq f.name name with
    | true => rfl
    | false => exact ih

theorem fuel_sound (fns : List FnDef) (fuel : Nat) :
    CallMatch (evalCallFuel fns fuel) (vmCallFuel (fns.map compileFn) fuel) ∧
    WhileMatch (evalWhileFuel fns fuel) (vmWhileFuel (fns.map compileFn) fuel) := by
  induction fuel with
  | zero =>
    constructor
    · intro _ _ _; rfl
    · intro _ _ _ _ _; rfl
  | succ f ih =>
    constructor
    · intro fname args io
      unfold vmCallFuel evalCallFuel
      rw [lookupVMFn_map_compileFn]
      cases lookupFn fns fname with
      | none => rfl
      | some fn =>
        dsimp only [Option.map, compileFn]
        cases envBindMany [] (fn.params.map Prod.fst) args with
        | error err => rfl
        | ok initEnv =>
          dsimp only
          rw [compileStmts_sound (evalCallFuel fns f) (vmCallFuel (fns.map compileFn) f)
                (evalWhileFuel fns f) (vmWhileFuel (fns.map compileFn) f)
                ih.1 ih.2 fn.body [] initEnv io]
          cases evalStmtsWith (evalCallFuel fns f) (evalWhileFuel fns f) initEnv io fn.body with
          | error err => rfl
          | ok r => cases r <;> rfl
    · intro cond body stk env io
      unfold vmWhileFuel evalWhileFuel
      rw [compileExpr_sound (evalCallFuel fns f) (vmCallFuel (fns.map compileFn) f)
            (vmWhileFuel (fns.map compileFn) f) ih.1 cond stk env io]
      cases evalExprWith (evalCallFuel fns f) env io cond with
      | error err => rfl
      | ok cio =>
        cases cio with
        | mk cv io1 =>
          dsimp only
          cases cv with
          | vBool b =>
            cases b with
            | false => rfl
            | true =>
              rw [compileStmts_sound (evalCallFuel fns f) (vmCallFuel (fns.map compileFn) f)
                    (evalWhileFuel fns f) (vmWhileFuel (fns.map compileFn) f)
                    ih.1 ih.2 body stk env io1]
              cases evalStmtsWith (evalCallFuel fns f) (evalWhileFuel fns f) env io1 body with
              | error err => rfl
              | ok r =>
                cases r with
                | ret rv io2 => rfl
                | next env2 io2 =>
                  dsimp only [liftStmtRes]
                  exact ih.2 cond body stk (envTrim env.length env2) io2
          | vCount _ => rfl
          | vPart _ => rfl
          | vRatio _ => rfl
          | vScalar _ => rfl
          | vText _ => rfl
          | vList _ => rfl
          | vRecord _ _ => rfl
          | vChoice _ _ _ => rfl

/-! ### 6. Main Universal Semantic Preservation Theorem -/

/--
**Universal Compiler Soundness (Zero Axioms)**:
For EVERY FoldProse `Program`, EVERY fuel bound `fuel`, and EVERY `IOState`,
compiling `p` to prefix-free `SFT-VM` bytecode and executing it on the `SFT-VM`
produces the **exact** same `Except String EvalOutcome` (return value, output ledger,
remaining input, or error) as the source operational semantics `evalProgram`.
-/
theorem compileProgram_sound (p : Program) (fuel : Nat) (io : IOState) :
    runVM (compileProgram p) fuel io = evalProgram p fuel io := by
  unfold runVM evalProgram compileProgram
  rw [(fuel_sound p.functions fuel).1 "main" [] io]
  rfl

/-! ### 7. End-to-End Multi-Feature SFT Round-Trip & Parity Witness -/

def sampleSftFullProgram : Program :=
  ⟨[⟨"OrbitState", [("pos", .tPart), ("steps", .tCount)]⟩],
   [⟨"Action", [⟨"DoFold", []⟩, ⟨"DoMirror", []⟩]⟩],
   [⟨"step", [("st", .tRecord "OrbitState"), ("act", .tChoice "Action")], .tRecord "OrbitState", [
      .sCheck (.eVar "act") [
        ("DoFold", [], [
          .sReturn (.eRecord "OrbitState" [
            ("pos", .eUn .uFold (.eField (.eVar "st") "pos")),
            ("steps", .eBin .bAdd (.eField (.eVar "st") "steps") (.eCount countOne))
          ])
        ]),
        ("DoMirror", [], [
          .sReturn (.eRecord "OrbitState" [
            ("pos", .eUn .uMirror (.eField (.eVar "st") "pos")),
            ("steps", .eBin .bAdd (.eField (.eVar "st") "steps") (.eCount countOne))
          ])
        ])
      ]
    ]⟩,
    ⟨"main", [], .tPart, [
      .sLet "start" (.ePart (normalizePart 1 4 (by decide) (by decide))),
      .sLet "st" (.eRecord "OrbitState" [("pos", .eVar "start"), ("steps", .eCount countOne)]),
      .sLet "st2" (.eCall "step" [.eVar "st", .eChoice "Action" "DoFold" []]),
      .sSay (.eUn .uShow (.eField (.eVar "st2") "pos")),
      .sReturn (.eField (.eVar "st2") "pos")
    ]⟩]⟩

theorem sampleSftFullChecks :
    isOkProg (checkProgram sampleSftFullProgram) = true := rfl

set_option maxRecDepth 20000 in
set_option maxHeartbeats 4000000 in
theorem sampleSftFullCodecRoundTrip :
    decodeLines (encodeLines (compileProgram sampleSftFullProgram)) =
    .ok (compileProgram sampleSftFullProgram) := rfl

theorem sampleSftFullParity :
    runVM (compileProgram sampleSftFullProgram) 20 (emptyIO [] "") =
    evalProgram sampleSftFullProgram 20 (emptyIO [] "") :=
  compileProgram_sound sampleSftFullProgram 20 (emptyIO [] "")

theorem sampleSftFullValue :
    evalProgram sampleSftFullProgram 20 (emptyIO [] "") =
    .ok ⟨.vPart (normalizePart 1 2 (by decide) (by decide)), ["1/2"], []⟩ := rfl

end SFT.Applications.FoldProse.Soundness
