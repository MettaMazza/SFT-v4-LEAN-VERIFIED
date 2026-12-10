import SFT.Applications.Discovery.MaxArtifacts
import SFT.Historical.Bidirectional
open HistoricalSearch HistoricalDerivation SFT.Applications.Discovery
def main (args : List String) : IO Unit := do
 let [root] := args | throw (IO.userError "expected V2 root")
 let corpus ← Source.load root
 let a := Reports.analyze corpus
 let original ← IO.FS.readFile (root ++ "/pure/reports/unclaimed_census.md")
 unless (MaxArtifacts.censusMarkdown a).trimAscii == original.trimAscii do
   throw (IO.userError "archived report differs")
 unless (a.closed.length,a.claimed.length,a.unclaimed.length)==(270,23,247) do
   throw (IO.userError "inventory differs")
 let mut cycles : List (Nat × Nat) := []
 let mut transient := 0
 IO.println "numerator,denominator,transient,period,cycle_min_numerator,cycle_denominator"
 for x in a.unclaimed do
   let some y := part? x.numerator.toNat x.denominator.toNat | throw (IO.userError "bad inventory value")
   let some o := orbit y 4000 | throw (IO.userError "no repeat")
   let tail := o.states.drop o.start
   let some first := tail.head? | throw (IO.userError "empty cycle")
   unless tail.length == o.period && tail.all (fun t => t.denominator == first.denominator) do
     throw (IO.userError "invalid cycle")
   let key := (tail.foldl (fun m t => min m t.numerator) first.numerator,first.denominator)
   if !cycles.contains key then cycles := key::cycles
   if o.start>0 then transient := transient+1
   IO.println s!"{y.numerator},{y.denominator},{o.start},{o.period},{key.1},{key.2}"
 (← IO.getStderr).putStrLn s!"247 unclaimed states, {transient} transient starts, {cycles.length} distinct eventual cycles"
