import SFT.Applications.Discovery.MaxDashboard
import SFT.Applications.Discovery.FloatText
import Std.Time.DateTime.Timestamp
namespace SFT.Applications.Discovery.MaxDashboardConsole
open SFT.Applications.Discovery CorpusRunner MaxDashboard Reports Display
open SFT.Host.Text

def timer : IO Float := do
 let stamp ← Std.Time.Timestamp.now
 return Float.ofInt stamp.val.toNanoseconds.val / 1000000000.0
def elapsed (start finish : Float) : String := append (FloatText.fixed (finish-start) 1) "s"
def writeReport (directory : System.FilePath) (filename content : String) : IO Unit := do
 IO.FS.createDirAll directory
 IO.FS.writeFile (directory / filename) content
 line (join ["  -> written to reports/",filename])
def heading (mode : String) (count : Nat) : IO Unit := do
 let bar := String.ofList (List.replicate 80 '=')
 line (append "\n" bar)
 line (join ["MODE: ",mode," — ",n count," established results"])
 line (append bar "\n")
def predictions (claims : List Claim) (directory : System.FilePath) : IO Unit := do
 let start ← timer
 let selected := claims.filter (fun c => SFT.Host.Text.equal c.kind "E")
 heading "PREDICTIONS DASHBOARD" selected.length
 let rows ← runEstablished selected
 let passed := countStatus rows "PASS"
 let failed := countStatus rows "FAIL"
 let errored := rows.length-passed-failed
 line (join ["  TOTAL: ",n rows.length," results   PASS: ",n passed,"   FAIL: ",n failed,"   ERROR: ",n errored])
 line (join ["  Time: ",elapsed start (← timer),"\n"])
 for (name,items) in grouped rows do
  let p := countStatus items "PASS"
  line (join ["  ",padRight 22 name," ",padLeft 4 (n items.length)," results   ",n p," pass   ",n (items.length-p)," fail/error"])
 writeReport directory "predictions_dashboard.md" (predictionsMarkdown rows)
def falsificationRegister (claims : List Claim) (directory : System.FilePath) : IO Unit := do
 let start ← timer
 let selected := claims.filter (fun c => SFT.Host.Text.equal c.kind "E")
 heading "FALSIFICATION REGISTER" selected.length
 let mut rows := []
 let mut count := 0
 for (claim,i) in selected.zipIdx do
  let f := falsification claim.statement
  if !f.isEmpty then count := count+1
  let row ← runClaim claim
  rows := rows++[row]
  if !f.isEmpty && i<10 then
   let status := if begins row.status "ERROR" then "ERROR" else row.status
   line (join ["  ",padRight 12 claim.id," ",padRight 5 status,"  ",String.ofList ((chars f).take 100),"..."])
 line (append "\n  Total results: " (n rows.length))
 line (append "  With explicit falsification condition: " (n count))
 line (append "  Time: " (elapsed start (← timer)))
 writeReport directory "falsification_register.md" (falsificationMarkdown rows)
end SFT.Applications.Discovery.MaxDashboardConsole
