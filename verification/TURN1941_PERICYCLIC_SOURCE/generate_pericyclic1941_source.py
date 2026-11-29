from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';src=w/'v3-runtime500/sft/chemistry/pericyclic_reaction_batch_v1.py'
t=ast.parse(src.read_text());authorities=next(ast.literal_eval(x.value)for x in t.body if isinstance(x,ast.Assign)and any(isinstance(n,ast.Name)and n.id=='AUTHORITIES'for n in x.targets));q=lambda s:json.dumps(s,ensure_ascii=False)
s='''import SFT.Chemistry.AdditionAnalysis
namespace SFT.Chemistry.PericyclicSource
open SFT.Host
open ConformerPrediction (get equal)
open JointCorrelationTargets (field)
open ConformerAnalysis (array)
structure Input where
 files : List AdditionAnalysis.FileReceipt
 preseal : Canonical.Value
 analysisDocument : Canonical.Value
'''
s+='def authorities : List (String × String) := ['+','.join('('+q(p)+','+q(h)+')'for p,h in authorities)+']\n'
s+='''def authority (input : Input) : Except String Unit := do
 let _ ← authorities.mapM fun (path,expected) => do
  let authorityMatches := match input.files.find? (fun r => Text.equal r.path path) with
   | none => false
   | some row => row.present && Text.equal row.hash expected
  if !authorityMatches then throw (Text.append "ORG-012 authority changed: " path)
  pure ()
 let fields ← match input.preseal with
  | .object fs => pure fs
  | .null | .boolean _ | .integer _ | .text _ | .array _ => throw "ORG-012 prediction seal changed"
 let unsealed : Canonical.Value := .object (fields.filter fun p => !Text.equal p.1 "sealed_payload_hash")
 let claimed := get input.preseal "sealed_payload_hash"
 if !equal claimed (.text "sha256:8c0734c27d86bf7dad75a3fa4399742dbb09566c6d6e828faa59abeea636c8d2") ||
  !equal (.text (Canonical.identity unsealed)) claimed ||
  !equal (get input.preseal "official_oa_archive_downloaded_or_opened_before_this_seal") (.boolean false) ||
  !equal (get input.preseal "exact_article_table_or_supplementary_rows_opened_before_this_seal") (.boolean false) ||
  !equal (get input.preseal "external_target_content_used_by_candidate_generator_or_eliminator") (.boolean false) then
  throw "ORG-012 prediction seal changed"
 let rows ← field input.analysisDocument "primary_table_rows_in_source_order" >>= array
 if rows.length != 32 then throw "ORG-012 complete primary-row boundary changed"
 let ordinals ← rows.mapM fun row => field row "ordinal"
 if !equal (.array ordinals) (.array ((List.range 32).map fun n => .integer (Int.ofNat (n+1)))) then
  throw "ORG-012 complete primary-row boundary changed"
 pure ()
end SFT.Chemistry.PericyclicSource
'''
(r/'SFT/Chemistry/PericyclicSource.lean').write_text(s)
s=(w/'build_addition1501_evidence_only.py').read_text().replace('AdditionEvidence','PericyclicSource').replace('AdditionGraphAudit','PericyclicSourceAudit').replace('addition1501_evidence','pericyclic1941_source').replace('1501_build','1941_build').replace('1501.lean','1941.lean')
(w/'build_pericyclic1941_source.py').write_text(s)
s=(w/'build_addition1501_evidence_only.py').read_text().replace('AdditionEvidence','PericyclicEvidence').replace('AdditionGraphAudit','PericyclicEvidenceAudit').replace('addition1501','pericyclic1941').replace('1501_build','1941_build').replace('1501.lean','1941.lean')
(w/'build_pericyclic1941_evidence.py').write_text(s)
