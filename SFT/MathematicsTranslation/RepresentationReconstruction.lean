import SFT.MathematicsTranslation.RepresentationObservations
namespace SFT.MathematicsTranslation.RepresentationReconstruction
open Representation
def advance (stream : Word) (book : Book) (pos : Nat) (w : Word) :=
 book.reverse.foldl (fun pending (s,c) =>
   if (stream.drop pos).take c.length == c then (pos+c.length,w++[s])::pending else pending)
 ([] : List (Nat × Word))
def decodeLoop (stream : Word) (book : Book) : Nat → List (Nat × Word) → List Word → List Word
 | 0,_,out => sortWords out
 | _+1,[],out => sortWords out
 | n+1,(pos,w)::rest,out =>
   if pos==stream.length then decodeLoop stream book n rest (w::out)
   else decodeLoop stream book n (advance stream book pos w ++ rest) out
def decodeAll (stream : Word) (book : Book) :=
 -- Every registered code unit has positive width. The free word tree bounds all stack pops.
 decodeLoop stream book ((book.length+1)^(stream.length+1)) [(0,[])] []
def encodeAll (w : Word) (book : Book) := w.foldl (fun out s => out ++ (book.lookup s).get!) []
def noOverlap (book : Book) := (book.map Prod.snd).all fun a => (book.map Prod.snd).all fun b =>
 !(a != b && a.length ≤ b.length && b.take a.length == a)
def grammarClosure (n : Nat) :=
 let expand := fun (w : Word) => w.zipIdx.flatMap fun (s,i) =>
   if s=="S" then [["a","S"],["b"]].map (fun r => w.take i ++ r ++ w.drop (i+1)) else []
 let (_,seen) := (List.range n).foldl (fun (p : List Word × List Word) _ =>
   let next := (p.1.flatMap expand).eraseDups
   (next,(p.2++next).eraseDups)) ([["S"]],[["S"]])
 sortWords seen
def resolve (x : String) := (normalize x aliases).toOption
def component : Nat → Bool
 | 1 => alphabet.length == alphabet.eraseDups.length && alphabet.eraseDups.length == 3 && alphabet.all (!·.isEmpty)
 | 2 => (fine.map Prod.snd).eraseDups.length == 3 &&
   (["L","R"].map fun l => (l,alphabet.filter fun s => coarse.lookup s == some l)) == [("L",["a","b"]),("R",["c"])]
 | 3 =>
   let s := encodeAll alphabet prefixBook
   s == ["L","R","L","R","R"] && decodeAll s prefixBook == [alphabet]
 | 4 => noOverlap prefixBook && [1,2,3].all fun n => (words alphabet n).all fun w =>
   decodeAll (encodeAll w prefixBook) prefixBook == [w]
 | 5 => grammarClosure 3 == language
 | 6 => (renameMap.map Prod.snd).eraseDups.length == 3 && imageEdges renameMap edges == [("x","y"),("y","z")] &&
   sameSet (renameMap.map Prod.swap) [("x","a"),("y","b"),("z","c")]
 | 7 => resolve "A1" == some "a" && (resolve "A1" >>= resolve) == some "a"
 | 8 => noOverlap prefixBook && decodeAll ["L","L"] ambiguous == allParses
 | 9 => productRows.length == productRows.eraseDups.length && productRows.eraseDups.length == 6 &&
   productRows.head! == ("a","x") && productRows.getLast! == ("b","z")
 | 10 => (fibre.lookup "shape").get!.contains "square" && !(fibre.lookup "shape").get!.contains "red"
 | 11 =>
   let first := [("a","x"),("b","y")]
   let second := [("x","L"),("y","R")]
   let direct := [("a","L"),("b","R")]
   let w := ["a","b","a"]
   (w.map fun s => (second.lookup (first.lookup s).get!).get!) == (w.map fun s => (direct.lookup s).get!)
 | 12 => decodeAll ["L","L"] ambiguous == allParses
 | 13 =>
   let enlarged := alphabet++["d"]
   enlarged.length == enlarged.eraseDups.length && enlarged.eraseDups.length == 4 &&
     freshPairs == [("a","d"),("b","d"),("c","d")]
 | _ => false
end SFT.MathematicsTranslation.RepresentationReconstruction
