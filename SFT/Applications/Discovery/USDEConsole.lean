import SFT.Applications.Discovery.MaxCensus
import SFT.Applications.Discovery.USDEAutonomous
import SFT.Applications.Discovery.USDENull
import SFT.Applications.Discovery.InferenceSector
import SFT.Applications.Discovery.ParticleData
import SFT.Applications.Discovery.MaxDashboardConsole
namespace SFT.Applications.Discovery.USDEConsole
open Lean
open SFT.Applications.Discovery USDEAutonomous USDEPhysics USDESweep USDEMatching Reports Display
open SFT.Applications.Discovery.InferenceSweep
open SFT.Host.Text

def banner (title : String) : IO Unit := do
 let bar := String.ofList (List.replicate 80 '=')
 line bar
 line title
 line bar
def seconds (start finish : Float) : String := FloatText.fixed (finish-start) 2
def warning (text : String) : IO Unit := do (← IO.getStderr).putStrLn text

structure TimedAutonomous extends AutonomousResult where
 elapsedSeconds : Float
structure TimedSweep extends SweepResult where
 elapsedSeconds : Float

def autonomous (particles : ParticleQueries) (limit : Int := 120) (console : Bool := true) (analytical : Bool := false) (initial : RuntimeState := {}) : IO TimedAutonomous := do
 if console then banner "UNIVERSAL SELF-DISCOVERY ENGINE (USDE) — ACTIVE SCAN"
 let start ← MaxDashboardConsole.timer
 let scan := candidateGroups limit.toNat analytical
 if console then
  if analytical then line (join ["Analytical scan up to depth N=",number limit," generated ",n scan.groups.length," candidate groups in ",seconds start (← MaxDashboardConsole.timer),"s."])
  else line (join ["Sweep depth N=",number limit," generated ",n scan.coordinatesScanned," coordinates in ",seconds start (← MaxDashboardConsole.timer),"s."])
  line (join ["Identified ",n scan.groups.length," candidate orbit groups. Running auto-proof matrix...\n"])
 let mut state := initial
 let mut proven := 0
 let mut visits := []
 let mut skipped := []
 for group in scan.groups do
  let result ← lift (autonomousScan particles ⟨[group],0⟩ state)
  state := result.state
  proven := proven+result.sectorsProven
  visits := visits++result.visits
  skipped := skipped++result.skippedMixedDenominators
  if console then
   for ds in result.skippedMixedDenominators do line (join ["  WARNING: skipping orbit group with mixed denominators ",integerList ds,"."])
  for visit in result.visits do
   if let some w := visit.physics.warning then warning w
   if console then
    line (join ["  Sector m=",number visit.sector," (size ",n visit.groupSize,") [T1-T4: ",if visit.proof.proves then "Pass" else "Fail","]"])
    if !visit.eigenvalues.isEmpty then
     line (join ["           Eigenvalues: [",intercalate ", " (visit.eigenvalues.map (fun v => join ["'",FloatText.fixed v 6,"'"])),"]"])
    for m in visit.physics.alignments do line (join ["           -> MATCHED TO PHYSICAL OBSERVABLE: ",m.name," (dev: ",FloatText.fixed m.deviationPct 4,"%)"])
 if console then
  line (join ["\nScan completed. Proven sectors (T1-T4): ",n proven," of ",n scan.groups.length," candidate groups."])
  line (append "Total physical alignments found: " (n state.discoveredAlignments.length))
 return {state,coordinatesScanned := scan.coordinatesScanned,candidateGroups := scan.groups.length,sectorsProven := proven,sectorsScanned := scan.groups.length,visits,skippedMixedDenominators := skipped,elapsedSeconds := (← MaxDashboardConsole.timer)-start}

def sweep (db : Database) (limit : Int := 120) (console : Bool := true) (analytical : Bool := false) : IO TimedSweep := do
 if console then banner "USDE GENERATIVE DISCOVERY SWEEP — OPEN SEARCH"
 let start ← MaxDashboardConsole.timer
 let scan := candidateGroups limit.toNat analytical
 if console then
  line (join ["Sweep depth N=",number limit," generated ",n scan.coordinatesScanned," coordinates."])
  line (join ["Scanning ",n scan.groups.length," candidate orbit groups across generalized cubic families...\n"])
  for group in scan.groups do
   let ds := MaxCensus.uniqueInts (group.map Fraction.denominator)
   if ds.length≠1 then line (join ["  WARNING: skipping orbit group with mixed denominators ",integerList (sortInts ds),"."])
 let result ← lift (discoverySweepScan db scan)
 if console then
  line (join ["Generative search completed in ",seconds start (← MaxDashboardConsole.timer),"s."])
  line (join ["Comparisons performed: ",n result.comparisonsPerformed,". Null expectation at 2% tolerance: ",FloatText.fixed result.nullExpectedAlignments 1," chance alignments."])
  line (join ["Found ",n result.alignments.length," alignments (",n (result.alignments.filter AnnotatedAlignment.beyondChance).length," beyond chance expectation)."])
  line "NOTE: statistical annotations are provisional observations, not certificates; adjudication is by reality-grade tests."
  for m in result.alignments.take 20 do
   line (join ["  Sector m=",padLeft 3 (number m.alignment.sector)," | Family: ",padRight 40 m.alignment.family," | Match: ",m.alignment.name," (dev: ",FloatText.fixed m.alignment.deviationPct 4,"%, sig: ",FloatText.fixed m.alignment.significance 2,", global: ",FloatText.fixed m.globalSignificance 2,")"])
  if result.alignments.length>20 then line (join ["  ... and ",n (result.alignments.length-20)," more alignments."])
 return {toSweepResult := result,elapsedSeconds := (← MaxDashboardConsole.timer)-start}

