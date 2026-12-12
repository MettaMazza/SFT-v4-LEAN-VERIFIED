import SFT.MathematicsTranslation.RetrievalFormsObservations
namespace SFT.MathematicsTranslation.RetrievalFormsReconstruction
open RetrievalForms
def componentAt : Nat → Bool
 | 1 => indexRows==expected
 | 2 => lookup indexRows "beta"==["d1","d2"] && lookup indexRows "delta"==["empty-One"]
 | 3 => rebuilt==forward
 | 4 => sorted ((lookup indexRows "alpha").eraseDups.filter (lookup indexRows "beta").contains)==["d1"]
 | 5 => ranked==["d1","d2","d3"]
 | 6 => tied==["d1","d2"]
 | 7 => q==[("q",["d1","d3"])]
 | 8 => ((["d1","d2"].eraseDups.filter ["d1","d3"].contains).length,2)==(1,2)
 | 9 => routes tax "root" "information"==[["root","science","information"]]
 | 10 => routes net "a" "d"==[["a","b","d"],["a","c","d"]]
 | 11 => lookup indexRows "alpha"==["d1","d3"] && updated.lookup "alpha"==some ["d1","d2","d3"]
 | _ => false
def component (i : Nat) := if i==12 then (List.range' 1 11).all componentAt else componentAt i
end SFT.MathematicsTranslation.RetrievalFormsReconstruction
