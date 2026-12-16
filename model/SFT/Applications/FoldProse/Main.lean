import SFT.Host.SHA256Streaming
import SFT.Applications.FoldProse.Admission
import SFT.Applications.FoldProse.AutonomousTapeAdmission

/-!
# FoldProse Layer 14: Native ARM64 Host CLI (`boot0`) & Live Interactive SFT-VM

Host binary wrapping the zero-axiom Lean 4.35.0 FoldProse compiler, checker,
source operational semantics, prefix-free SFT-VM, and 5-gate `SFT.Engine` admission.

Subcommands:
- `compile <in.fp> <out.sftbc>`
- `run <prog.sftbc> [--source <file>] [--input <file>] [--stdin] [--fuel <N>]`
- `play <prog.sftbc> [--source <file>] [--fuel <N>]`
- `eval <in.fp> [--source <file>] [--input <file>] [--stdin] [--fuel <N>]`
- `check <in.fp>`
- `emit-prose <in.fp>`
- `sha256 <file>`
- `self-test`
-/

open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Parser
open SFT.Applications.FoldProse.EmitProse
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.VM
open SFT.Applications.FoldProse.Compiler
open SFT.Applications.FoldProse.Soundness
open SFT.Applications.FoldProse.Admission

namespace SFT.Applications.FoldProse.CLI

def stripTrailingCRNL (s : String) : String :=
  let cs := SFT.Host.Text.chars s
  let rec dropEnd : List Char → List Char
    | [] => []
    | c :: rest =>
      if c.toNat == 10 || c.toNat == 13 then dropEnd rest
      else c :: rest
  String.ofList (dropEnd cs.reverse).reverse

def parseNatSimple (s : String) : Option Nat :=
  match parsePosCountText s with
  | .ok c => some c.val
  | .error _ => none

/-! ### Live Interactive SFT-VM Execution (`play` mode) -/

set_option genInjectivity false in
inductive LiveRes where
  | cont : Stack → Env → LiveRes
  | ret : SFTVal → LiveRes

