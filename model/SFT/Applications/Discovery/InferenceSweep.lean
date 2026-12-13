import SFT.Applications.Discovery.CorpusRunner
import SFT.Host.Utf8Read
import SFT.Host.EntryIO
import SFT.Applications.Discovery.AcademicReport
open SFT.Host.Binary64 (Scalar)
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.InferenceSweep
open SFT.Host.EntryIO (Json)
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Display
open SFT.Applications.Discovery.Reports
open SFT.Host.Text


private def post (args : IO.Process.SpawnArgs) (input : String) : IO IO.Process.Output := do
 let child ← IO.Process.spawn {args with stdin := .piped, stdout := .piped, stderr := .piped}
 let child ← do
  let (stdin,reader) ← child.takeStdin
  stdin.putStr input
  stdin.flush
  pure reader
 let out ← (SFT.Host.Utf8Read.readHandle child.stdout).asTask Task.Priority.dedicated
 let stderr ← SFT.Host.Utf8Read.readHandle child.stderr
 let exitCode ← child.wait
 match out.get with
 | .error e => throw e
 | .ok stdout => return {exitCode,stdout,stderr}

-- Prompt strings are original program data, not instructions to the translator.
def systemPrompt (masterText : String) : String := join ["You are an expert theoretical physicist specializing in the Smithian Fold Theory of Everything (SFTOE). Your task is to analyze candidate coordinate sectors and polynomial families generated in our sweep and write a deep, publication-grade academic analysis explaining the physical and algebraic significance of the findings.\n\nCRITICAL WARNING ON PARADIGM BIAS AND MATHEMATICAL CORRECTNESS:\n1. NO CONTINUUM PHYSICS: Do NOT reference standard QFT, gauge fields, continuous groups, or smooth spacetime metrics.\n2. DO NOT HALLUCINATE MATHEMATICS: The fold map is chaotic and non-associative. Verify all coordinate arithmetic.\n3. STRICT SFTOE ALGEBRA: Focus purely on coordinate confinement, binary state-space trees, and the balance points of the sector-associated polynomial roots.\n\n",masterText,"\n"]

def payload (model prompt system : String) : Json := Json.mkObj [
 ("model",.str model),("prompt",.str prompt),("system",.str system),
 ("stream",.bool false),("options",Json.mkObj [("num_ctx",.num ⟨16384,0⟩)])]

