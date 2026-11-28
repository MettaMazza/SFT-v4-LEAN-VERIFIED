import SFT.Applications.Discovery.MaxDashboard
open SFT.Applications.Discovery CorpusRunner MaxDashboard Reports
open SFT.Host.Text

def require (name : String) (ok : Bool) : IO Unit := do
 if ok then Display.line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def main : IO Unit := do
 require "source ordered domain precedence" (SFT.Host.Text.equal (domain "III-1") "Condensed Matter" && SFT.Host.Text.equal (domain "C6s") "Self-Observation" && SFT.Host.Text.equal (domain "C10s") "Consciousness")
 require "source prefix pattern" (SFT.Host.Text.equal (domain "B123") "Precision EW" && SFT.Host.Text.equal (domain "D4x") "Other" && SFT.Host.Text.equal (domain "U7x") "Unification")
 require "absent condition" (SFT.Host.Text.equal (falsification "no condition") "")
 require "condition terminator" (SFT.Host.Text.equal (falsification "Falsification condition (test):  first\nsecond. External comparison") "first second")
 require "lowercase verified terminator" (SFT.Host.Text.equal (falsification "falsification condition: answer. Verified yes") "answer")
 require "truncation200" (decide ((chars (falsification (append "Falsification condition: " (String.ofList (List.replicate 201 'a'))))).length=203))
 let fixture : List Claim := [⟨"a","E","","",some (pure (.ok true))⟩,⟨"b","E","","",some (pure (.ok false))⟩,⟨"c","E","","",some (pure (.error "example"))⟩,⟨"d","O","","",none⟩]
 let rows ← runEstablished fixture
 require "callback statuses and established filter" (decide (rows.length=3) && decide (countStatus rows "PASS"=1) && decide (countStatus rows "FAIL"=1))
 let claims ← PhysicsRegistry.physicsClaims
 let results ← runEstablished claims
 require "all original established native callbacks" (decide (results.length=334) && decide (countStatus results "PASS"=334))
 IO.FS.writeFile "work/predictions1637.md" (predictionsMarkdown results)
 IO.FS.writeFile "work/falsification1637.md" (falsificationMarkdown results)
 IO.FS.writeFile "work/dashboard_fields1637.tsv" (append (intercalate "\n" (results.map (fun r => intercalate "\t" [r.claim.id,domain r.claim.id,falsification r.claim.statement,r.status]))) "\n")
