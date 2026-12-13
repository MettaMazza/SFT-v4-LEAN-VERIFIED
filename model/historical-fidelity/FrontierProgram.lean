import SFT.Historical.Frontier
open HistoricalFrontier
-- Synthetic boundary controls only. No observational result is asserted.
def main : IO Unit := do
 let a : Bin := ⟨3,2,1⟩
 let b : Bin := ⟨1,2,1⟩
 let low := (b,b)
 let tie := (b,a)
 let higher := (a,a)
 let invalid : Bin := ⟨1,0,1⟩
 let forced := (a,b)
 let sample := Array.replicate 99 tie ++ Array.replicate 9901 low
 unless test forced sample == some (99,true) &&
        test forced (sample.set! 99 higher) == some (100,false) &&
        (test forced sample.pop).isNone &&
        (test forced (sample.push low)).isNone &&
        (test forced (sample.set! 99 (invalid,a))).isNone &&
        (test (invalid,a) sample).isNone do throw (IO.userError "joint test controls failed")
 IO.println "Synthetic controls passed. No observational catalogue was evaluated."
