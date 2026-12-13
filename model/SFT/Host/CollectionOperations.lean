import SFT.Host.Text
namespace SFT.Host.CollectionOperations

def lookup {α : Type u} : List α → Nat → Option α
 | [], _ => none
 | x :: _, 0 => some x
 | _ :: xs, i+1 => lookup xs i

def startsWith (s needle : String) : Bool :=
 (Text.chars needle).isPrefixOf (Text.chars s)

def textLE (a b : String) := decide (¬Text.chars b < Text.chars a)

def compareText (a b : String) : Ordering :=
 if Text.chars a < Text.chars b then .lt else if a = b then .eq else .gt

def labelsLE : List String → List String → Bool
 | [], _ => true
 | _ :: _, [] => false
 | a :: as, b :: bs => if a == b then labelsLE as bs else textLE a b

end SFT.Host.CollectionOperations
