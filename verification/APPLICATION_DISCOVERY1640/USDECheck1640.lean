import SFT.Applications.Discovery.USDECLI
open SFT.Applications.Discovery USDECommand USDEConsole USDEDaemon Reports Display InferenceSweep
open SFT.Host.Text

def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def checkConfig (args : List String) (check : Config → Bool) : Bool :=
 match parse args with | .ok c => check c | .error _ => false

def main : IO Unit := do
 require "no args help" (checkConfig [] (fun c => c.command == .help))
 require "help before invalidlimit" (checkConfig ["--help","--max-denom","bad"] (fun c => c.command == .help))
 require "first duplicate maxdenom" (checkConfig ["--sweep","--max-denom","7","--max-denom","9"] (fun c => decide (c.limit=7)))
 require "mode precedence" (checkConfig ["--align","--closed","--sweep"] (fun c => c.command == .sweep))
 require "daemon precedence" (checkConfig ["--sweep","--daemon"] (fun c => c.command == .daemon))
 require "default60" (checkConfig ["--align"] (fun c => decide (c.limit=60)))
 require "signed originallimit" (checkConfig ["--closed","--max-denom","-3"] (fun c => decide (c.limit=(-3))))
 require "report before ollama" (checkConfig ["--report","--ollama"] (fun c => c.command == .report))
 require "non daemon reportevery ignored" (checkConfig ["--closed","--report-every","bad"] (fun c => c.command == .closed))
 require "unknown flags no operation" (checkConfig ["--unknown"] (fun c => c.command == .none))
 require "invalid maxdenom error" (match parse ["--sweep","--max-denom"] with | .error e => SFT.Host.Text.equal e "Error: --max-denom requires an integer argument." | _ => false)
 require "daemon missing model error" (match parse ["--daemon","--ollama"] with | .error e => SFT.Host.Text.equal e "Error: --ollama requires a model name argument." | _ => false)
 let data ← ParticleData.load ((← IO.getEnv "SFT_PARTICLE_DATA").getD "reference/applications/particle-v0.26.2/src/particle/data")
 let auto ← autonomous data.queries 10 false
 let pureAuto ← lift (USDEAutonomous.autonomousLoop data.queries {} 10)
 require "console wrapper reuses exact autonomous result" (decide (auto.coordinatesScanned=pureAuto.coordinatesScanned) && decide (auto.sectorsProven=pureAuto.sectorsProven) && auto.state.discoveredAlignments.map physicsJson == pureAuto.state.discoveredAlignments.map physicsJson)
 let scan ← sweep data.database 6 false
 let pureScan ← lift (USDESweep.discoverySweep data.database 6)
 require "console wrapper reuses exact sweep result" (decide (scan.comparisonsPerformed=pureScan.comparisonsPerformed) && scan.alignments.map sweepJson == pureScan.alignments.map sweepJson)
 require "actual particle alignments present" (!auto.state.discoveredAlignments.isEmpty)
 IO.FS.writeFile "work/usde_physics1640.json" (arrayText (auto.state.discoveredAlignments.map physicsFields))
 IO.FS.writeFile "work/usde_sweep1640.json" (arrayText (scan.alignments.map sweepFields))
 let sample : USDEMatching.Alignment := {name:="fixture",sector:=3,family:="test",calculated:=1.0,measured:=1.0,deviationPct:=0.0,significance:=5.0,sigmaDeviation:=none,withinExperimentalError:=none}
 let annotated : USDESweep.AnnotatedAlignment := ⟨sample,0.0,12.0,true⟩
 require "absent sigma remains explicit null" ((sweepJson annotated).getObjValD "sigma_deviation" == .null && (sweepJson annotated).getObjValD "within_experimental_error" == .null)
 require "JSON binary64 roundtrip" (auto.state.discoveredAlignments.all (fun row => match floatField (physicsJson row) "calculated" with | .ok x => x.toBits == row.alignment.calculated.toBits | _ => false))
 let dir : System.FilePath := "work/usde_daemon1640"
 IO.FS.createDirAll dir
 IO.FS.writeFile (dir / "usde_daemon.log") ""
 let attempts ← IO.mkRef (0:Nat)
 let sleeps ← IO.mkRef (0:Nat)
 let cfg : Config := {command:=.daemon,model:=some "fixture",reportEvery:=1}
 let initial : State := {}
 let after ← step data cfg dir initial (fun _ => do
  let n ← attempts.get
  attempts.set (n+1)
  if n<2 then throw (IO.userError "fixture retry")) (pure "2000-01-01 00:00:00") (sleeps.modify (·+1))
 require "daemon retries three times" (decide ((← attempts.get)=3) && decide ((← sleeps.get)=2))
 require "successful report clears pending and advances5" (after.pending.isEmpty && decide (after.currentN=15) && !after.all.isEmpty)
 attempts.set 0
 let repeated ← step data cfg dir {after with currentN:=10} (fun _ => attempts.modify (·+1)) (pure "2000-01-01 00:00:00") (pure ())
 require "duplicate step emits no new report" (decide ((← attempts.get)=0) && decide (repeated.all.length=after.all.length))
 let failures ← IO.mkRef (0:Nat)
 let failed ← step data cfg dir initial (fun _ => do failures.modify (·+1); throw (IO.userError "fixture failure")) (pure "2000-01-01 00:00:00") (pure ())
 require "three failed reports retain pending and continue" (decide ((← failures.get)=3) && !failed.pending.isEmpty && decide (failed.currentN=15))
 require "empty model disables inference" (!shouldReport true (some "") 1 failed)
 require "negative report threshold retained" (shouldReport true (some "fixture") (-1) failed)
 line "PASS bounded daemon and actual-data integration"
