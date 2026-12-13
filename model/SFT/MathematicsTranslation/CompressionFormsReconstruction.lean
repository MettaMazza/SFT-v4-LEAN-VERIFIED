import SFT.Host.NatFraction
import SFT.MathematicsTranslation.CompressionFormsObservations
namespace SFT.MathematicsTranslation.CompressionFormsReconstruction
open CompressionForms
def decode (s : Representation.Word) (b : Representation.Book) := Representation.sortWords (Representation.parses s b.reverse)
def componentAt : Nat → Bool
 | 1 => Representation.prefixFree book && decode (encode word book) book == [word]
 | 2 => Representation.prefixFree book && Representation.sameSet (book.map Prod.snd) [["L"],["R","L"],["R","R"]]
 | 3 => encode ["X","X","Y"] dictionary == expanded
 | 4 => runDecode [("a",3),("b",2),("a",1)] == source && inverse (transform binary) == binary
 | 5 => inverse (transform same) == same
 | 6 => lengths == [("fixed",8),("prefix",6)]
 | 7 => ("held-excess",excess) == ("held-excess",2)
 | 8 => least == ["prefix"]
 | 9 => (forms.map fun x => (mapping.lookup x).get!) == coarse
 | 10 => (SFT.Host.NatFraction.ratio (((forms.zip imageWord).filter fun (a,b) => a != b).length) forms.length == (SFT.Host.NatFraction.ratio 1 4)) && (word.zip word).all (fun (a,b) => a==b)
 | 11 => (frontier.map fun (r,d) => (r,d)) == [(4,(SFT.Host.NatFraction.ratio 1 4)),(3,(SFT.Host.NatFraction.ratio 1 2)),(2,(SFT.Host.NatFraction.ratio 3 4))]
 | 12 => coarse.zip detail == layered
 | 13 => withSide detail ["same","change","change","same"] == ["L","L","R","R"]
 | _ => false
def component (i : Nat) := if i==14 then (List.range' 1 13).all componentAt else componentAt i
end SFT.MathematicsTranslation.CompressionFormsReconstruction
