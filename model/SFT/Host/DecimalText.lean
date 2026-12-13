import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration

set_option backward.match.sparseCases false
namespace SFT.Host.DecimalText

/-- Lean decimal syntax permits one underscore between consecutive digits. -/
def isNat (xs : List Char) : Bool := Id.run do
  let mut lastWasDigit := false
  for c in xs do
    if c = '_' then
      if !lastWasDigit then return false
      lastWasDigit := false
    else if c.isDigit then
      lastWasDigit := true
    else return false
  return lastWasDigit

def parse (xs : List Char) : Option Nat :=
  if isNat xs then some (xs.foldl (fun n c => if c = '_' then n else n*10+(c.toNat-'0'.toNat)) 0)
  else none

end SFT.Host.DecimalText
