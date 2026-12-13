import SFT.Historical.Bidirectional
import SFT.Historical.Generated
open HistoricalSearch HistoricalDerivation SFT.Foundation.ExactOperations
def main (args : List String) : IO Unit := do
 let mut sources := #[]
 let targets : List (Nat × Nat) :=
   [(1,1),(1,2),(1,3),(2,3),(1,4),(3,10),(13,80),(355,452),(11,14),
    (7,9),(18,23),(15,19),(1,20),(1,48),(10,11),(59,128),(17,30)]
 for (p,q) in targets do
   if hp : 0 < p then
     if hq : p ≤ q then
       let x := normalizePart p q hp hq
       let some selected := findDerivation x | throw (IO.userError "bidirectional search failed")
       let results := firstRound 1500000 x
       unless (results.map describe).contains (describe selected) && !results.isEmpty && results.all (matchesTarget 1500000 x) do
         throw (IO.userError "missing or incorrect proof")
       for proof in results do
         let ops := HistoricalGenerated.emit proof #[]
         let some y := HistoricalGenerated.run 1500000 ops | throw (IO.userError "generated instructions rejected")
         unless unison x y do throw (IO.userError "generated value mismatch")
         sources := sources.push (HistoricalGenerated.render ops)
       IO.println s!"{p}/{q} {results.map describe}"
     else throw (IO.userError "upper bound")
   else throw (IO.userError "lower bound")
 let x := normalizePart 355 452 (by decide) (by decide)
 unless (firstRound 29 x).isEmpty && paths 30 x == ["hypothesis(355/452)"] do
   throw (IO.userError "orbit budget control failed")
 for (q,depth,ds,fuel) in [(12,2,[2,3],3),(42,4,[2,3],3),(28,4,[2,5],4)] do
   let some target := part? 1 q | throw (IO.userError "invalid target")
   unless (findDerivation target (depth-1) ds fuel).isNone do
     throw (IO.userError "shallower search unexpectedly succeeded")
   let some proof := findDerivation target depth ds fuel | throw (IO.userError "later round failed")
   let ops := HistoricalGenerated.emit proof #[]
   let some y := HistoricalGenerated.run fuel ops | throw (IO.userError "later witness rejected")
   unless unison target y do throw (IO.userError "later witness differs")
   sources := sources.push (HistoricalGenerated.render ops)
   IO.println s!"1/{q} depth={depth} divisors={ds} fuel={fuel} {describe proof}"
 -- Additional archived targets, including the original and corrected tape values.
 let extra : List (Nat × Nat) := [(1, 32), (1, 21), (1, 15), (3, 8), (1, 6), (3, 20), (5, 7), (1, 5), (2, 5), (4, 5), (1, 7), (3, 7), (1, 11), (1, 13), (3, 5), (1, 35), (63, 64), (94, 327), (31, 32), (55, 64), (111, 128), (11887779363, 281474976710656)]
 for (p,q) in extra do
   let some target := part? p q | throw (IO.userError "invalid additional target")
   let some proof := findDerivation target | throw (IO.userError "additional search failed")
   let ops := HistoricalGenerated.emit proof #[]
   let some y := HistoricalGenerated.run 1500000 ops | throw (IO.userError "additional witness rejected")
   unless unison target y do throw (IO.userError "additional target mismatch")
   sources := sources.push (HistoricalGenerated.render ops)
   IO.println s!"{p}/{q} {describe proof}"
 unless (findDerivation x 4 [] 30).isNone && (findDerivation x 0 [7] 30).isSome &&
        (findDerivation one 0 [] 0).isSome && (checked 30 x (some .unit)).isNone do
   throw (IO.userError "search boundary controls failed")
 if let file::_ := args then IO.FS.writeFile file (String.intercalate "\n\n" sources.toList)
