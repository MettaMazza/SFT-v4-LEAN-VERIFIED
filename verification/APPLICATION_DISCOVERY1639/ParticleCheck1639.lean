import SFT.Applications.Discovery.ParticleData
import SFT.Applications.Discovery.FloatText
open SFT.Applications.Discovery ParticleData Reports Display
open SFT.Host.Text

def require (s : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " s) else throw (IO.userError (append "FAIL " s))
def optionText : Option Float → String
 | none => "None"
 | some x => FloatText.repr x
def main : IO Unit := do
 require "csv quoted comma and escaped quote" (csvRow "a,\"b,c\",\"d\"\"e\"\r\n" == ["a","b,c","d\"e"])
 require "negative mass is absent" (match massValue "-1" with | .ok none => true | _ => false)
 require "zero mass retained" (match massValue "0" with | .ok (some x) => x==0.0 | _ => false)
 require "quark and nucleus predicates" (diquark 2101 && baryon 3122 && nucleus 1000010020 && hasQuark 3122 3 && !hasQuark 443 3 && hasQuark 443 4)
 let fixture : Row := ⟨3122,some 1,none,none,"0",1,0,"Lambda"⟩
 require "lambda neutral suffix suppressed" (SFT.Host.Text.equal (name fixture) "Lambda")
 require "antiparticle tilde" (SFT.Host.Text.equal (name {fixture with id := -3122}) "Lambda~")
 require "charged suffix" (SFT.Host.Text.equal (name {fixture with id:=211,anti:=2,charge:=3,pdgName:="pi"}) "pi+")
 require "neutral boson suffix" (SFT.Host.Text.equal (name {fixture with id:=23,anti:=0,pdgName:="Z"}) "Z0")
 require "missing EvtGen error" (match fromEvtgen [] [] "missing" with | .error e => SFT.Host.Text.equal e "Matching PDGID-str for input missing not found !" | _ => false)
 require "missing mapped PDG error" (match fromEvtgen [] [("missing",11)] "missing" with | .error e => SFT.Host.Text.equal e "Could not find PDGID 11" | _ => false)
 let dataPath := (← IO.getEnv "SFT_PARTICLE_DATA").getD "reference/applications/particle-v0.26.2/src/particle/data"
 let loaded ← load dataPath
 let masses := USDEMatching.harvestMasses (loaded.rows.map particle)
 require "all requested mass names present" (decide (masses.length=USDEMatching.targetNames.length))
 require "eleven original named queries present" (loaded.queries.values.all (fun (_,v) => match v with | .ok (some _) => true | _ => false))
 let table := loaded.rows.map (fun r => intercalate "\t" [number r.id,name r,optionText r.mass,optionText r.upper,optionText r.lower])
 IO.FS.writeFile "work/particle_rows1639.tsv" (append (intercalate "\n" table) "\n")
 IO.FS.writeFile "work/particle_masses1639.tsv" (append (intercalate "\n" (masses.map (fun r => intercalate "\t" [r.name,FloatText.repr r.value,optionText r.error]))) "\n")
 IO.FS.writeFile "work/particle_queries1639.tsv" (append (intercalate "\n" (loaded.queries.values.map (fun (n,v) => intercalate "\t" [n,match v with | .ok m => optionText m | .error e => e]))) "\n")
 let values ← match USDEEigenvalues.solveEigenvalues 3 with | .ok v => pure v | .error e => throw (IO.userError e)
 let physical := USDEPhysics.crossReferencePhysics loaded.queries 3 values
 require "real table query comparison succeeds" physical.warning.isNone
 let matched ← match USDEMatching.crossReferenceOpenEnded loaded.database 5.0 3 values "source adapter check" with | .ok v => pure v | .error e => throw (IO.userError e)
 require "all568 targets compared for three ratios" (decide (matched.comparisons=1704))
 line (join ["ROWS ",n loaded.rows.length," MASSES ",n masses.length," TARGETS ",n loaded.database.targets.length])
