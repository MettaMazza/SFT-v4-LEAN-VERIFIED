from pathlib import Path
import sys,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned_analytical2029/sft/chemistry').resolve()));from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
spec=SPECS_BY_NUMBER['022'];s=(r/'MultimodalMolecularIdentityAnalysis.lean').read_text().replace('MultimodalMolecularIdentity','AnalyticalPerformanceBudget').replace('"021"','"022"');s='\n'.join('def claimId : String := '+json.dumps(spec.claim_id)if l.startswith('def claimId')else 'def targetIds : List String := '+json.dumps([t.target_id for t in spec.target_rows])if l.startswith('def targetIds')else l for l in s.splitlines())+'\n'
a=s.index('-- The original selector');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def priorNumbers : List String := (List.range 10).map (fun i=>Text.append "0" (toString (i+12)))
def rowLength : Value → Except String Nat
 | .object rows=>pure rows.length
 | .array rows=>pure rows.length
 | .text text=>pure (Text.chars text).length
 | .null | .boolean _ | .integer _=>throw "source value has no length"
def surfaceChecks : List String → Value → Except String Bool
 | [],_=>pure true
 | n::ns,analysis=>do
  let passed ← field analysis "claim_surface_checks" >>= fun row=>field row n >>= bool
  if passed then surfaceChecks ns analysis else pure false
def targetChecks : List String → Value → Except String Bool
 | [],_=>pure true
 | n::ns,analysis=>do
  let count ← field analysis "registered_target_checks" >>= fun row=>field row n >>= rowLength
  if count==8 then targetChecks ns analysis else pure false

def independentSurface (analysis : Value) : Except String (Nat × Bool) := do
 let audits ← field analysis "claims" >>= fun x=>field x "022" >>= fun x=>field x "immutable_dependency_audits"
 let count ← rowLength audits
 if count != 3 then return (count,false)
 let surfaces ← surfaceChecks priorNumbers analysis
 if !surfaces then return (count,false)
 pure (count,← targetChecks priorNumbers analysis)
'''+s[b:]
s=s.replace('let (selected,count,independent) ← independentSurface analysis','let (count,independent) ← independentSurface analysis').replace('("independent_withheld_identity",.text selected),\n ("independent_candidate_count",.integer (.ofNat count)),','("independent_dependency_audit_count",.integer (.ofNat count)),\n ("independent_prior_claim_surface_count",.integer 10),')
(r/'AnalyticalPerformanceBudgetAnalysis.lean').write_text(s);print('Translated original022 three audits and range12..21 surface/target conditions with short-circuit behavior')
