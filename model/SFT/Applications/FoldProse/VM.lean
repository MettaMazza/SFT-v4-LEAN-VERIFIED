import SFT.Applications.FoldProse.Bytecode

/-!
# FoldProse Layer 10: Deterministic Prefix-Free SFT-VM Stack Machine

Zero-axiom constructive execution engine for `VMProgram`:
- Operates exclusively on SFT-native `SFTVal` operands with an explicit stack,
  lexically scoped environments, and deterministic `IOState` ledger.
- Reuses `evalUnOp`, `evalBinOp`, `evalListSet`, `evalTextSlice`, `evalGetField`
  directly from `Semantics` so semantic preservation is exact and structural.
-/

namespace SFT.Applications.FoldProse.VM

open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode

abbrev Stack := List SFTVal

set_option genInjectivity false in
inductive VMRes where
  | cont : Stack → Env → IOState → VMRes
  | ret : SFTVal → IOState → VMRes

theorem VMRes.cont.inj {s1 s2 : Stack} {e1 e2 : Env} {i1 i2 : IOState}
    (h : VMRes.cont s1 e1 i1 = VMRes.cont s2 e2 i2) : s1 = s2 ∧ e1 = e2 ∧ i1 = i2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

theorem VMRes.ret.inj {v1 v2 : SFTVal} {i1 i2 : IOState}
    (h : VMRes.ret v1 i1 = VMRes.ret v2 i2) : v1 = v2 ∧ i1 = i2 := by
  cases h; exact ⟨rfl, rfl⟩

def popN : Nat → Stack → List SFTVal → Except String (List SFTVal × Stack)
  | 0, stk, acc => .ok (acc, stk)
  | _ + 1, [], _ => .error "SFT-VM stack underflow"
  | n + 1, v :: rest, acc => popN n rest (v :: acc)

def zipFieldNames : List String → List SFTVal → Except String (List (String × SFTVal))
  | [], [] => .ok []
  | [], _ :: _ => .error "record field count mismatch"
  | _ :: _, [] => .error "record field count mismatch"
  | k :: ks, v :: vs =>
    match zipFieldNames ks vs with
    | .error e => .error e
    | .ok rest => .ok ((k, v) :: rest)

abbrev VMCallFn := String → List SFTVal → IOState → Except String (SFTVal × IOState)
abbrev VMWhileFn := List Instr → List Instr → Stack → Env → IOState → Except String VMRes

