import SFT.Host.ListIteration
import SFT.Host.Utf8Read
import SFT.Applications.Discovery.USDEDaemon
import SFT.Applications.Discovery.PhysicsRegistry
open SFT.Host.Binary64 (Scalar)
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.USDECLI
open SFT.Applications.Discovery USDEConsole USDECommand Reports Display InferenceSweep
open SFT.Host.Text
def helpText : String := "\nSmithian Fold Theory of Everything — Universal Self-Discovery Engine (USDE)\n\nUsage:\n  python3 run_usde.py [options]\n\nOptions:\n  --sweep          Generate coordinate states and compute binary orbits.\n  --closed         Enumerate the closed-set algebra under folds 2,3,5,7.\n  --prove          Run the T1-T12 auto-proof matrix on candidate sectors.\n  --align          Solve polynomials for proven sectors and match against live PDG.\n  --discovery-sweep Sweep all parameter combinations for open-ended discoveries.\n  --null-baseline  Run the sweep, then re-run it against synthetic non-physical targets to measure the chance-alignment baseline.\n  --report         Generate a detailed publication-grade scientific Markdown report.\n  --ollama MODEL    Generate an LLM inference-driven scientific report using Ollama.\n  --daemon         Run autonomously at maximum capacity, incrementing N and exporting results.\n  --report-every N Set the number of new alignments required to trigger inference (default: 1).\n  --max-denom N    Set the maximum denominator depth (default: 60).\n  --analytical     Use analytical resolution instead of sweeps (for large N).\n  --verify-corpus  Run the entire verification suite on all 152 corpus claims.\n  --help           Show this help message.\n"
def initData (path : Option System.FilePath) : IO ParticleData.Loaded := do
 match path with
 | none =>
  warning "WARNING: 'particle' library unavailable — physical database limited to fundamental constants; PDG mass ratios excluded."
  return {rows := [],queries := {},database := USDEMatching.fundamentalDatabase}
 | some path =>
  try ParticleData.load path
  catch e =>
   warning (join ["WARNING: PDG particle harvest failed (",(CorpusRunner.ErrorText.render e),"); physical database limited to fundamental constants."])
   return {rows := [],queries := {available := true,values := ParticleData.queryNames.map (fun n => (n,.error (CorpusRunner.ErrorText.render e)))},database := USDEMatching.fundamentalDatabase}

def run (root reports : System.FilePath) (dataPath : Option System.FilePath) (args : List String) : IO UInt32 := do
 let parsed := parse args
 if let .error e := parsed then
  line e
  return 1
 let config := parsed.toOption.getD {}
 if config.command == .help then
  line helpText
  return 0
 let data ← initData dataPath
 match config.command with
 | .daemon => USDEDaemon.run data config root reports
 | .sweep =>
  line (join ["Executing sweep at depth N=",number config.limit,"..."])
  let closed := USDECore.closedSet config.limit.toNat
  line (join ["Scanned ",n closed.length," unique coordinates."])
  line "Sample of generated coordinates:"
  line (append (fractionList ((sortFractions closed).take 20)) " ...")
 | .closed =>
  line (join ["Enumerating closed set for seed depth ",number config.limit,"..."])
  let closed := USDECore.closedSet config.limit.toNat
  line (append "Closed-set size: " (n closed.length))
  line "\nCoordinates:"
  let mut text := "   "
  for x in sortFractions closed do
   let s := append (fractionText x) " "
   if (chars text).length+(chars s).length>100 then
    line text
    text := "   "
   text := append text s
  if (chars text).any (fun c => !c.isWhitespace) then line text
 | .prove =>
  line (join ["Running T1-T12 proof matrix on candidate sectors up to N=",number config.limit,"..."])
  discard <| autonomous data.queries config.limit true config.analytical
 | .align =>
  line "Running eigenvalue solver and cross-referencing against live PDG databases..."
  let result ← autonomous data.queries config.limit false config.analytical
  line (join ["Found ",n result.state.discoveredAlignments.length," alignments:"])
  for row in result.state.discoveredAlignments do
   let m := row.alignment
   line (join ["  Sector m=",number m.sector," -> Match: ",m.name," (calculated: ",FloatText.fixedScalar m.calculated 6,", measured: ",FloatText.fixedScalar m.measured 6,", dev: ",FloatText.fixedScalar m.deviationPct 4,"%)"])
 | .discovery =>
  line (join ["Running generative mathematical discovery sweep up to N=",number config.limit,"..."])
  let result ← sweep data.database config.limit true config.analytical
  IO.FS.createDirAll reports
  let path := (SFT.Host.Utf8Read.pathJoin reports "usde_discoveries_sweep.json")
  IO.FS.writeFile path (arrayText (result.alignments.map sweepFields))
  line (append "Significant alignments saved to: " path.toString)
 | .nullBaseline =>
  line (join ["Running discovery sweep and null baseline at depth N=",number config.limit,"..."])
  let result ← sweep data.database config.limit true config.analytical
  line ""
  let null ← nullBaseline data.database config.limit true config.analytical
  line ""
  let beyond := (result.alignments.filter USDESweep.AnnotatedAlignment.beyondChance).length
  let withinError := (result.alignments.filter (fun r => r.alignment.withinExperimentalError.getD false)).length
  line (join ["Real alignments: ",n result.alignments.length," total | ",n beyond," beyond chance expectation | ",n withinError," within 5-sigma experimental error"])
  line (append "Null alignments (synthetic targets): " (n null.nullAlignments))
 | .report =>
  line (join ["Generating publication-grade scientific report at depth N=",number config.limit,"..."])
  let path := (SFT.Host.Utf8Read.pathJoin reports "discovery_atlas.md")
  let count ← AcademicReport.generateAcademicReport data.queries config.limit path.toString
  line (join ["Report generated successfully with ",n count," sectors explained."])
  line (append "Location: " path.toString)
 | .ollama =>
  let model := config.model.getD ""
  line (join ["Generating LLM inference-driven scientific report using local Ollama model '",model,"'..."])
  let path := (SFT.Host.Utf8Read.pathJoin reports "discovery_atlas_inference.md")
  let count ← InferenceSector.generateInferenceReport data.queries config.limit model (SFT.Host.Utf8Read.pathJoin root "MASTER.md") path.toString
  line (join ["Report generated successfully with ",n count," sectors explained."])
  line (append "Location: " path.toString)
 | .verify =>
  line "Executing verification suite on all 152 corpus claims..."
  let result ← CorpusRunner.verifyEntireCorpus FoundationRegistry.pureClaims FoundationRegistry.emergenceClaims (← PhysicsRegistry.physicsClaims)
  return if result.failed>0 then 1 else 0
 | .none => pure ()
 | .help => pure ()
 return 0
end SFT.Applications.Discovery.USDECLI