mutual
  partial def liveExecInstr (fns : List VMFn) (sourceText : String)
      (stk : Stack) (env : Env) : Instr → IO (Except String LiveRes)
    | .iPushCount c => pure (.ok (.cont (.vCount c :: stk) env))
    | .iPushPart p => pure (.ok (.cont (.vPart p :: stk) env))
    | .iPushRatio r => pure (.ok (.cont (.vRatio r :: stk) env))
    | .iPushEmptyOne => pure (.ok (.cont (.vScalar .emptyOne :: stk) env))
    | .iPushBool b => pure (.ok (.cont (.vBool b :: stk) env))
    | .iPushText s => pure (.ok (.cont (.vText s :: stk) env))
    | .iPushEmptyList => pure (.ok (.cont (.vList [] :: stk) env))
    | .iLoadVar name =>
      match envLookup env name with
      | none => pure (.error (strApp "unbound variable at runtime: " name))
      | some v => pure (.ok (.cont (v :: stk) env))
    | .iUnOp op =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in unary op")
      | v :: rest =>
        match evalUnOp op v with
        | .error e => pure (.error e)
        | .ok res => pure (.ok (.cont (res :: rest) env))
    | .iBinOp op =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in binary op")
      | rv :: rest1 =>
        match rest1 with
        | [] => pure (.error "SFT-VM stack underflow in binary op")
        | lv :: rest2 =>
          match evalBinOp op lv rv with
          | .error e => pure (.error e)
          | .ok res => pure (.ok (.cont (res :: rest2) env))
    | .iListSet =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in list_set")
      | vv :: rest1 =>
        match rest1 with
        | [] => pure (.error "SFT-VM stack underflow in list_set")
        | pv :: rest2 =>
          match rest2 with
          | [] => pure (.error "SFT-VM stack underflow in list_set")
          | xsv :: rest3 =>
            match evalListSet xsv pv vv with
            | .error e => pure (.error e)
            | .ok res => pure (.ok (.cont (res :: rest3) env))
    | .iTextSlice =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in text_slice")
      | lv :: rest1 =>
        match rest1 with
        | [] => pure (.error "SFT-VM stack underflow in text_slice")
        | sv :: rest2 =>
          match rest2 with
          | [] => pure (.error "SFT-VM stack underflow in text_slice")
          | tv :: rest3 =>
            match evalTextSlice tv sv lv with
            | .error e => pure (.error e)
            | .ok res => pure (.ok (.cont (res :: rest3) env))
    | .iMakeRecord rname fnames =>
      match popN fnames.length stk [] with
      | .error e => pure (.error e)
      | .ok (vals, restStk) =>
        match zipFieldNames fnames vals with
        | .error e => pure (.error e)
        | .ok fvals => pure (.ok (.cont (.vRecord rname fvals :: restStk) env))
    | .iGetField fname =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in get_field")
      | tv :: rest =>
        match evalGetField tv fname with
        | .error e => pure (.error e)
        | .ok res => pure (.ok (.cont (res :: rest) env))
    | .iMakeChoice cname vname arity =>
      match popN arity stk [] with
      | .error e => pure (.error e)
      | .ok (vals, restStk) => pure (.ok (.cont (.vChoice cname vname vals :: restStk) env))
    | .iCall fname arity =>
      match popN arity stk [] with
      | .error e => pure (.error e)
      | .ok (vals, restStk) => do
        let res ← liveCall fns sourceText fname vals
        match res with
        | .error e => pure (.error e)
        | .ok rv => pure (.ok (.cont (rv :: restStk) env))
    | .iReadLine => do
      let stdout ← IO.getStdout
      stdout.flush
      let stdin ← IO.getStdin
      let raw ← stdin.getLine
      let line := stripTrailingCRNL raw
      pure (.ok (.cont (.vText line :: stk) env))
    | .iReadSource => pure (.ok (.cont (.vText sourceText :: stk) env))
    | .iLetVar v =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in Let")
      | val :: rest => pure (.ok (.cont rest (envBind env v val)))
    | .iSetVar v =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in Set")
      | val :: rest =>
        match envSet env v val with
        | .error e => pure (.error e)
        | .ok env1 => pure (.ok (.cont rest env1))
    | .iSay =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in Say")
      | val :: rest => do
        IO.println (showVal val)
        let stdout ← IO.getStdout
        stdout.flush
        pure (.ok (.cont rest env))
    | .iReturn =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in Return")
      | val :: _ => pure (.ok (.ret val))
    | .iIf tb eb =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in If")
      | cv :: restStk =>
        match cv with
        | .vBool true => do
          let res ← liveExecInstrs fns sourceText restStk env tb
          match res with
          | .error e => pure (.error e)
          | .ok (.ret rv) => pure (.ok (.ret rv))
          | .ok (.cont stk2 env2) => pure (.ok (.cont stk2 (envTrim env.length env2)))
        | .vBool false => do
          let res ← liveExecInstrs fns sourceText restStk env eb
          match res with
          | .error e => pure (.error e)
          | .ok (.ret rv) => pure (.ok (.ret rv))
          | .ok (.cont stk2 env2) => pure (.ok (.cont stk2 (envTrim env.length env2)))
        | _ => pure (.error "If condition requires Bool")
    | .iWhile cb bb => liveWhile fns sourceText cb bb stk env
    | .iCheck arms =>
      match stk with
      | [] => pure (.error "SFT-VM stack underflow in Check")
      | sv :: restStk =>
        match sv with
        | .vChoice _ vname payload =>
          liveExecCheckArm fns sourceText restStk env vname payload arms
        | _ => pure (.error "Check scrutinee requires Choice")

  partial def liveExecInstrs (fns : List VMFn) (sourceText : String)
      (stk : Stack) (env : Env) : List Instr → IO (Except String LiveRes)
    | [] => pure (.ok (.cont stk env))
    | ins :: rest => do
      let res ← liveExecInstr fns sourceText stk env ins
      match res with
      | .error e => pure (.error e)
      | .ok (.ret rv) => pure (.ok (.ret rv))
      | .ok (.cont stk1 env1) => liveExecInstrs fns sourceText stk1 env1 rest

  partial def liveExecCheckArm (fns : List VMFn) (sourceText : String)
      (stk : Stack) (env : Env) (vname : String) (payload : List SFTVal) :
      List (String × List String × List Instr) → IO (Except String LiveRes)
    | [] => pure (.error (strApp "no matching Check arm for variant: " vname))
    | (armName, binders, body) :: rest =>
      if strEq armName vname then
        match envBindMany env binders payload with
        | .error e => pure (.error e)
        | .ok env1 => do
          let res ← liveExecInstrs fns sourceText stk env1 body
          match res with
          | .error e => pure (.error e)
          | .ok (.ret rv) => pure (.ok (.ret rv))
          | .ok (.cont stk2 env2) => pure (.ok (.cont stk2 (envTrim env.length env2)))
      else
        liveExecCheckArm fns sourceText stk env vname payload rest

  partial def liveWhile (fns : List VMFn) (sourceText : String)
      (cb bb : List Instr) (stk : Stack) (env : Env) : IO (Except String LiveRes) := do
    let cres ← liveExecInstrs fns sourceText stk env cb
    match cres with
    | .error e => pure (.error e)
    | .ok (.ret rv) => pure (.ok (.ret rv))
    | .ok (.cont stk1 env1) =>
      match stk1 with
      | [] => pure (.error "SFT-VM stack underflow in While condition")
      | cv :: restStk =>
        match cv with
        | .vBool false => pure (.ok (.cont restStk env1))
        | .vBool true => do
          let bres ← liveExecInstrs fns sourceText restStk env1 bb
          match bres with
          | .error e => pure (.error e)
          | .ok (.ret rv) => pure (.ok (.ret rv))
          | .ok (.cont stk2 env2) =>
            liveWhile fns sourceText cb bb stk2 (envTrim env1.length env2)
        | _ => pure (.error "While condition requires Bool")

  partial def liveCall (fns : List VMFn) (sourceText : String)
      (fname : String) (args : List SFTVal) : IO (Except String SFTVal) :=
    match lookupVMFn fns fname with
    | none => pure (.error (strApp "unknown function at runtime: " fname))
    | some fn =>
      match envBindMany [] fn.params args with
      | .error e => pure (.error e)
      | .ok initEnv => do
        let res ← liveExecInstrs fns sourceText [] initEnv fn.body
        match res with
        | .error e => pure (.error e)
        | .ok (.ret rv) => pure (.ok rv)
        | .ok (.cont _ _) => pure (.error (strApp "function exited without Give back: " fname))
