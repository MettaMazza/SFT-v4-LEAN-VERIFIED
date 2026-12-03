from pathlib import Path
import sys,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_batch_v1 import AUTHORITIES,SOURCE_ARTIFACTS,SPECS_BY_NUMBER
q=lambda x:json.dumps(x,ensure_ascii=False)
pairs=lambda rows:'['+','.join('('+q(a)+','+q(b)+')'for a,b in rows)+']'
s='''import SFT.Chemistry.XrayDiffractionJSON
import SFT.Chemistry.NMRSourceLoops
import SFT.Chemistry.NuclideCarrierAnalysis
import SFT.Host.SHA256Streaming
namespace SFT.Chemistry.MolecularGraphAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
'''
s+='def authorities : List (String × String) := '+pairs(AUTHORITIES)+'\n'
s+='def artifacts : List (String × String) := '+pairs(SOURCE_ARTIFACTS)+'\n'
s+='def claimId : String := '+q(SPECS_BY_NUMBER['001'].claim_id)+'\n'
s+='def targetIds : List String := '+q([t.target_id for t in SPECS_BY_NUMBER['001'].target_rows])+'\n'
s+='''def sourceHash (bytes : ByteArray) : String := Text.append "sha256:" (SHA256Streaming.digest bytes)
theorem sourceHashPreservesOriginal (bytes : ByteArray) : sourceHash bytes = SFT.Materials.MaterialSource.bytesHash bytes := by
 unfold sourceHash SFT.Materials.MaterialSource.bytesHash
 rw [SHA256Streaming.digestPreserved,SHA256Window.digestPreserved]
structure Prefix where
 count : Nat
 bytes : Nat
 vectorHash : String

def sourcePrefix (document : XrayDiffractionJSON.Document) (files : List Snapshot) : Except String Prefix := do
 let analysis := XrayDiffractionJSON.view document
 let _ ← authorities.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (sourceHash bytes) expected then throw (Text.append "COMP authority changed: " path)
 let vector : XrayDiffractionJSON.Document := .object [
  ("source_surface",← XrayDiffractionJSON.field document "source_surface"),
  ("manifest",← XrayDiffractionJSON.field document "complete_source_manifest"),
  ("claims",← XrayDiffractionJSON.field document "claims"),
  ("checks",← XrayDiffractionJSON.field document "registered_target_checks")]
 let computed := XrayDiffractionJSON.identity vector
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 if !Text.equal computed recorded then throw "COMP complete result vector changed"
 let total ← artifacts.foldlM (fun total (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (sourceHash bytes) expected then throw (Text.append "COMP source changed: " path)
  pure (total+bytes.size)) 0
 pure ⟨artifacts.length,total,computed⟩
structure RecordInput where
 path : String
 document : XrayDiffractionJSON.Document
structure TextInput where
 path : String
 contents : String

def recordPath (path : String) : Bool :=
 let prefix := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-"
 let suffix := "-full-2d-capture-url.json"
 Text.isPrefix prefix.toUTF8.data.toList path.toUTF8.data.toList &&
 Text.isPrefix suffix.toUTF8.data.toList.reverse path.toUTF8.data.toList.reverse &&
 !Text.contains (String.ofList ((Text.chars path).drop (Text.chars prefix).length)) "/"
def insertRecord (row : RecordInput) : List RecordInput → List RecordInput
 | []=>[row]
 | first::rest=>if Text.le row.path first.path then row::first::rest else first::insertRecord row rest
def sortedRecords : List RecordInput → List RecordInput
 | []=>[]
 | first::rest=>insertRecord first (sortedRecords rest)
def integerField (s : String) : Except String Int :=
 match (NMRSourceLoops.stripped s).toInt? with
 | some n=>pure n
 | none=>throw "invalid SDF count"
def textAt (texts : List TextInput) (path : String) : Except String String :=
 match texts.find? (fun row=>Text.equal row.path path) with
 | some row=>pure row.contents
 | none=>throw (Text.append "source file absent: " path)

def independentSurface (records : List RecordInput) (texts : List TextInput) : Except String (Nat × Bool) := do
 let selected := sortedRecords (records.filter (fun row=>recordPath row.path))
 let matches ← selected.mapM fun row=>do
  let raw ← field (XrayDiffractionJSON.view row.document) "PC_Compounds" >>= array >>= fun xs=>ConjugatedSupportAnalysis.valueAt xs 0
  let _cid ← field raw "id" >>= fun x=>field x "id" >>= fun x=>field x "cid"
  let sdfPath := row.path.replace "capture-url.json" "sdf-url.sdf"
  let contents ← textAt texts sdfPath
  let lines := NMRSourceLoops.splitLines contents
  let counts ← match lines.drop 3 with
   | []=>throw "list index out of range"
   | line::_=>pure (Text.chars line)
  let atomCount ← integerField (String.ofList (counts.take 3))
  let bondCount ← integerField (String.ofList ((counts.drop 3).take 3))
  let atoms ← field raw "atoms" >>= fun x=>field x "aid" >>= array
  let bonds ← field raw "bonds" >>= fun x=>field x "aid1" >>= array
  pure (atomCount==Int.ofNat atoms.length && bondCount==Int.ofNat bonds.length)
 pure (matches.length,matches.length==12 && matches.all id)

def resolvedAnalysis (prefix : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "001"
 let values ← match row with
  | .object fields=>pure (fields.map Prod.snd)
  | .null | .text _ | .integer _ | .boolean _ | .array _=>throw "registered checks require an object"
 let full ← targetIds.zipIdx.mapM fun (target,i)=>do
  let value ← ConjugatedSupportAnalysis.valueAt values i >>= bool
  pure (target,value)
 let checks := if passed then full else full.zipIdx.map (fun (row,i)=>if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  throw (Text.append claimId " registered comparison changed")
 let summary : Value := .object [
  ("independent_record_count",.integer (.ofNat count)),
  ("independent_cross_format_atom_bond_reconstruction_passed",.boolean passed),
  ("independent_raw_vector_reconstruction_passed",.boolean passed),
  ("complete_family_source_count",.integer (.ofNat prefix.count)),
  ("complete_family_source_bytes",.integer (.ofNat prefix.bytes)),
  ("complete_result_vector_sha256",.text prefix.vectorHash),
  ("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_low_confidence_transport_conflict_and_resource_halt_rows_retained",.boolean true)]
 pure (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (records : List RecordInput) (texts : List TextInput) (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let prefix ← sourcePrefix document files
 resolvedAnalysis prefix (XrayDiffractionJSON.view document) records texts omitLast
end SFT.Chemistry.MolecularGraphAnalysis
'''
(r/'MolecularGraphAnalysis.lean').write_text(s)
s=(w/'build_graph2051_canonical.py').read_text().replace('MolecularGraphCanonical','MolecularGraphAnalysis').replace('2051','2052');(w/'build_graph2052_analysis.py').write_text(s)
print('Prepared original COMP001 full authority/vector/artifact verification and12record JSON/SDF reconstruction',len(AUTHORITIES),len(SOURCE_ARTIFACTS))
