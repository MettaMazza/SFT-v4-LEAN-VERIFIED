from pathlib import Path
import sys,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned_analytical2029/sft/chemistry').resolve()));from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
spec=SPECS_BY_NUMBER['021'];s=(r/'ElectroanalyticalResponseAnalysis.lean').read_text().replace('ElectroanalyticalResponse','MultimodalMolecularIdentity').replace('"020"','"021"')
s='\n'.join('def claimId : String := '+json.dumps(spec.claim_id) if l.startswith('def claimId') else 'def targetIds : List String := '+json.dumps([t.target_id for t in spec.target_rows]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def independentSurface');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''-- The original selector consumes the hexadecimal suffix of the sealed SHA256 identity.
def selectionInteger (hash : String) : Except String Nat := do
 let suffix := (Text.chars hash).dropWhile (fun c=>c.toNat != 58)
 let digits := suffix.drop 1
 if suffix.isEmpty then throw "selection hash has no separator"
 if digits.isEmpty then throw "invalid hexadecimal selection identity"
 digits.foldlM (fun acc c=>do
  let n := c.toNat
  let digit ← if 48≤n && n≤57 then pure (n-48)
   else if 65≤n && n≤70 then pure (n-55)
   else if 97≤n && n≤102 then pure (n-87)
   else throw "invalid hexadecimal selection identity"
  pure (16*acc+digit)) 0

def independentSurface (analysis : Value) : Except String (String × Nat × Bool) := do
 let row ← field analysis "claims" >>= fun x=>field x "021"
 let candidates ← field row "candidate_identities" >>= array
 let names ← candidates.mapM NuclideCarrierAnalysis.text
 let names := SFT.Engine.sortIdentifiers names
 let selector ← field row "selection_input_hash" >>= NuclideCarrierAnalysis.text >>= selectionInteger
 if names.isEmpty then throw "integer modulo by zero"
 let selected ← ConjugatedSupportAnalysis.valueAt (names.map Value.text) (selector % names.length) >>= NuclideCarrierAnalysis.text
 let withheld ← field row "withheld_identity"
 let intersection ← field row "exact_support_intersection"
 let incidence ← field row "complete_record_candidate_incidence"
 let count ← match incidence with
  | .object rows=>pure rows.length
  | .array rows=>pure rows.length
  | .text text=>pure (Text.chars text).length
  | .null | .boolean _ | .integer _=>throw "source incidence has no length"
 pure (selected,names.length,equal (.text selected) withheld && equal intersection (.array [.text selected]) && count==3)
'''+s[b:]
s=s.replace('(analysis : Value) (inputs : List SurfaceInput)','(analysis : Value)').replace('let (pages,independent) ← independentSurface inputs','let (selected,count,independent) ← independentSurface analysis').replace('("independent_pdf_pages",.integer (.ofNat pages)),','("independent_withheld_identity",.text selected),\n ("independent_candidate_count",.integer (.ofNat count)),').replace(' (inputs : List SurfaceInput)','').replace(' inputs omitLast',' omitLast')
(r/'MultimodalMolecularIdentityAnalysis.lean').write_text(s)
print('Translated original021 hash-modulo selection, candidate sort/intersection/incidence and exact targets')