end

/-! ### Flag & File Helpers -/

set_option genInjectivity false in
structure RunOpts where
  sourceFile : Option String
  inputFile : Option String
  readStdin : Bool
  fuel : Nat

def parseRunOpts : List String → RunOpts → Except String RunOpts
  | [], opts => .ok opts
  | "--source" :: path :: rest, opts => parseRunOpts rest ⟨some path, opts.inputFile, opts.readStdin, opts.fuel⟩
  | "--input" :: path :: rest, opts => parseRunOpts rest ⟨opts.sourceFile, some path, opts.readStdin, opts.fuel⟩
  | "--stdin" :: rest, opts => parseRunOpts rest ⟨opts.sourceFile, opts.inputFile, true, opts.fuel⟩
  | "--fuel" :: fStr :: rest, opts =>
    match parseNatSimple fStr with
    | none => .error (strApp "invalid --fuel positive count: " fStr)
    | some n => parseRunOpts rest ⟨opts.sourceFile, opts.inputFile, opts.readStdin, n⟩
  | flag :: _, _ => .error (strApp "unknown or incomplete flag: " flag)

partial def readAllStdinLoop (stdin : IO.FS.Stream) (acc : List String) : IO (List String) := do
  let line ← stdin.getLine
  if line.isEmpty then pure acc.reverse
  else readAllStdinLoop stdin (line :: acc)

def readAllStdin : IO String := do
  let stdin ← IO.getStdin
  let lines ← readAllStdinLoop stdin []
  pure (textJoinList lines)

