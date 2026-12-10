import SFT.Historical.GateTables
open HistoricalGates
def main : IO Unit := do
 let rows := candidates.map table
 unless rows.length == 22 && rows.all (fun r => r.length == 4 && !r.contains '?') do
   throw (IO.userError "unexpected candidate or output")
 IO.println "FF FT TF TT. 1 means ONE. A dash means undefined."
 for (name,target,indices) in tests do
   for i in indices do
     let some row := rows[i]? | throw (IO.userError "missing candidate")
     let n := score target row
     unless n < 4 do throw (IO.userError "unexpected gate")
     IO.println s!"{name} {i+1} {row} {n}/4"
 IO.println s!"Distinct total tables including supplied constants: {totals}"
 let bits := totals.filter (fun t => !t.contains '1')
 unless bits.length == 6 && ["FFFF","TTTT","FFTT","FTFT","TTFF","TFTF"].all bits.contains do
   throw (IO.userError "Boolean census changed")
 IO.println "TTFF is NOT x. TTTF is NAND."
