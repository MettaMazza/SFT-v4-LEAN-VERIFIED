import SFT.MathematicsTranslation.DataRecordsReconstruction
namespace SFT.MathematicsTranslation.DataRecordsRoundTrip
open SFT.Host.Canonical
-- The validator's fixed package contains arrays, ASCII label strings, decimal
-- naturals and null. Whitespace is retained by dumps and skipped by loads.
mutual
 def dumps : Value → String
  | .array xs => "[" ++ String.intercalate ", " (dumpList xs) ++ "]"
  | v => render v
 def dumpList : List Value → List String
  | [] => []
  | x::xs => dumps x :: dumpList xs
end
abbrev Input := List Char
def ws (cs : Input) := cs.dropWhile Char.isWhitespace
def atom (cs : Input) : Option (Value × Input) := do
 match cs with
 | '"'::rest =>
   let body := rest.takeWhile (· != '"')
   let '"'::tail := rest.drop body.length | none
   return (.text (String.ofList body),tail)
 | 'n'::'u'::'l'::'l'::rest => return (.null,rest)
 | _ =>
   let digits := cs.takeWhile Char.isDigit
   let n ← (String.ofList digits).toNat?
   return (.integer (.ofNat n),cs.drop digits.length)
mutual
 def loadValue : Nat → Input → Option (Value × Input)
  | 0,_ => none
  | fuel+1,cs => match ws cs with
    | '['::rest => do
      if (ws rest).head? == some ']' then return (.array [],(ws rest).tail)
      let (xs,tail) ← loadArray fuel rest
      return (.array xs,tail)
    | rest => atom rest
 def loadArray : Nat → Input → Option (List Value × Input)
  | 0,_ => none
  | fuel+1,cs => do
    let (v,rest) ← loadValue fuel cs
    match ws rest with
    | ']'::tail => return ([v],tail)
    | ','::tail =>
      let (xs,last) ← loadArray fuel tail
      return (v::xs,last)
    | _ => none
end
def loads (s : String) : Option Value := do
 let cs := s.toList
 let (x,tail) ← loadValue (2*cs.length+1) cs
 if (ws tail).isEmpty then return x else none
def package := DataRecordsReconstruction.simplePackage
def witness := (loads (dumps package)).any fun parsed =>
 DataRecordsReconstruction.digest package == DataRecordsReconstruction.digest parsed
end SFT.MathematicsTranslation.DataRecordsRoundTrip
