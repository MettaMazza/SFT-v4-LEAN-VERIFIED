from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery';pins=json.loads((w/'pericyclic1941_authority_pin.json').read_text());v=w/'v3-runtime500'
obj={'files':[{'path':x['path'],'hash':x['sha256'],'bytes':x['bytes']}for x in pins],'preseal':json.loads((v/pins[4]['path']).read_text()),'analysis':json.loads((v/pins[6]['path']).read_text())}
(w/'pericyclic1941_source_input.json').write_text(json.dumps(obj))
s=(r/'SocialMultiAgentValidationProgram1808.lean').read_text();a=s.index('abbrev CJ');b=s.index('def protectedSnapshot');s='import SFT.Chemistry.PericyclicSource\nimport Lean\nopen SFT.Chemistry PericyclicSource\n'+s[a:b]
s+='''def replace (v : CJ) (key : String) (value : CJ) : CJ := match v with
 | .object fs => .object (fs.map fun p => if SFT.Host.Text.equal p.1 key then (key,value) else p)
 | other => other
def outcome (x : Except String Unit) : CJ := match x with
 | .ok _ => .text "PASS"
 | .error e => .text e
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/pericyclic1941_source_input.json"
 let j ← IO.ofExcept (Lean.Json.parse raw)
 let preseal ← IO.ofExcept (field j "preseal" >>= convert (raw.utf8ByteSize+1))
 let analysis ← IO.ofExcept (field j "analysis" >>= convert (raw.utf8ByteSize+1))
 let files ← IO.ofExcept ((← IO.ofExcept (items j "files")).mapM fun row => do
  return ({ path := ← text row "path", present := true, bytes := ← row.getObjValAs? Nat "bytes", hash := ← text row "hash" } : AdditionAnalysis.FileReceipt))
 let input : Input := ⟨files,preseal,analysis⟩
 let rows ← IO.ofExcept (JointCorrelationTargets.field analysis "primary_table_rows_in_source_order" >>= ConformerAnalysis.array)
 let badOrder := rows.reverse
 let results : CJ := .object [
  ("original",outcome (authority input)),
  ("changed_authority",outcome (authority {input with files := files.map fun f => {f with hash := "changed"}})),
  ("changed_seal",outcome (authority {input with preseal := replace preseal "sealed_payload_hash" (.text "changed")})),
  ("row_omission",outcome (authority {input with analysisDocument := replace analysis "primary_table_rows_in_source_order" (.array (rows.drop 1))})),
  ("row_order",outcome (authority {input with analysisDocument := replace analysis "primary_table_rows_in_source_order" (.array badOrder)}))]
 IO.println (SFT.Host.Canonical.render results)
'''
(w/'PericyclicSourceChecks1941.lean').write_text(s)