mutual
  def execInstrWith (callFn : VMCallFn) (whileFn : VMWhileFn)
      (stk : Stack) (env : Env) (io : IOState) : Instr → Except String VMRes
    | .iPushCount c => .ok (.cont (.vCount c :: stk) env io)
    | .iPushPart p => .ok (.cont (.vPart p :: stk) env io)
    | .iPushRatio r => .ok (.cont (.vRatio r :: stk) env io)
    | .iPushEmptyOne => .ok (.cont (.vScalar .emptyOne :: stk) env io)
    | .iPushBool b => .ok (.cont (.vBool b :: stk) env io)
    | .iPushText s => .ok (.cont (.vText s :: stk) env io)
    | .iPushEmptyList => .ok (.cont (.vList [] :: stk) env io)
    | .iLoadVar name =>
      match envLookup env name with
      | none => .error (strApp "unbound variable at runtime: " name)
      | some v => .ok (.cont (v :: stk) env io)
    | .iUnOp op =>
      match stk with
      | [] => .error "SFT-VM stack underflow in unary op"
      | v :: rest =>
        match evalUnOp op v with
        | .error e => .error e
        | .ok res => .ok (.cont (res :: rest) env io)
    | .iBinOp op =>
      match stk with
      | [] => .error "SFT-VM stack underflow in binary op"
      | rv :: rest1 =>
        match rest1 with
        | [] => .error "SFT-VM stack underflow in binary op"
        | lv :: rest2 =>
          match evalBinOp op lv rv with
          | .error e => .error e
          | .ok res => .ok (.cont (res :: rest2) env io)
    | .iListSet =>
      match stk with
      | [] => .error "SFT-VM stack underflow in list_set"
      | vv :: rest1 =>
        match rest1 with
        | [] => .error "SFT-VM stack underflow in list_set"
        | pv :: rest2 =>
          match rest2 with
          | [] => .error "SFT-VM stack underflow in list_set"
          | xsv :: rest3 =>
            match evalListSet xsv pv vv with
            | .error e => .error e
            | .ok res => .ok (.cont (res :: rest3) env io)
    | .iTextSlice =>
      match stk with
      | [] => .error "SFT-VM stack underflow in text_slice"
      | lv :: rest1 =>
        match rest1 with
        | [] => .error "SFT-VM stack underflow in text_slice"
        | sv :: rest2 =>
          match rest2 with
          | [] => .error "SFT-VM stack underflow in text_slice"
          | tv :: rest3 =>
            match evalTextSlice tv sv lv with
            | .error e => .error e
            | .ok res => .ok (.cont (res :: rest3) env io)
    | .iMakeRecord rname fnames =>
      match popN fnames.length stk [] with
      | .error e => .error e
      | .ok (vals, restStk) =>
        match zipFieldNames fnames vals with
        | .error e => .error e
        | .ok fvals => .ok (.cont (.vRecord rname fvals :: restStk) env io)
    | .iGetField fname =>
      match stk with
      | [] => .error "SFT-VM stack underflow in get_field"
      | tv :: rest =>
        match evalGetField tv fname with
        | .error e => .error e
        | .ok res => .ok (.cont (res :: rest) env io)
    | .iMakeChoice cname vname arity =>
      match popN arity stk [] with
      | .error e => .error e
      | .ok (vals, restStk) => .ok (.cont (.vChoice cname vname vals :: restStk) env io)
    | .iCall fname arity =>
      match popN arity stk [] with
      | .error e => .error e
      | .ok (vals, restStk) =>
        match callFn fname vals io with
        | .error e => .error e
        | .ok (res, io1) => .ok (.cont (res :: restStk) env io1)
    | .iReadLine =>
      let res := ioReadLine io
      .ok (.cont (.vText res.1 :: stk) env res.2)
    | .iReadSource => .ok (.cont (.vText io.sourceText :: stk) env io)
    | .iLetVar v =>
      match stk with
      | [] => .error "SFT-VM stack underflow in Let"
      | val :: rest => .ok (.cont rest (envBind env v val) io)
    | .iSetVar v =>
      match stk with
      | [] => .error "SFT-VM stack underflow in Set"
      | val :: rest =>
        match envSet env v val with
        | .error e => .error e
        | .ok env1 => .ok (.cont rest env1 io)
    | .iSay =>
      match stk with
      | [] => .error "SFT-VM stack underflow in Say"
      | val :: rest => .ok (.cont rest env (ioSay io (showVal val)))
    | .iReturn =>
      match stk with
      | [] => .error "SFT-VM stack underflow in Return"
      | val :: _ => .ok (.ret val io)
    | .iIf tb eb =>
      match stk with
      | [] => .error "SFT-VM stack underflow in If"
      | cv :: restStk =>
        match cv with
        | .vBool true =>
          match execInstrsWith callFn whileFn restStk env io tb with
          | .error e => .error e
          | .ok (.ret rv io2) => .ok (.ret rv io2)
          | .ok (.cont stk2 env2 io2) => .ok (.cont stk2 (envTrim env.length env2) io2)
        | .vBool false =>
          match execInstrsWith callFn whileFn restStk env io eb with
          | .error e => .error e
          | .ok (.ret rv io2) => .ok (.ret rv io2)
          | .ok (.cont stk2 env2 io2) => .ok (.cont stk2 (envTrim env.length env2) io2)
        | .vCount _ => .error "If condition requires Bool"
        | .vPart _ => .error "If condition requires Bool"
        | .vRatio _ => .error "If condition requires Bool"
        | .vScalar _ => .error "If condition requires Bool"
        | .vText _ => .error "If condition requires Bool"
        | .vList _ => .error "If condition requires Bool"
        | .vRecord _ _ => .error "If condition requires Bool"
        | .vChoice _ _ _ => .error "If condition requires Bool"
    | .iWhile cb bb => whileFn cb bb stk env io
    | .iCheck arms =>
      match stk with
      | [] => .error "SFT-VM stack underflow in Check"
      | sv :: restStk =>
        match sv with
        | .vChoice _ vname payload =>
          execCheckArmWith callFn whileFn restStk env io vname payload arms
        | .vCount _ => .error "Check scrutinee requires Choice"
        | .vPart _ => .error "Check scrutinee requires Choice"
        | .vRatio _ => .error "Check scrutinee requires Choice"
        | .vScalar _ => .error "Check scrutinee requires Choice"
        | .vBool _ => .error "Check scrutinee requires Choice"
        | .vText _ => .error "Check scrutinee requires Choice"
        | .vList _ => .error "Check scrutinee requires Choice"
        | .vRecord _ _ => .error "Check scrutinee requires Choice"

  def execInstrsWith (callFn : VMCallFn) (whileFn : VMWhileFn)
      (stk : Stack) (env : Env) (io : IOState) : List Instr → Except String VMRes
    | [] => .ok (.cont stk env io)
    | ins :: rest =>
      match execInstrWith callFn whileFn stk env io ins with
      | .error e => .error e
      | .ok (.ret rv io1) => .ok (.ret rv io1)
      | .ok (.cont stk1 env1 io1) => execInstrsWith callFn whileFn stk1 env1 io1 rest

  def execCheckArmWith (callFn : VMCallFn) (whileFn : VMWhileFn)
      (stk : Stack) (env : Env) (io : IOState)
      (vname : String) (payload : List SFTVal) :
      List (String × List String × List Instr) → Except String VMRes
    | [] => .error (strApp "no matching Check arm for variant: " vname)
    | (armName, binders, body) :: rest =>
      if strEq armName vname then
        match envBindMany env binders payload with
        | .error e => .error e
        | .ok env1 =>
          match execInstrsWith callFn whileFn stk env1 io body with
          | .error e => .error e
          | .ok (.ret rv io2) => .ok (.ret rv io2)
          | .ok (.cont stk2 env2 io2) => .ok (.cont stk2 (envTrim env.length env2) io2)
      else
        execCheckArmWith callFn whileFn stk env io vname payload rest
