import SFT.Applications.Protein.Score
open SFT.Applications.Protein
def main (args : List String) : IO UInt32 := do
 if args.length < 2 then throw (IO.userError "list index out of range")
 let p ← IO.ofExcept (parseCA (← IO.FS.readFile args[0]!))
 let q ← IO.ofExcept (parseCA (← IO.FS.readFile args[1]!))
 let n := min p.size q.size
 -- calculate_tm.py has no zero-length early return; its empty average yields NaN.
 let tm := if n==0 then (0.0/0.0 : Float) else computeTM (p.extract 0 n) (q.extract 0 n)
 IO.println ("TM-score: "++SFT.Applications.Discovery.FloatText.fixed tm 4)
 return 0
