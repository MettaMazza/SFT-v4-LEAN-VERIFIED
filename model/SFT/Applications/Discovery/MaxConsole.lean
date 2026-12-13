import SFT.Host.ListIteration
import SFT.Host.Utf8Read
import SFT.Applications.Discovery.MaxDashboardConsole
import SFT.Applications.Discovery.MaxArtifacts
open SFT.Host.Binary64 (Scalar)
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.MaxConsole
open SFT.Applications.Discovery Reports Display MaxCore MaxCensus MaxArtifacts MaxDashboardConsole
open SFT.Host.Text

def header (text : String) : IO Unit := do
 let bar := String.ofList (List.replicate 80 '=')
 line (append "\n" bar)
 line (append "MODE: " text)
 line (append bar "\n")
def timeLine (start : Scalar) : IO Unit := do line (append "  Time: " (elapsed start (← timer)))
def deepAxis (limit : Int := 100) : IO Unit := do
 let start ← timer
 header (join ["DEEP AXIS 1 — orbit resolution sweep m=2..",number limit,", d=2..",number limit])
 let mut result : DeepResult := {}
 for mi in List.range (limit-1).toNat do
  let m := mi+2
  for di in List.range (limit-1).toNat do
   for j in List.range (di+1) do
    result := addTrace result (trace (fraction (Int.ofNat (j+1)) (Int.ofNat (di+2))) (Int.ofNat m))
  if m%10=0 then line (join ["  m=",padLeft 3 (n m),": ",n result.total," expressions checked so far (",elapsed start (← timer),")"])
 line (join ["\n  RESULTS (",n result.total," expressions, ",elapsed start (← timer),"):"])
 for (kind,count) in [("RETURNS_ONE",result.tally.returnsOne),("FIXED",result.tally.fixed),("CYCLE",result.tally.cycle),("UNRESOLVED",result.tally.unresolved)] do
  line (join ["    ",padRight 14 kind," ",padLeft 8 (n count)," of ",n result.total])
 line (append "    Longest cycle found: " (n result.longestCycle))
 if result.tally.unresolved=0 then line "\n  VERDICT: Every expression resolves. No runaway. The fold is total."
 else line (join ["\n  VERDICT: ",n result.tally.unresolved," UNRESOLVED — investigate further."])
def sectors (directory : System.FilePath) : IO Unit := do
 let start ← timer
 header (append "SECTOR SCAN — prime sectors " (integerList sectorPrimes))
 for row in sectorScan do
  line (join ["  p=",padLeft 2 (number row.prime),": ",padLeft 3 (n row.modes.length)," standing modes   coupling=",fractionText row.coupling,"  shortfall=1/",number row.prime,"  cumul=",fractionText row.cumulative,"  ",if row.inLadder then "✓ IN LADDER" else "beyond B-6N","  half-One shared: ",yesNo row.halfShared])
 line "\n  B-6N BOUND VERIFICATION:"
 line (append "    Ladder primes: " (integerList ladder))
 line (join ["    Total shortfall: ",fractionText ladderShortfall," = ",number ladderShortfall.numerator,"/",number ladderShortfall.denominator])
 line (append "    Ladder span: " (fractionText ladderSpan))
 line (append "    Shortfall is 247/210: " (yesNo (Discovery.equal ladderShortfall (fraction 247 210))))
 line (append "    Span is 210: " (yesNo (Discovery.equal ladderSpan (fraction 210 1))))
 line (append "    Time: " (elapsed start (← timer)))
 writeReport directory "sector_scan.md" sectorMarkdown