end

mutual
  def vmCallFuel (fns : List VMFn) : Nat → VMCallFn
    | 0, _, _, _ => .error "call fuel exhausted"
    | fuel + 1, fname, args, io =>
      match lookupVMFn fns fname with
      | none => .error (strApp "unknown function at runtime: " fname)
      | some fn =>
        match envBindMany [] fn.params args with
        | .error err => .error err
        | .ok initEnv =>
          match execInstrsWith (vmCallFuel fns fuel) (vmWhileFuel fns fuel) [] initEnv io fn.body with
          | .error err => .error err
          | .ok (.ret rv io1) => .ok (rv, io1)
          | .ok (.cont _ _ _) => .error (strApp "function exited without Give back: " fname)

  def vmWhileFuel (fns : List VMFn) : Nat → VMWhileFn
    | 0, _, _, _, _, _ => .error "while loop fuel exhausted"
    | fuel + 1, cb, bb, stk, env, io =>
      match execInstrsWith (vmCallFuel fns fuel) (vmWhileFuel fns fuel) stk env io cb with
      | .error err => .error err
      | .ok (.ret rv io1) => .ok (.ret rv io1)
      | .ok (.cont stk1 env1 io1) =>
        match stk1 with
        | [] => .error "SFT-VM stack underflow in While condition"
        | cv :: restStk =>
          match cv with
          | .vBool false => .ok (.cont restStk env1 io1)
          | .vBool true =>
            match execInstrsWith (vmCallFuel fns fuel) (vmWhileFuel fns fuel) restStk env1 io1 bb with
            | .error err => .error err
            | .ok (.ret rv io2) => .ok (.ret rv io2)
            | .ok (.cont stk2 env2 io2) =>
              vmWhileFuel fns fuel cb bb stk2 (envTrim env1.length env2) io2
          | .vCount _ => .error "While condition requires Bool"
          | .vPart _ => .error "While condition requires Bool"
          | .vRatio _ => .error "While condition requires Bool"
          | .vScalar _ => .error "While condition requires Bool"
          | .vText _ => .error "While condition requires Bool"
          | .vList _ => .error "While condition requires Bool"
          | .vRecord _ _ => .error "While condition requires Bool"
          | .vChoice _ _ _ => .error "While condition requires Bool"
end

def runVM (prog : VMProgram) (fuel : Nat) (io : IOState) : Except String EvalOutcome :=
  match vmCallFuel prog.functions fuel "main" [] io with
  | .error e => .error e
  | .ok (v, ioFinal) => .ok ⟨v, ioFinal.outputRev.reverse, ioFinal.inputLines⟩

/-! ### Zero-Axiom SFT-VM Execution Witness -/

theorem runSampleHelloVM :
    runVM sampleHelloVM 10 (emptyIO [] "") =
    .ok ⟨.vCount countOne, ["Hello, FoldProse!"], []⟩ := rfl

end SFT.Applications.FoldProse.VM
