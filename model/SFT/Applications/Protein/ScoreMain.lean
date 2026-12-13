import SFT.Host.Utf8Read
import SFT.Applications.Protein.Score
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open SFT.Applications.Protein
def main (args : List String) : IO UInt32 := do
 if args.length < 2 then throw (IO.userError "list index out of range")
 let p ← IO.ofExcept (parseCA (← SFT.Host.Utf8Read.readFile ((args.drop 0).headD "")))
 let q ← IO.ofExcept (parseCA (← SFT.Host.Utf8Read.readFile ((args.drop 1).headD "")))
 let n := min p.size q.size
 -- calculate_tm.py has no zero-length early return; its empty average yields NaN.
 let tm := if n == 0 then 0x7ff8000000000000 else (computeTM (p.extract 0 n) (q.extract 0 n)).bits
 SFT.Applications.Discovery.Display.line ("TM-score: "++SFT.Applications.Discovery.FloatText.fixedBits tm 4)
 return 0
