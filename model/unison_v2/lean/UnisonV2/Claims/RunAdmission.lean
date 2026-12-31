import UnisonV2.Claims.Admission

def main : IO Unit := do
  let results := UnisonV2.Claims.Admission.verifyAllEightClaims
  let mut allOk := true
  IO.println "{"
  IO.println "  \"claims\": ["
  let total := results.length
  let mut idx := 0
  for (cid, hash, ok, viols) in results do
    if !ok then allOk := false
    let comma := if idx + 1 < total then "," else ""
    let vCount := viols.length
    IO.println s!"    \{\"claim_id\": \"{cid}\", \"source_hash\": \"{hash}\", \"all_5_engine_gates_passed\": {ok}, \"violations\": {vCount}}{comma}"
    if !ok then
      for v in viols do
        IO.eprintln s!"  [GATE FAIL] {cid}: {v}"
    idx := idx + 1
  IO.println "  ],"
  IO.println s!"  \"all_8_claims_admitted\": {allOk}"
  IO.println "}"
  if !allOk then
    throw (IO.userError "One or more SFT.Engine admission gates failed")
