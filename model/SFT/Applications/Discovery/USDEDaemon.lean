import SFT.Host.ListIteration
import SFT.Host.Utf8Read
import SFT.Applications.Discovery.USDEConsole
import SFT.Applications.Discovery.USDECommand
open SFT.Host.Binary64 (Scalar)
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.USDEDaemon
open SFT.Host.EntryIO (Json)
open SFT.Applications.Discovery USDEConsole Reports Display InferenceSweep
open SFT.Host.Text
set_option genInjectivity false in
structure Datum where
 sector : Int
 family : String
 name : String
 json : Json
 fields : List (String × String)

theorem Datum.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Datum.mk x0 x1 x2 x3 x4 = Datum.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Datum.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Datum.mk x0 x1 x2 x3 x4 = Datum.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Datum.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

set_option genInjectivity false in
structure State where
 currentN : Int := 10
 all : List Datum := []
 pending : List Datum := []

theorem State.mk.inj {x0 x1 x2 y0 y1 y2} (h : State.mk x0 x1 x2 = State.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem State.mk.inj_iff {x0 x1 x2 y0 y1 y2} : State.mk x0 x1 x2 = State.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def sameKey (a b : Datum) : Bool := decide (a.sector=b.sector) && SFT.Host.Text.equal a.family b.family && SFT.Host.Text.equal a.name b.name
def retain (state : State) (rows : List Datum) : State × Bool :=
 rows.foldl (fun (state,changed) row =>
  if state.all.any (sameKey row) then (state,changed)
  else ({state with all := state.all++[row],pending := state.pending++[row]},true)) (state,false)
def physicsDatum (row : USDEAutonomous.DiscoveredAlignment) : Datum :=
 ⟨row.alignment.sector,"static",row.alignment.name,physicsJson row,physicsFields row⟩
def sweepDatum (row : USDESweep.AnnotatedAlignment) : Datum :=
 ⟨row.alignment.sector,row.alignment.family,row.alignment.name,sweepJson row,sweepFields row⟩
def modelEnabled (model : Option String) : Bool := model.any (fun m => !m.isEmpty)
def shouldReport (changed : Bool) (model : Option String) (every : Int) (state : State) : Bool :=
 changed && modelEnabled model && decide (Int.ofNat state.pending.length≥every)
def appendLog (path : System.FilePath) (s : String) : IO Unit := do
 let handle ← IO.FS.Handle.mk path .append
 handle.putStr s

def inference (data : ParticleData.Loaded) (config : USDECommand.Config) (root reports : System.FilePath) (state : State) : IO Unit := do
 let model := config.model.getD ""
 if config.discoveryDaemon then
  discard <| InferenceSweep.generateInferenceReportSweep model ((SFT.Host.Utf8Read.pathJoin reports "discovery_atlas_inference_sweep.md")).toString (state.all.map Datum.json) (SFT.Host.Utf8Read.pathJoin root "MASTER.md")
 else
  discard <| InferenceSector.generateInferenceReport data.queries state.currentN model (SFT.Host.Utf8Read.pathJoin root "MASTER.md") ((SFT.Host.Utf8Read.pathJoin reports "discovery_atlas_inference.md")).toString true

def step (data : ParticleData.Loaded) (config : USDECommand.Config) (reports : System.FilePath) (state : State)
 (report : State → IO Unit) (clock : IO String := timestamp) (sleepRetry : IO Unit := IO.sleep 2000) : IO State := do
 let start ← MaxDashboardConsole.timer
 let analytical := config.analytical || decide (state.currentN>99)
 let (rows,scanned,proven,detail) ← if config.discoveryDaemon then do
  let result ← sweep data.database state.currentN false analytical
  let details := result.alignments.map (fun m => join ["   -> Alignment: Sector ",number m.alignment.sector," | Family: ",m.alignment.family," matches ",m.alignment.name," (dev: ",FloatText.fixedScalar m.alignment.deviationPct 4,"%, sig: ",FloatText.fixedScalar m.alignment.significance 2,")\n"])
  pure (result.alignments.map sweepDatum,result.coordinatesScanned,0,details)
 else do
  let result ← autonomous data.queries state.currentN false analytical
  let details := result.state.discoveredAlignments.map (fun m => join ["   -> Alignment: Sector ",number m.alignment.sector," matches ",m.alignment.name," (dev: ",FloatText.fixedScalar m.alignment.deviationPct 4,"%)\n"])
  pure (result.state.discoveredAlignments.map physicsDatum,result.coordinatesScanned,result.sectorsProven,details)
 let logLine := join ["[",← clock,"] N=",padLeft 3 (number state.currentN)," | Scanned=",padLeft 5 (n scanned),if config.discoveryDaemon then "" else join [" | Proven=",padLeft 2 (n proven)]," | Alignments=",n rows.length," | Time=",seconds start (← MaxDashboardConsole.timer),"s\n"]
 (← IO.getStdout).putStr logLine
 let logPath := (SFT.Host.Utf8Read.pathJoin reports "usde_daemon.log")
 appendLog logPath (append logLine (join detail))
 let (state,changed) := retain state rows
 let mut state := state
 if changed then
  IO.FS.writeFile ((SFT.Host.Utf8Read.pathJoin reports "usde_discoveries.json")) (arrayText (state.all.map Datum.fields))
  if shouldReport changed config.model config.reportEvery state then
   let msg := join ["[",← clock,"] Triggering local LLM inference via '",config.model.getD "","' for ",n state.pending.length," new discoveries...\n"]
   (← IO.getStdout).putStr msg
   appendLog logPath msg
   for attempt in [1,2,3] do
    try
     report state
     let msg := join ["[",← clock,"] LLM inference report updated successfully.\n"]
     (← IO.getStdout).putStr msg
     appendLog logPath msg
     state := {state with pending := []}
     break
    catch e =>
     let msg := join ["[",← clock,"] LLM report generation attempt ",n attempt," failed: ",(CorpusRunner.ErrorText.render e),"\n"]
     (← IO.getStdout).putStr msg
     appendLog logPath msg
     if attempt<3 then sleepRetry
 return {state with currentN := state.currentN+5}
partial def loop (data : ParticleData.Loaded) (config : USDECommand.Config) (root reports : System.FilePath) (state : State) : IO Unit := do
 let next ← step data config reports state (inference data config root reports)
 IO.sleep 1000
 loop data config root reports next

def run (data : ParticleData.Loaded) (config : USDECommand.Config) (root reports : System.FilePath) : IO Unit := do
 IO.FS.createDirAll reports
 line "USDE running in daemon mode. Logging to reports/usde_daemon.log..."
 if modelEnabled config.model then
  let output := if config.discoveryDaemon then "discovery_atlas_inference_sweep.md" else "discovery_atlas_inference.md"
  line (join ["Ollama reporting enabled using model '",config.model.getD "","'. Output: ",output])
  line (join ["Update trigger: every ",number config.reportEvery," new alignments."])
 line "Press Ctrl+C to terminate."
 let heading := join ["=== USDE Daemon started at ",← timestamp," ===\n"]
 let heading := if modelEnabled config.model then join [heading,"Ollama model: ",config.model.getD "","\nReport every: ",number config.reportEvery,"\n"] else heading
 IO.FS.writeFile ((SFT.Host.Utf8Read.pathJoin reports "usde_daemon.log")) heading
 loop data config root reports {}
end SFT.Applications.Discovery.USDEDaemon
