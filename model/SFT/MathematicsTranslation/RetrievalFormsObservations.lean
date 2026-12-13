import SFT.Host.CollectionOperations
import SFT.Host.ListIndex
import SFT.MathematicsTranslation.FiniteSourcesReconstruction
namespace SFT.MathematicsTranslation.RetrievalForms
open Representation (Word Book)
def forward : Book := [("d1",["alpha","beta"]),("d2",["beta","gamma"]),("d3",["alpha"])]
def sorted (xs : Word) := (Representation.sortWords (xs.map ([·]))).map List.head!
def invert (rs : Book) : Book := (sorted (rs.flatMap Prod.snd).eraseDups).map fun t => (t,rs.filterMap fun (d,ts) => if ts.contains t then some d else none)
def indexRows := invert forward
def lookup (rs : Book) (term : String) := ((rs.filterMap fun (t,ds) => if t==term then some ds else none).head?).getD ["empty-One"]
def conjunction (rs : Book) (ts : Word) := match ts.map (lookup rs) with
 | [] => ["empty-One"]
 | a::bs => sorted (a.eraseDups.filter fun x => bs.all (fun b => b.contains x))
def exactParts (found relevant : Word) := let c := (found.filter relevant.contains).length
 ((c,found.length),(c,relevant.length))
def routes := FiniteSourcesReconstruction.routeCensus
def expected : Book := [("alpha",["d1","d3"]),("beta",["d1","d2"]),("gamma",["d2"])]
def rebuilt : Book := forward.map fun (row : String × Word) => (row.1,indexRows.filterMap fun (entry : String × Word) => if entry.2.contains row.1 then some entry.1 else none)
def insertRank (x : Nat × String) : List (Nat × String) → List (Nat × String)
 | [] => [x]
 | h::t => if x.1>h.1 || (x.1==h.1 && SFT.Host.CollectionOperations.textLE h.2 x.2) then x::h::t else h::insertRank x t
def ranked := ([(3,"d1"),(2,"d2"),(1,"d3")].foldr insertRank []).map Prod.snd
def tied := sorted (([(2,"d1"),(2,"d2"),(1,"d3")] : List (Nat × String)).filterMap fun (s,d) => if s==2 then some d else none)
def q := [("q",["d1","d3"])]
def tax := [("root","science"),("root","arts"),("science","information"),("science","physics")]
def net := [("a","b"),("a","c"),("b","d"),("c","d")]
def updated := invert [(SFT.Host.ListIndex.get! forward 0),("d2",["alpha","beta","gamma"]),(SFT.Host.ListIndex.get! forward 2)]
def observation : Nat → Bool
 | 1 => indexRows==expected
 | 2 => lookup indexRows "beta"==["d1","d2"] && lookup indexRows "delta"==["empty-One"]
 | 3 => rebuilt==forward
 | 4 => conjunction indexRows ["alpha","beta"]==["d1"]
 | 5 => ranked==["d1","d2","d3"]
 | 6 => tied==["d1","d2"] && ![("d1","d2")].contains ("d1","d3")
 | 7 => q==[("q",["d1","d3"])]
 | 8 => exactParts ["d1","d2"] ["d1","d3"]==((1,2),(1,2))
 | 9 => tax.length==4 && Representation.sameSet (tax.map Prod.snd) ["science","arts","information","physics"] &&
   routes tax "root" "information"==[["root","science","information"]]
 | 10 => routes net "a" "d"==[["a","b","d"],["a","c","d"]] && routes [("x","y"),("y","x")] "x" "y"==[["x","y"]]
 | 11 => lookup indexRows "alpha"==["d1","d3"] && lookup updated "alpha"==["d1","d2","d3"]
 | 12 => (List.range' 1 12).length==12 && indexRows.length==3 && exactParts ["d1","d2"] ["d1","d3"]==((1,2),(1,2))
 | _ => false
end SFT.MathematicsTranslation.RetrievalForms