def identities (directory : System.FilePath) : IO Unit := do
 let start ← timer
 header (append "CROSS-SECTOR IDENTITY MINING — primes " (integerList identityPrimes))
 line "  SHARED STANDING MODES (cross-sector identities):\n"
 for row in crossIdentities do
  line (join ["    p=",number row.first," ∩ p=",number row.second,": ",n row.shared.length," shared modes: ",fractionList row.shared])
 if !universalModes.isEmpty then
  line (join ["\n    UNIVERSAL (shared by ALL odd primes ",integerList (identityPrimes.filter (fun p => decide (p>2))),"):"])
  for x in universalModes do line (join ["      ",fractionText x," (the half-One: ",yesNo (Discovery.equal x (fraction 1 2)),")"])
 line "\n  ORBIT-LENGTH COINCIDENCES (binary orbit of 1/p):\n"
 for (p,length) in sectorOrbitLengths do line (join ["    p=",padLeft 2 (number p),": orbit_len(1/",number p," under 2-fold) = ",n length])
 line (append "\n  Identities found: " (n crossIdentities.length))
 timeLine start
 writeReport directory "cross_identities.md" crossMarkdown
def census (limit : Int := 120) (directory : System.FilePath) : IO Unit := do
 let start ← timer
 header (append "ORBIT CENSUS — all rationals j/d with d ≤ " (number limit))
 let mut rows : List CensusRow := []
 let mut result : DeepResult := {}
 let mut maxPeriod := 0
 let mut maxTransient := 0
 for di in List.range (limit-1).toNat do
  let d := di+2
  for j in List.range (d-1) do
   let value := fraction (Int.ofNat (j+1)) (Int.ofNat d)
   let t := trace value 2
   rows := rows++[⟨value,d,t⟩]
   result := addTrace result t
   maxPeriod := max maxPeriod t.period
   maxTransient := max maxTransient t.transient
  if d%20=0 then line (join ["  d=",padLeft 4 (n d),": ",n result.total," rationals checked (",elapsed start (← timer),")"])
 line (join ["\n  RESULTS (",n result.total," rationals, denom ≤ ",number limit,", ",elapsed start (← timer),"):"])
 for (kind,count) in [("REACHES_ONE",result.tally.returnsOne),("FIXED_POINT",result.tally.fixed),("PERIODIC",result.tally.cycle),("UNRESOLVED",result.tally.unresolved)] do
  line (join ["    ",padRight 14 kind," ",padLeft 8 (n count)," of ",n result.total])
 line (append "    Max period: " (n maxPeriod))
 line (append "    Max transient: " (n maxTransient))
 if result.tally.unresolved=0 then line "\n  VERDICT: Every rational resolves under the binary fold. Complete."
 else line (join ["\n  WARNING: ",n result.tally.unresolved," unresolved orbits."])
 let body := rows.map fun row => intercalate "," [fractionText row.value,n row.denominator,censusKind row.result.kind,n row.result.period,n row.result.transient]
 IO.FS.writeFile ((SFT.Host.Utf8Read.pathJoin directory "orbit_census.csv")) (append (intercalate "\r\n" ("rational,denominator,classification,period,transient"::body)) "\r\n")
 line (join ["  -> written to reports/orbit_census.csv (",n rows.length," rows)"])
def autoExtend (root : String) (directory : System.FilePath) : IO Unit := do
 let start ← timer
 header "AUTO-EXTEND — T1-T12 proof system on unaccounted groups"
 let a := analyze (← Source.load root)
 line (append "  Closed set: " (n a.closed.length) |> fun s => append s " members")
 line (append "  Unclaimed: " (n a.unclaimed.length))
 line (join ["  Unanchored groups: ",n a.unanchored.length,"\n"])
 let artifact := extendedMarkdown a
 for l in (Source.lines artifact).drop 2 do
  (← IO.getStdout).putStr l
 line ""
 let proven := (a.unanchored.filter (fun g => (Extended.runExtendedProof g.members a.claimed).base.proves)).length
 line (join ["\n  Groups passing T1-T4 (prove as confining sector structures): ",n proven," of ",n a.unanchored.length])
 timeLine start
 writeReport directory "auto_extend_report.md" artifact
