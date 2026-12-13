import SFT.Host.Utf8Read
import SFT.CrossBranchSynthesis.OwnershipLedgerEntryEvidence
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.CrossBranchSynthesis

abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → SFT.Host.EntryIO.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.mapM (convert n))
  | .obj fs => do return .object (← fs.mapM fun (k,v) => do return (k,← convert n v))
def main (args : List String) : IO Unit := do
  let raw ← SFT.Host.Utf8Read.readFile (args.getLast!)
  let parsed ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
  let value ← IO.ofExcept (convert (raw.utf8ByteSize+1) parsed)
  let observed ← IO.ofExcept (PriorInput.summarize value)
  if args.headD "" == "input" then
    SFT.Host.EntryIO.println (render (.boolean (PriorInput.valid observed)))
    return
  if !(SFT.Host.Text.equal (render (PriorInput.summaryValue observed)) (render (PriorInput.summaryValue PriorInput.registeredSummary))) then
    throw (IO.userError "Frozen V3 prior input differs from registered source")
  let projected ← IO.ofExcept (OwnershipLedger.fromPrior value)
  if !(SFT.Host.Text.equal (render (OwnershipLedger.value projected)) (render OwnershipLedger.record)) then
    throw (IO.userError "Frozen ownership ledger differs from registered source")
  if args.headD "" == "science" then
    SFT.Host.EntryIO.println (render OwnershipLedger.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in OwnershipLedgerEntryGrammar.candidates do
    match OwnershipLedgerEntryEvidence.decideCandidate (OwnershipLedgerEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match OwnershipLedgerEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",OwnershipLedgerEntryEvidence.registration sourceHash),
    ("census",OwnershipLedgerEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",OwnershipLedgerEntryEvidence.closure decisions),
    ("controls",OwnershipLedgerEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
