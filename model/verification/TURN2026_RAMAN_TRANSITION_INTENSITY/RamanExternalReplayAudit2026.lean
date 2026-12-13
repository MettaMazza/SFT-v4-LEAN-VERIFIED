import Lean
import SFT.Applications.Discovery.FloatText
-- Direct translation of V3's downstream external workbook formula replay.
-- Float operations retain their library axiom dependencies; this executable is
-- not exported as a zero-axiom scientific derivation.
def replay (height width rho location slope intercept shift : Float) : Float :=
 height * Float.exp (((-(Float.log 2)) / Float.pow (Float.log rho) 2) *
  Float.pow (Float.log (((shift-location)*(Float.pow rho 2-1)/(width*rho))+1)) 2) + slope*shift+intercept

def fromBits (j : Lean.Json) : Except String Float := do
 pure (Float.ofBits (UInt64.ofNat (← j.getNat?)))
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/raman2026_replay_inputs.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let coeffs ← IO.ofExcept (input.getObjVal? "coefficients" >>= Lean.Json.getArr? >>= fun xs=>xs.mapM fun row=>row.getArr? >>= fun ys=>ys.mapM fromBits)
 let rows ← IO.ofExcept (input.getObjVal? "rows" >>= Lean.Json.getArr?)
 let mut maximum : Float := 0
 for row in rows do
  let shift ← IO.ofExcept (row.getObjVal? "shift" >>= fromBits)
  let observed ← IO.ofExcept (row.getObjVal? "observed" >>= Lean.Json.getArr? >>= fun xs=>xs.mapM fromBits)
  for index in [:5] do
   let cs := coeffs[index]!
   let value := replay cs[0]! cs[1]! cs[2]! cs[3]! cs[4]! cs[5]! shift
   let err := Float.abs (value-observed[index]!)
   if Float.lt maximum err then maximum := err
   IO.println (toString value.toBits.toNat ++ "," ++ toString err.toBits.toNat)
 IO.println ("MAX,"++toString maximum.toBits.toNat++","++SFT.Applications.Discovery.FloatText.repr maximum)

#print axioms replay
#print axioms fromBits
#print axioms SFT.Applications.Discovery.FloatText.repr
