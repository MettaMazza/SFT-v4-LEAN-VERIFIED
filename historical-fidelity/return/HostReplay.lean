import SFT.Consciousness.CrossHostReturn
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

-- Injective on the census. The denominator is in 1..100.
def code (x : Part) : Nat := 101*x.numerator+x.denominator
def key (xs : List Nat) : List Nat := (xs.eraseDups).mergeSort
def showList (xs : List Nat) := String.intercalate "," (xs.map toString)

def emit (x : Part) : IO Unit := do
 let mut t := x
 let mut sample : List Nat := []
 for _ in [:10] do
  sample := sample ++ [code t]
  t := foldPart t
 let mut seen : List Nat := []
 t := x
 for _ in [:201] do
  unless t.denominator ≤ 100 do throw (IO.userError "encoding bound")
  let z := code t
  if seen.contains z then
   let cycle := seen.dropWhile (fun n => n != z)
   IO.println (String.intercalate " " [showList sample,showList (key (sample.drop 6)),showList (key cycle)])
   return
  seen := seen ++ [z]
  t := foldPart t
 throw (IO.userError "no repeat")

open SFT.Consciousness.CrossHostReturn
def main : IO Unit := do
 for n in [1:16] do
  if h : 0<n then
   if b : n≤15 then
    let y := foldPart (normalizePart n 15 h b)
    IO.println s!"grid {n} {originalRank y} {gridRank y}"
 for q in [1:101] do
  for p in [1:q+1] do
   if hp : 0<p then
    if hq : p≤q then
     emit (normalizePart p q hp hq)