abbrev Transport := Json → IO Json
-- Only the translated Lean program uses this adapter; native validation injects responses.
def request (body : Json) : IO Json := do
 let result ← post {cmd := "/usr/bin/curl",args := #["--silent","--show-error","--fail-with-body","--max-time","180","--header","Content-Type: application/json","--data-binary","@-","http://localhost:11434/api/generate"]} body.compress
 if result.exitCode.toNat != 0 then throw (IO.userError result.stderr)
 match Json.parse result.stdout with
 | .error e => throw (IO.userError e)
 | .ok result => return result

def readMaster (masterPath : System.FilePath) : IO String := do
 if ← masterPath.pathExists then SFT.Host.Utf8Read.readFile masterPath else pure ""
def timestamp : IO String := do
 let result ← SFT.Host.Utf8Read.output {cmd := "/bin/date",args := #["+%Y-%m-%d %H:%M:%S"]}
 return String.ofList ((chars result.stdout).filter (fun c => decide (c.toNat≠10 ∧ c.toNat≠13)))
def reportDirectory (path : System.FilePath) : System.FilePath :=
 match SFT.Host.Utf8Read.parentPath path with
 | none => "usde_reports"
 | some parent => if SFT.Host.Text.equal parent.toString "" then "usde_reports" else parent

def readCache (path : System.FilePath) : IO Json := do
 try
  if ← path.pathExists then
   match Json.parse (← SFT.Host.Utf8Read.readFile path) with
   | .ok value => return value
   | .error _ => return Json.mkObj []
  else return Json.mkObj []
 catch _ => return Json.mkObj []
def cacheSet (cache : Json) (key : String) (value : Json) : Except String Json := do
 let object ← cache.getObj?
 return Json.mkObj ((object.filter (fun p => !(SFT.Host.Text.equal p.1 key)))++[(key,value)])
def strField (data : Json) (key : String) : Except String String := do
 let value ← data.getObjVal? key
 value.getStr?
def floatValue : Json → Except String Scalar
 | .num n => .ok (let v := Scalar.ofScientific n.mantissa.natAbs true n.exponent; if n.mantissa < 0 then -v else v)
 | _ => .error "expected number"
def floatField (data : Json) (key : String) : Except String Scalar := do
 floatValue (← data.getObjVal? key)
def rankValue (data : Json) : Scalar :=
 match data.getObjVal? "global_significance" with
 | .ok v => (floatValue v).toOption.getD 0.0
 | .error _ => (floatField data "significance").toOption.getD 0.0
def deviationValue (data : Json) : Scalar := (floatField data "deviation_pct").toOption.getD 1.0
-- Stable ordering is the source tuple (-global_or_local_significance, deviation).
def selectTargets (rows : List Json) : List Json :=
 (USDESweep.stableSort rows (fun a b => if rankValue a == rankValue b then decide (deviationValue a ≤ deviationValue b) else decide (rankValue a ≥ rankValue b))).take 50

def keyPart (s : String) (replaceStar : Bool) : String :=
 String.ofList ((chars s).map (fun c => if c=='/' || (replaceStar && c=='*') then '_' else c))
set_option genInjectivity false in
structure Datum where
 sector : Int
 family : String
 name : String
 calculated : Scalar
 measured : Scalar
 deviation : Scalar
 significance : Scalar

theorem Datum.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Datum.mk x0 x1 x2 x3 x4 x5 x6 = Datum.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Datum.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Datum.mk x0 x1 x2 x3 x4 x5 x6 = Datum.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Datum.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def datum (row : Json) : Except String Datum := do
 let sector ← (← row.getObjVal? "sector").getInt?
 let family ← strField row "family"
 let name ← strField row "name"
 let calculated ← floatField row "calculated"
 let measured ← floatField row "measured"
 let deviation ← floatField row "deviation_pct"
 let significance ← floatField row "significance"
 return {sector,family,name,calculated,measured,deviation,significance}
def cacheKey (d : Datum) : String := join ["sweep_",number d.sector,"_",keyPart d.family true,"_",keyPart d.name false]
def prompt (d : Datum) : String := join [
 "Analyze the following generative discovery datum:\n- Sector m: ",number d.sector,
 "\n- Polynomial Family: ",d.family,"\n- Matched Physical Relation: ",d.name,
 "\n- Calculated Ratio: ",FloatText.fixedScalar d.calculated 6,"\n- Measured Ratio: ",FloatText.fixedScalar d.measured 6,
 "\n- Deviation: ",FloatText.fixedScalar d.deviation 4,"%\n- Significance Score: ",FloatText.fixedScalar d.significance 2,"\n\n",
 "Please write a comprehensive, non-heuristic academic report segment. Structure your response with:\n",
 "1. **Algebraic Structure Analysis**: Explain how this specific polynomial family represents the topological balance points of the sector.\n",
 "2. **Physical Observable Alignment**: Explain the physical implication of the match (e.g. why this mass ratio emerges from the sector coordinates).\n",
 "Keep the tone strictly scientific, professional, and dense with physical insight."]
def reportSection (d : Datum) (analysis : String) : List String := [
 join ["## Discovery: Sector m = ",number d.sector," (",d.name,")"],"### Summary Stats",
 join ["- **Family**: `",d.family,"`"],
 join ["- **Calculated**: `",FloatText.fixedScalar d.calculated 6,"` | **Measured**: `",FloatText.fixedScalar d.measured 6,"`"],
 join ["- **Deviation**: `",FloatText.fixedScalar d.deviation 4,"%` | **Significance**: `",FloatText.fixedScalar d.significance 2,"`"],
 "","### LLM Analysis",analysis,"\n---\n"]
def nonempty (s : String) : Bool := !(chars s).isEmpty
def nonblank (s : String) : Bool := (chars s).any (fun c => !c.isWhitespace)
def lift {α : Type} (value : Except String α) : IO α :=
 match value with | .error e => throw (IO.userError e) | .ok value => pure value

-- The injected transport/clock permit native-only validation of network failure branches.
def generate (model outputPath masterText time : String) (alignments : List Json)
 (transport : Transport := request) : IO Nat := do
 let directory := reportDirectory outputPath
 IO.FS.createDirAll directory
 let cachePath := (SFT.Host.Utf8Read.pathJoin directory "usde_inference_sweep_cache.json")
 let mut cache ← readCache cachePath
 let targets := selectTargets alignments
 let mut lines := ["# Smithian Fold Theory — Generative Discovery Sweep Atlas",append "Generated at: " time,join ["Ollama Model: `",model,"`"],"","## Executive Summary","This document contains physical and mathematical explanations of generalized coordinate sector polynomial eigenvalues and physical ratio alignments.","","---",""]
 line (join ["Generating LLM reports for ",n targets.length," sweep discoveries using model '",model,"'..."])
 for row in targets do
  let d ← lift (datum row)
  let key := cacheKey d
  let mut analysis := ""
  match cache.getObjVal? key with
  | .ok value =>
   match value with
   | .null => pure ()
   | _ => analysis := (← lift value.getStr?)
  | .error _ =>
   try
    let response ← transport (payload model (prompt d) (systemPrompt masterText))
    if (response.getObjValD "done").isTrue then
     let value := response.getObjValD "response"
     match value with
     | .null => pure ()
     | _ => analysis := (← lift value.getStr?)
     if nonblank analysis then
      cache := (← lift (cacheSet cache key (.str analysis)))
      IO.FS.writeFile cachePath cache.pretty
   catch e => line (join ["  Failed to generate analysis for Sector m=",number d.sector," (",d.name,"): ",(CorpusRunner.ErrorText.render e)])
  if nonempty analysis then
   lines := lines++reportSection d analysis
   try IO.FS.writeFile outputPath (intercalate "\n" lines) catch _ => pure ()
 IO.FS.writeFile outputPath (intercalate "\n" lines)
 line (append "Sweep Inference Report saved to: " outputPath)
 return targets.length

def generateInferenceReportSweep (model outputPath : String) (alignments : List Json)
 (masterPath : System.FilePath) : IO Nat := do
 let master ← readMaster masterPath
 let time ← timestamp
 generate model outputPath master time alignments
end SFT.Applications.Discovery.InferenceSweep
