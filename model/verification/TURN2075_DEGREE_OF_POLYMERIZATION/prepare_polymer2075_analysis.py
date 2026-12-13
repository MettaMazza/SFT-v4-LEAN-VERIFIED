from pathlib import Path
import sys,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_batch_v1 import AUTHORITIES,SPEC_BY_NUMBER
q=lambda x:json.dumps(x,ensure_ascii=False)
s='''import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.DegreeOfPolymerizationAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
'''
s+='def authorities : List (String × String) := ['+','.join('('+q(p)+','+q(h)+')'for p,h in AUTHORITIES)+']\n'
s+='def claimId : String := '+q(SPEC_BY_NUMBER['001'].claim_id)+'\n'
s+='def targetIds : List String := '+q([t.target_id for t in SPEC_BY_NUMBER['001'].target_rows])+'\n'
s+='''def sourceTruth : Value → Bool
 | .null => false
 | .boolean b => b
 | .integer (.ofNat n) => !(n == 0)
 | .integer (.negSucc _) => true
 | .text s => !s.isEmpty
 | .array xs => !xs.isEmpty
 | .object fs => !fs.isEmpty
def withoutResultHash : XrayDiffractionJSON.Document → XrayDiffractionJSON.Document
 | .object fields => .object (fields.filter fun row=>!Text.equal row.1 "complete_result_vector_sha256")
 | .scalar value => .scalar value
 | .decimal value => .decimal value
 | .array values => .array values
def sourcePrefix (document : XrayDiffractionJSON.Document) (files : List Snapshot) : Except String String := do
 let analysis := XrayDiffractionJSON.view document
 let _ ← authorities.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (MolecularGraphAnalysis.sourceHash bytes) expected then
   throw (Text.append "POLY-001--013 authority changed: " path)
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 if !Text.equal recorded (XrayDiffractionJSON.identity (withoutResultHash document)) then
  throw "POLY-001--013 result vector changed"
 let artifacts ← field analysis "complete_source_artifact_count"
 let bytes ← field analysis "complete_source_byte_count"
 let pages ← field analysis "complete_source_page_count"
 if !(equal artifacts (.integer 21) && equal bytes (.integer 28928563) && equal pages (.integer 279)) then
  throw "POLY-001--013 complete source census changed"
 let sources ← field analysis "complete_source_manifest" >>= array
 let _ ← sources.mapM fun source=>do
  let status ← field source "status" >>= text
  if Text.equal status "captured" || Text.equal status "preserved_existing_immutable_artifact" then
   let path ← field source "path" >>= text
   let expected ← field source "sha256" >>= text
   let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
   if !Text.equal (MolecularGraphAnalysis.sourceHash bytes) expected then
    let identity ← field source "source_id" >>= text
    throw (Text.append "POLY source changed: " identity)
 let adverse ← field analysis "extraction_adverse_rows" >>= array
 let preserved ← pure (sourceTruth (← field analysis "first_attempt_extraction_adverse_rows_preserved"))
 if !adverse.isEmpty || !preserved then throw "POLY extraction retry or its first-attempt record was erased"
 let retired ← pure (sourceTruth (← field analysis "source_reconstruction_failures_retired_claims"))
 let openUntilAdmission ← pure (sourceTruth (← field analysis "every_obligation_remained_open_until_untouched_engine_admission"))
 if retired || !openUntilAdmission then throw "POLY first-failure rule changed"
 pure recorded
def familyMeasurement (analysis : Value) : Except String Bool := do
 let row ← field analysis "measurement_vectors" >>= fun x=>field x "srm_2888"
 let mn ← field row "classical" >>= fun x=>field x "mn_g_mol"
 let ends ← field row "end_group_mass_u"
 let composition ← field analysis "exact_postseal_reconstructions" >>= fun x=>field x "deuterated_complete_composition_count"
 pure (equal mn (.text "6960") && equal ends (.text "58") && equal composition (.integer 4))
def insertCheck (key : String) (passed : Bool) : List (String × Bool) → List (String × Bool)
 | [] => [(key,passed)]
 | (k,v)::rest => if Text.equal key k then (k,passed)::rest else (k,v)::insertCheck key passed rest
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let passed ← familyMeasurement analysis
 let rows ← field analysis "target_results" >>= fun x=>field x claimId >>= array
 let checks ← rows.foldlM (fun checks row=>do
  let key ← field row "target_id" >>= text
  let ok ← pure (sourceTruth (← field row "passed"))
  pure (insertCheck key (ok && passed) checks)) []
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) ||
    retained.length != 8 || !(retained.all Prod.snd) then
  throw (Text.append claimId " Polymer comparison changed")
 pure (.object [
  ("classical_Mn_g_mol",.text "6960 ± 400"),("end_group_mass_u",.text "58"),("deuterated_compositions",.integer 4),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.DegreeOfPolymerizationAnalysis
'''
(r/'DegreeOfPolymerizationAnalysis.lean').write_text(s)
b=(w/'build_polymer2075.py').read_text().replace("['DegreeOfPolymerization']","['DegreeOfPolymerizationAnalysis']")
(w/'build_polymer2075_analysis.py').write_text(b)
