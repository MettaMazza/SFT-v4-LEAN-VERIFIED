import SFT.Historical.Generated
open HistoricalDerivation
def parseEvent (s : String) : Option Event :=
 match s.splitOn " " with
 | ["zero"] => some .zero
 | ["subtract"] => some .subtract
 | ["negate"] => some .negate
 | ["call",n] => some (.call n)
 | ["module",n] => some (.moduleName n)
 | ["attribute",n] => some (.attribute n)
 | ["assign",n] => some (.assign n)
 | _ => none

def main (args : List String) : IO Unit := do
 let [path,basename,want] := args | throw (IO.userError "expected events file, basename and expected decision")
 let lines ← IO.FS.lines path
 let some events := lines.toList.mapM parseEvent | throw (IO.userError "unknown event")
 let ok := gate basename events
 unless toString ok == want do throw (IO.userError "unexpected gate result")
 IO.println s!"{events.length} events, accepted={ok}"