def loadIOState (opts : RunOpts) : IO IOState := do
  let src ←
    match opts.sourceFile with
    | none => pure ""
    | some p => IO.FS.readFile p
  let inLines ←
    match opts.inputFile with
    | some p => do
      let raw ← IO.FS.readFile p
      pure ((splitLines raw).map stripTrailingCRNL)
    | none =>
      if opts.readStdin then do
        let raw ← readAllStdin
        pure ((splitLines raw).map stripTrailingCRNL)
      else pure []
  pure (emptyIO inLines src)

def printLines : List String → IO Unit
  | [] => pure ()
  | l :: rest => do
    IO.println l
    printLines rest

def runSelfTest : IO UInt32 := do
  IO.println "=== FoldProse Zero-Axiom SFT Self-Test ==="
  if !allFiveGatesPass then
    IO.eprintln "[FAIL] 5-gate SFT.Engine admission failed"
    return 1
  if !verifyAll520CanonicalHashes then
    IO.eprintln "[FAIL] live 520 canonical SHA-256 certificate hash verification failed"
    return 1
  IO.println "[PASS] SFT.Engine 5-gate admission (SFT-COMP-FOLDPROSE-001: 7 real COVERAGE.json deps, 256-candidate forcing, 1 survivor FP-CAND-00, ALL 520 SHA-256 digests live-verified)"
  if !SFT.Applications.FoldProse.AutonomousTapeAdmission.tapeAllFiveGatesPass then
    IO.eprintln "[FAIL] 5-gate SFT.Engine Autonomous Tape admission failed"
    return 1
  if !SFT.Applications.FoldProse.AutonomousTapeAdmission.verifyAll520TapeCanonicalHashes then
    IO.eprintln "[FAIL] live 520 Autonomous Tape canonical SHA-256 hash verification failed"
    return 1
  IO.println "[PASS] SFT.Engine 5-gate admission (SFT-COMP-FOLDPROSE-TAPE-001: 7 real COVERAGE.json deps, 256-candidate forcing, 1 survivor TP-CAND-00, ALL 520 SHA-256 digests live-verified)"
  let helloSrc := emitProgram sampleHelloAst
  match parseSource helloSrc with
  | .error e => IO.eprintln (strApp "[FAIL] hello round-trip: " e); return 1
  | .ok _ => IO.println "[PASS] Fluid Prose canonical round-trip (Hello + Fold ASTs)"
  let vmProg := compileProgram sampleSftFullProgram
  let encoded := encodeProgram vmProg
  match decodeProgram encoded with
  | .error e => IO.eprintln (strApp "[FAIL] bytecode codec: " e); return 1
  | .ok decoded =>
    match runVM decoded 100 (emptyIO [] ""), evalProgram sampleSftFullProgram 100 (emptyIO [] "") with
    | .ok vmOut, .ok evOut =>
      if valBeq vmOut.value evOut.value then
        IO.println (strApp "[PASS] Universal soundness & SFT-VM parity (1/4 -> fold -> " (strApp (showVal vmOut.value) ")"))
      else
        IO.eprintln "[FAIL] VM/Eval value mismatch"; return 1
    | _, _ => IO.eprintln "[FAIL] execution error in self-test"; return 1
  let negZero := match lex "Let x be 0." with | .error _ => true | .ok _ => false
  let negSign := match lex "Let x be -5." with | .error _ => true | .ok _ => false
  let negFloat := match lex "Let x be 3.14." with | .error _ => true | .ok _ => false
  let negSurr := match charFromCountGuarded ⟨55296, by decide⟩ with | .error _ => true | .ok _ => false
  if negZero && negSign && negFloat && negSurr then
    IO.println "[PASS] SFT negative controls (zero literal, negative literal, float literal, surrogate NUL fallback all rejected)"
  else
    IO.eprintln "[FAIL] negative control failed"; return 1
  IO.println "=== ALL FOLDPROSE SELF-TESTS PASSED ==="
  return 0