def nullBaseline (db : Database) (limit : Int := 120) (console : Bool := true) (analytical : Bool := false) : IO USDENull.NullSummary := do
 let result ← lift (← USDENull.runNullBaseline db 20260612 limit.toNat 5.0 analytical)
 if console then
  banner "USDE NULL BASELINE — SWEEP AGAINST SYNTHETIC (NON-PHYSICAL) TARGETS"
  line (join ["Synthetic targets: ",n result.dbSize," (log-uniform over the physical database span, seed ",number result.seed,")"])
  line (append "Comparisons performed: " (n result.comparisonsPerformed))
  line (join ["Chance alignments found: ",n result.nullAlignments," (analytic expectation ",FloatText.fixed result.analyticNullExpected 1,")"])
  line "Baseline counts are raw observations; they certify neither presence nor absence of physical information."
 return result

def jsonFloat (f : Float) : Lean.Json :=
 match Lean.Json.parse (FloatText.repr f) with | .ok v => v | .error _ => .str (FloatText.repr f)
def physicsJson (row : DiscoveredAlignment) : Lean.Json := Lean.Json.mkObj [
 ("name",.str row.alignment.name),("sector",toJson row.alignment.sector),("calculated",jsonFloat row.alignment.calculated),("measured",jsonFloat row.alignment.measured),("deviation_pct",jsonFloat row.alignment.deviationPct),("proves_t1_t4",.bool row.provesT1T4)]
def sweepJson (row : AnnotatedAlignment) : Lean.Json := Lean.Json.mkObj ([
 ("name",.str row.alignment.name),("sector",toJson row.alignment.sector),("family",.str row.alignment.family),("calculated",jsonFloat row.alignment.calculated),("measured",jsonFloat row.alignment.measured),("deviation_pct",jsonFloat row.alignment.deviationPct),("significance",jsonFloat row.alignment.significance)]++
 [("sigma_deviation",(row.alignment.sigmaDeviation.map jsonFloat).getD .null),("within_experimental_error",(row.alignment.withinExperimentalError.map Lean.Json.bool).getD .null)]++[
 ("expected_chance_matches",jsonFloat row.expectedChanceMatches),("global_significance",jsonFloat row.globalSignificance),("beyond_chance",.bool row.beyondChance)])
def boolText (value : Bool) : String := if value then "true" else "false"
def physicsFields (row : DiscoveredAlignment) : List (String × String) := [
 ("name",InferenceSector.quote row.alignment.name),("sector",number row.alignment.sector),("calculated",InferenceSector.jsonFloat row.alignment.calculated),("measured",InferenceSector.jsonFloat row.alignment.measured),("deviation_pct",InferenceSector.jsonFloat row.alignment.deviationPct),("proves_t1_t4",boolText row.provesT1T4)]
def sweepFields (row : AnnotatedAlignment) : List (String × String) := [
 ("name",InferenceSector.quote row.alignment.name),("sector",number row.alignment.sector),("family",InferenceSector.quote row.alignment.family),("calculated",InferenceSector.jsonFloat row.alignment.calculated),("measured",InferenceSector.jsonFloat row.alignment.measured),("deviation_pct",InferenceSector.jsonFloat row.alignment.deviationPct),("significance",InferenceSector.jsonFloat row.alignment.significance),
 ("sigma_deviation",(row.alignment.sigmaDeviation.map InferenceSector.jsonFloat).getD "null"),("within_experimental_error",(row.alignment.withinExperimentalError.map boolText).getD "null"),
 ("expected_chance_matches",InferenceSector.jsonFloat row.expectedChanceMatches),("global_significance",InferenceSector.jsonFloat row.globalSignificance),("beyond_chance",boolText row.beyondChance)]
def arrayText (rows : List (List (String × String))) : String :=
 InferenceSector.arrayText 0 (rows.map (InferenceSector.objectText 2))
end SFT.Applications.Discovery.USDEConsole