def floatFraction (x : Fraction) : Scalar := Scalar.ofInt x.numerator / Scalar.ofInt x.denominator
def running (limit : Int := 56) (directory : System.FilePath) : IO Unit := do
 let start ← timer
 header (join ["RUNNING CURVES — sectors ",integerList ladder,", depths 0..",number limit])
 line (join ["  ",padLeft 5 "depth"," ",padLeft 12 "tower"," ",join (ladder.map (fun m => append "  " (padLeft 12 (join ["c(m=",number m,")"])))),"  ",padLeft 12 "EM","  ",padLeft 14 "strong>weak>EM"])
 let rows := runningCurves limit
 for row in rows do
  if row.depth≤10 || row.depth%5=0 then
   line (join ["  ",padLeft 5 (n row.depth)," ",padLeft 12 (fractionText row.tower)," ",join (row.couplings.map (fun c => append "  " (padLeft 12 (FloatText.fixedScalar (floatFraction c) 8)))),"  ",padLeft 12 (FloatText.fixedScalar (floatFraction row.em) 8),"  ",padLeft 14 (if row.ordered then "✓" else "✗")])
 IO.FS.writeFile ((SFT.Host.Utf8Read.pathJoin directory "running_curves.csv")) (runningCSV limit)
 line (join ["\n  -> written to reports/running_curves.csv (",n rows.length," rows)"])
 line (join ["\n  B13 VERIFICATION: strong > weak > EM at every depth 0..",number limit,": ",if rows.all RunningRow.ordered then "CONFIRMED" else "BROKEN"])
 line "\n  B14 ON-SHELL TIE (sin²θ_W + M_W²/M_Z² = ONE at every depth):"
 for row in onShell.take 5 do
  line (join ["    d=",n row.depth,": sin²θ_W=",FloatText.fixedScalar (floatFraction row.sineSquared) 8,"  M_W²/M_Z²=",FloatText.fixedScalar (floatFraction row.massRatioSquared) 8,"  sum=",FloatText.fixedScalar (floatFraction row.sum) 8,"  = ONE: ",yesNo row.tied])
 line (append "    ... all depths 1..15: " (if onShell.all OnShellRow.tied then "CONFIRMED" else "BROKEN"))
 timeLine start
def unclaimed (root : String) (directory : System.FilePath) : IO Unit := do
 let start ← timer
 header "UNCLAIMED STRUCTURE CENSUS"
 let a := analyze (← Source.load root)
 line (append "  Closed set:  " (n a.closed.length))
 line (append "  Named:       " (n a.claimed.length))
 line (append "  Unclaimed:   " (n a.unclaimed.length))
 line ""
 line "  denom count   sector     orbit_type  sample"
 line "  ----- ----- -------- --------------  ------------------------------"
 let rows := censusRows a.unclaimed
 for row in rows do
  let secs := if row.sectors.isEmpty then "?" else intercalate "," (row.sectors.map number)
  let orbit := (row.orbitLength.map (fun k => join ["orbit(len=",n k,")"])).getD "standing"
  let sample := fractionList (row.members.take 6)
  let sample := if row.members.length>6 then join [sample," ... (+",n (row.members.length-6),")"] else sample
  line (join ["  ",padLeft 5 (number row.denominator)," ",padLeft 5 (n row.members.length)," ",padLeft 8 secs," ",padLeft 14 orbit,"  ",sample])
 line "\n  SECTOR DISTRIBUTION:"
 for (sector,count) in sectorSummary rows do
  let factors := sourceFactors sector
  let text := if factors.isEmpty then number sector else intercalate " x " (factors.map number)
  line (join ["    sector ",padLeft 3 (number sector)," (",padLeft 10 text,") = ",padRight 10 (if sectorIsPrime sector then "PRIME" else "composite")," ",padRight 10 (if sectorIsClaimed sector then "CLAIMED" else "unclaimed"),": ",n count," members"])
 line (append "\n  Time: " (elapsed start (← timer)))
 writeReport directory "unclaimed_census.md" (censusMarkdown a)
end SFT.Applications.Discovery.MaxConsole