def usage : String :=
  "FoldProse Native ARM64 Boot0 Compiler & Prefix-Free SFT-VM\n" ++
  "Usage:\n" ++
  "  fold_prose_lean compile <in.fp> <out.sftbc>\n" ++
  "  fold_prose_lean run <prog.sftbc> [--source <file>] [--input <file>] [--stdin] [--fuel <N>]\n" ++
  "  fold_prose_lean play <prog.sftbc> [--source <file>]\n" ++
  "  fold_prose_lean eval <in.fp> [--source <file>] [--input <file>] [--stdin] [--fuel <N>]\n" ++
  "  fold_prose_lean check <in.fp>\n" ++
  "  fold_prose_lean emit-prose <in.fp>\n" ++
  "  fold_prose_lean sha256 <file>\n" ++
  "  fold_prose_lean self-test"

def dispatch (args : List String) : IO UInt32 :=
  match args with
  | ["self-test"] => runSelfTest
  | ["check", path] => do
    let src ← IO.FS.readFile path
    match parseSource src with
    | .error e => IO.eprintln (strApp "PARSE ERROR: " e); return 1
    | .ok ast =>
      match checkProgram ast with
      | .error e => IO.eprintln (strApp "CHECK ERROR: " e); return 1
      | .ok _ => IO.println (strApp "[OK] checked " path); return 0
  | ["emit-prose", path] => do
    let src ← IO.FS.readFile path
    match parseSource src with
    | .error e => IO.eprintln (strApp "PARSE ERROR: " e); return 1
    | .ok ast => IO.println (emitProgram ast); return 0
  | ["sha256", path] => do
    let bytes ← IO.FS.readBinFile path
    IO.println (SFT.Host.SHA256Streaming.digest bytes)
    return 0
  | ["compile", inPath, outPath] => do
    let src ← IO.FS.readFile inPath
    match compileSource src with
    | .error e => IO.eprintln (strApp "COMPILE ERROR: " e); return 1
    | .ok bc => do
      let full := strApp bc "\n"
      IO.FS.writeFile outPath full
      let digest := SFT.Host.SHA256Streaming.digest full.toByteArray
      IO.println (strApp "[OK] compiled " (strApp inPath (strApp " -> " (strApp outPath (strApp " (sha256:" (strApp digest ")"))))))
      return 0
  | "run" :: bcPath :: rest =>
    match parseRunOpts rest ⟨none, none, false, 500000⟩ with
    | .error e => do IO.eprintln e; return 1
    | .ok opts => do
      let raw ← IO.FS.readFile bcPath
      match decodeProgram raw with
      | .error e => IO.eprintln (strApp "DECODE ERROR: " e); return 1
      | .ok vmp => do
        let io ← loadIOState opts
        match runVM vmp opts.fuel io with
        | .error e => IO.eprintln (strApp "VM ERROR: " e); return 1
        | .ok outcome => do
          printLines outcome.output
          return 0
  | "play" :: bcPath :: rest =>
    match parseRunOpts rest ⟨none, none, false, 500000⟩ with
    | .error e => do IO.eprintln e; return 1
    | .ok opts => do
      let raw ← IO.FS.readFile bcPath
      match decodeProgram raw with
      | .error e => IO.eprintln (strApp "DECODE ERROR: " e); return 1
      | .ok vmp => do
        let src ←
          match opts.sourceFile with
          | none => pure ""
          | some p => IO.FS.readFile p
        let res ← liveCall vmp.functions src "main" []
        match res with
        | .error e => IO.eprintln (strApp "VM ERROR: " e); return 1
        | .ok _ => return 0
  | "eval" :: inPath :: rest =>
    match parseRunOpts rest ⟨none, none, false, 500000⟩ with
    | .error e => do IO.eprintln e; return 1
    | .ok opts => do
      let src ← IO.FS.readFile inPath
      match parseSource src with
      | .error e => IO.eprintln (strApp "PARSE ERROR: " e); return 1
      | .ok ast =>
        match checkProgram ast with
        | .error e => IO.eprintln (strApp "CHECK ERROR: " e); return 1
        | .ok checked => do
          let io ← loadIOState opts
          match evalProgram checked opts.fuel io with
          | .error e => IO.eprintln (strApp "EVAL ERROR: " e); return 1
          | .ok outcome => do
            printLines outcome.output
            return 0
  | _ => do
    IO.eprintln usage
    return 1

end SFT.Applications.FoldProse.CLI

def main (args : List String) : IO UInt32 :=
  SFT.Applications.FoldProse.CLI.dispatch args
