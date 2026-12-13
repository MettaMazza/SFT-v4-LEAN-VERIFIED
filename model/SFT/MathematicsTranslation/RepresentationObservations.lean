import SFT.Host.CollectionOperations
import SFT.MathematicsTranslation.GeneratedLaw

namespace SFT.MathematicsTranslation.Representation
abbrev Word := List String
abbrev Book := List (String × Word)
def alphabet := ["a","b","c"]
def fine := [("a","A"),("b","B"),("c","C")]
def coarse := [("a","L"),("b","L"),("c","R")]
def code : Book := [("a",["L","L"]),("b",["L","R"]),("c",["R"])]
def prefixBook : Book := [("a",["L"]),("b",["R","L"]),("c",["R","R"])]
def ambiguous : Book := [("a",["L"]),("b",["L","L"])]
def fibre : Book := [("shape",["circle","square"]),("colour",["red","blue"])]
def canonical (xs : Word) := !xs.isEmpty && xs.length == xs.eraseDups.length && xs.all (!·.isEmpty)
def sameSet {α} [BEq α] (a b : List α) := a.all b.contains && b.all a.contains
def classes (xs : Word) (m : List (String × String)) : Except String (List (String × Word)) := do
 unless sameSet (m.map Prod.fst) xs do throw "observation must cover the complete alphabet"
 let label := fun x => (m.lookup x).get!
 return ((xs.map label).eraseDups.map fun l => (l,xs.filter fun x => label x == l))
def encode (w : Word) (book : Book) : Except String Word := do
 unless w.all (fun s => (book.lookup s).isSome) do throw "word contains an unregistered symbol"
 return w.flatMap fun s => (book.lookup s).get!
def parsesAt (stream : Word) (book : Book) : Nat → Nat → Word → List Word
 | 0,pos,w => if pos == stream.length then [w] else []
 | n+1,pos,w =>
   if pos == stream.length then [w] else
   book.flatMap fun (s,c) => if (stream.drop pos).take c.length == c then
     parsesAt stream book n (pos+c.length) (w++[s]) else []
def parses (s : Word) (book : Book) := parsesAt s book s.length 0 []
def prefixFree (book : Book) :=
 let words := book.map Prod.snd
 words.all fun l => words.all fun r => l==r || !(l.length ≤ r.length && r.take l.length == l)
def words {α} (xs : List α) : Nat → List (List α)
 | 0 => [[]]
 | n+1 => xs.flatMap fun x => (words xs n).map (x::·)
def insertWord (w : Word) : List Word → List Word
 | [] => [w]
 | h::t => if SFT.Host.CollectionOperations.labelsLE w h then w::h::t else h::insertWord w t
def sortWords (xs : List Word) := xs.foldr insertWord []
def grammar (start : Word) (rules : Book) (depth : Nat) :=
 let expand := fun (form : Word) => rules.flatMap fun (s,t) =>
   form.zipIdx.filterMap fun (v,i) => if v==s then some (form.take i ++ t ++ form.drop (i+1)) else none
 let (_,seen) := (List.range depth).foldl (fun (state : List Word × List Word) _ =>
   let next := (state.1.flatMap expand).eraseDups
   (next,(state.2++next).eraseDups)) ([start],[start])
 sortWords seen
def renameMap := [("a","x"),("b","y"),("c","z")]
def edges := [("a","b"),("b","c")]
def imageEdges (m es : List (String × String)) := es.map fun (a,b) => ((m.lookup a).get!,(m.lookup b).get!)
def bijection (src dst : Word) (m fromEdges toEdges : List (String × String)) :=
 let images := m.map Prod.snd
 sameSet (m.map Prod.fst) src && sameSet images dst && images.eraseDups.length == dst.length &&
 sameSet (imageEdges m fromEdges) toEdges
def normalize (s : String) (aliases : List (String × String)) : Except String String :=
 let rec visit : Nat → String → Word → Except String String
  | 0,_,_ => .error "normalization cycle"
  | n+1,x,seen => match aliases.lookup x with
    | none => .ok x
    | some z => if seen.contains x then .error "normalization cycle" else visit n z (seen++[x])
 visit (aliases.length+2) s []
def typed (tag value : String) (fibres : Book) := ((fibres.lookup tag).getD []).contains value
def transduce (w : Word) (m : Book) : Except String Word := do
 unless w.all (fun s => ((m.lookup s).getD []).length == 1) do throw "transduction must be total and single-valued"
 return w.map fun s => ((m.lookup s).get!).head!
def relation1 : Book := [("a",["x"]),("b",["y"])]
def relation2 : Book := [("x",["L"]),("y",["R"])]
def combined : Book := [("a",["L"]),("b",["R"])]
def aliases := [("A1","A"),("A","a")]
def productRows := ["a","b"].flatMap fun a => ["x","y","z"].map fun b => (a,b)
def allParses := [["a","a"],["b"]]
def language := [["S"],["a","S"],["a","a","S"],["a","a","a","S"],["a","a","b"],["a","b"],["b"]]
def rules : Book := [("S",["a","S"]),("S",["b"])]
def freshPairs := alphabet.map fun s => (s,"d")
def observation : Nat → Bool
 | 1 => canonical alphabet
 | 2 => ((classes alphabet fine).toOption.map List.length) == some 3 &&
   (classes alphabet coarse).toOption == some [("L",["a","b"]),("R",["c"])]
 | 3 =>
   let stream := (encode alphabet prefixBook).toOption
   stream == some ["L","R","L","R","R"] && (stream.map fun s => parses s prefixBook) == some [alphabet]
 | 4 => prefixFree prefixBook && [1,2,3].all fun n => (words alphabet n).all fun w =>
   ((encode w prefixBook).toOption.map fun s => parses s prefixBook) == some [w]
 | 5 => grammar ["S"] rules 3 == language
 | 6 => bijection alphabet ["x","y","z"] renameMap edges [("x","y"),("y","z")]
 | 7 => (normalize "A1" aliases).toOption == some "a" &&
   ((normalize "A1" aliases) >>= (normalize · aliases)).toOption == some "a"
 | 8 => prefixFree prefixBook && (parses ["L","L"] ambiguous).length == 2
 | 9 => productRows == [("a","x"),("a","y"),("a","z"),("b","x"),("b","y"),("b","z")]
 | 10 => typed "shape" "square" fibre && !typed "shape" "red" fibre
 | 11 => ((transduce ["a","b","a"] relation1) >>= (transduce · relation2)).toOption ==
   (transduce ["a","b","a"] combined).toOption
 | 12 => parses ["L","L"] ambiguous == allParses
 | 13 => canonical (alphabet++["d"]) && freshPairs == [("a","d"),("b","d"),("c","d")]
 | 14 => (List.range' 1 14).length == 14 && canonical alphabet && prefixFree prefixBook &&
   (parses ["L","L"] ambiguous).length == 2
 | _ => false
end SFT.MathematicsTranslation.Representation
