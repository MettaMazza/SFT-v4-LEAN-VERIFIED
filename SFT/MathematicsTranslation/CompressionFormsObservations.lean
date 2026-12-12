import SFT.MathematicsTranslation.RepresentationObservations
namespace SFT.MathematicsTranslation.CompressionForms
open Representation (Word Book)
def book : Book := [("a",["L"]),("b",["R","L"]),("c",["R","R"])]
def word := ["a","b","a","c"]
def encode (w : Word) (b : Book) := w.flatMap fun k => (b.lookup k).get!
def dictionary : Book := [("X",["a","b","a"]),("Y",["c","c","c"])]
def expanded := ["a","b","a","a","b","a","c","c","c"]
def runEncode : Word → List (String × Nat)
 | [] => []
 | s::rest => (rest.foldl (fun acc x => match acc with
    | (v,n)::xs => if x == v then (v,n+1)::xs else (x,1)::acc
    | [] => [(x,1)]) [(s,1)]).reverse
def runDecode (rows : List (String × Nat)) := rows.flatMap fun (s,n) => List.replicate n s
def transform : Word → Word
 | [] => []
 | h::xs => h::(((h::xs).zip xs).map fun (l,r) => if l==r then "same" else "change")
def opposite (x : String) := if x=="L" then "R" else "L"
def inverse : Word → Word
 | [] => []
 | h::xs => (xs.foldl (fun acc step => (if step=="same" then acc.head! else opposite acc.head!)::acc) [h]).reverse
inductive Distortion where | absence (display : String) | exactPart (value : Rat) deriving BEq
def distortion (s w : Word) : Except String Distortion :=
 if s.length != w.length then .error "distortion requires common positions" else
 let mismatches := ((s.zip w).filter fun (a,b) => a != b).length
 if mismatches==0 then .ok (.absence "0") else .ok (.exactPart ((mismatches : Rat)/s.length))
def withSide (s relations : Word) := s.zipIdx.map fun (v,i) => if relations[i]! == "same" then v else opposite v
def source := ["a","a","a","b","b","a"]
def binary := ["L","L","R","R","L"]
def same := ["L","L","L","L"]
def fixedBook : Book := [("a",["L","L"]),("b",["L","R"]),("c",["R","L"])]
def lengths := ([("fixed",fixedBook),("prefix",book)] : List (String × Book)).map fun (name,b) => (name,(encode word b).length)
def excess := let ls := [fixedBook,book].map fun b => (encode word b).length; ls.max?.get! - ls.min?.get!
def descriptions := [("literal",9,word),("prefix",6,word),("wrong",3,["a","a","a","a"])]
def least :=
 let costs := (descriptions.filter fun p => p.2.2==word).map (fun p => p.2.1)
 (descriptions.filter fun p => p.2.2==word && p.2.1==costs.min?.get!).map Prod.fst
def mapping := [("a","left"),("b","left"),("c","right"),("d","right")]
def forms := ["a","b","c","d"]
def imageWord := ["a","b","c","c"]
def coarse := ["left","left","right","right"]
def detail := ["L","R","L","R"]
def frontier : List (Nat × Rat) := [(4,1/4),(3,1/2),(2,3/4)]
def layered := [("left","L"),("left","R"),("right","L"),("right","R")]
def observation : Nat → Bool
 | 1 => Representation.prefixFree book && Representation.parses (encode word book) book == [word]
 | 2 => Representation.prefixFree book && Representation.sameSet (book.map Prod.snd) [["L"],["R","L"],["R","R"]]
 | 3 => encode ["X","X","Y"] dictionary == expanded
 | 4 => runDecode (runEncode source) == source && inverse (transform binary) == binary
 | 5 => (transform same).length == 4 && inverse (transform same) == same
 | 6 => lengths == [("fixed",8),("prefix",6)]
 | 7 => ("held-excess",excess) == ("held-excess",2)
 | 8 => least == ["prefix"]
 | 9 => (forms.map fun x => (mapping.lookup x).get!) == coarse && (mapping.map Prod.snd).eraseDups.length == 2
 | 10 => (distortion forms imageWord).toOption == some (.exactPart (1/4)) && (distortion word word).toOption == some (.absence "0")
 | 11 => (frontier.map fun (r,d) => (r,d)) == [(4,1/4),(3,1/2),(2,3/4)]
 | 12 => coarse.zip detail == layered
 | 13 => withSide detail ["same","change","change","same"] == ["L","L","R","R"]
 | 14 => (List.range' 1 14).length == 14 && Representation.parses (encode word book) book == [word] && (distortion word word).toOption == some (.absence "0")
 | _ => false
end SFT.MathematicsTranslation.CompressionForms
