import SFT.Historical.Draws
open HistoricalDraws HistoricalMarket

def analyse (label : String) (xs : List Draw) : IO Unit := do
 let m := matrix xs
 unless m.toList.sum == 36*(xs.length-1) do throw (IO.userError "pair count mismatch")
 let ds := denominators m
 let scores := sweep m 59 200 id false
 let top := scores.mergeSort (fun a b => a.2 ≥ b.2)
 for (d,n) in scores do
   unless unordered xs d == n do throw (IO.userError "matrix disagrees with individual draws")
 unless ds.length == 442 do throw (IO.userError "incomplete denominator sweep")
 IO.println s!"{label} transitions={xs.length-1} top denominators={ds.take 20}"
 IO.println s!"top depths={top.take 15}"
 IO.println s!"encodings={encodings.map fun (q,f) => (q,best (sweep m q 200 f false))}"
 IO.println s!"position and set={([1,5,9,15,20,39,50] : List Nat).map fun d => (d,positional xs d,unordered xs d)}"
 IO.println s!"sum={((depths 50).map fun d => (d,sums xs d)).filter fun t => t.2>0}"
 let some cs := (depths 50).mapM (composite xs) | throw (IO.userError "composite rank failed")
 IO.println s!"composite={cs}"

def main : IO Unit := do
 let draws := archived.map fun t => t.2.1
 unless draws.length == 72 && draws.take 2 == [actual,prior] && archived.head!.2.2 == 50 do
   throw (IO.userError "source order changed")
 for (date,xs,bonus) in archived do
   unless xs.length == 6 && unrank (rank xs) == some xs && !xs.contains bonus && 1≤bonus && bonus≤59 do
     throw (IO.userError s!"invalid draw {date}")
 unless unrank 0 == some [1,2,3,4,5,6] && unrank (space-1) == some [54,55,56,57,58,59] &&
        (unrank space).isNone do throw (IO.userError "rank boundary failed")
 IO.println s!"draws={draws.length} combinations={space} counts={(List.range 7).map ways}"
 for (xs,b) in tickets do
   IO.println s!"hits={hits xs actual} bonus={b==50} cross={actual.contains b || xs.contains 50} near={near xs actual} bonus distance={dist b 50}"
 IO.println s!"retrospective depth and hits={reverseBalls} mapped={prior.map (advance 59 reverseBalls.1)}"
 IO.println s!"closest rank depth and distance={reverseRank}"
 unless reverseBalls == (39,3) && reverseRank == (58,71289) do throw (IO.userError "post-draw comparison failed")
 analyse "archived newest first" draws
 analyse "chronological control" draws.reverse
 let qs := (positive mock 1000).map Prod.fst
 let (q,d,n) := channelBest mock qs
 IO.println s!"mock positives={qs} intersections={prior.map (intersect qs)}"
 IO.println s!"channel q={q} depth={d} hits={n} balls={(prior.map (channel q d)).mergeSort} bonus={channel q d 44}"
 IO.println s!"prior rank={rank prior} orbit={firstRepeat space (rank prior+1) 1500000}"
 for xs in [mock,draws.tail] do
   let some (depth,score,balls,bonus) := predict xs 44 | throw (IO.userError "rank prediction failed")
   IO.println s!"held out June 6, training draws={xs.length} depth={depth} score={score} balls={balls} bonus={bonus} hits={hits balls actual}"
 let some x := HistoricalSearch.part? (rank prior+1) space | throw (IO.userError "rank outside domain")
 let periodCheck := indexedOrbit x 1500000
 unless periodCheck == some (0,36540) && periodCheck == firstRepeat space (rank prior+1) 1500000 &&
        firstRepeat space (rank prior+1) 36539 == none do throw (IO.userError "composite orbit mismatch")
 unless predict mock 44 == some (9,5,[1,10,21,28,29,48],49) &&
        predict draws.tail 44 == some (85,62,[15,21,22,35,46,56],48) &&
        (q,d,n)==(7,2,6) && (prior.map (channel q d)).mergeSort == [3,3,4,5,5,7] do
   throw (IO.userError "held-out comparison failed")
