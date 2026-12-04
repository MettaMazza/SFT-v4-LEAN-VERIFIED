import SFT.CrossBranchSynthesis.PrimeVacuumIdentityEntryEvidence
import Lean
open SFT.Host.Canonical SFT.CrossBranchSynthesis

abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → Lean.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.toList.mapM (convert n))
  | .obj fs => do return .object (← fs.toList.mapM fun (k,v) => do return (k,← convert n v))
def main (args : List String) : IO Unit := do
  let raw ← IO.FS.readFile (args.getLast!)
  let parsed ← IO.ofExcept (Lean.Json.parse raw)
  let value ← IO.ofExcept (convert (raw.utf8ByteSize+1) parsed)
  let observed ← IO.ofExcept (PriorInput.summarize value)
  if args.headD "" == "input" then
    IO.println (render (.boolean (PriorInput.valid observed)))
    return
  if !(SFT.Host.Text.equal (render (PriorInput.summaryValue observed)) (render (PriorInput.summaryValue PriorInput.registeredSummary))) then
    throw (IO.userError "Frozen V3 prior input differs from registered source")
  if args.headD "" == "operations" then
    let inputs : List SFT.Physics.GeneratorOperations.CountInput := [.boolean false,.boolean true,.integer (-3),.integer (-1)] ++ (List.range 32).map (fun n => .integer (.ofNat n))
    let encode (v : Except String Nat) : CJ := match v with
      | .ok n => .integer (.ofNat n)
      | .error e => .text e
    IO.println (render (.array (inputs.map fun x => .array [encode (PrimeVacuumIdentity.multiplicativeOrderTwo x),encode (PrimeVacuumIdentity.vacuumFoldPeriod x)])))
    return
  if args.headD "" == "science" then
    IO.println (render PrimeVacuumIdentity.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PrimeVacuumIdentityEntryGrammar.candidates do
    match PrimeVacuumIdentityEntryEvidence.decideCandidate (PrimeVacuumIdentityEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PrimeVacuumIdentityEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PrimeVacuumIdentityEntryEvidence.registration sourceHash),
    ("census",PrimeVacuumIdentityEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PrimeVacuumIdentityEntryEvidence.closure decisions),
    ("controls",PrimeVacuumIdentityEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
