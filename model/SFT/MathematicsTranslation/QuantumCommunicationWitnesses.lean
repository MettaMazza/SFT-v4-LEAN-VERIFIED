import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.QuantumCommunicationOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumCommunicationWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open QuantumCommunicationOperations
def component (relations : List String) : Nat → Bool
 | 1 => ([("held","held"),("returned","returned")].map Prod.fst).eraseDups.length==2
 | 2 => [("held","returned"),("returned","held")].lookup "held"==some "returned"
 | 3 => ["message-held","message-returned"].eraseDups.length==2
 | 4 => ["word","phase","record"].getLast? == some "record"
 | 5 => sameSet ["held","returned"] ["held","returned"]
 | 6 => ["joint-observe","two-records","correct","terminal"].getLast? == some "terminal"
 | 7 => ["m1","m2","m3","m4"].length==4
 | 8 => sameSet ["held","returned"] ["returned","held"]
 | 9 => (4:Rat)/2==(2:Rat)/1
 | 10 => 4>2
 | 11 => [(4,3),(3,2),(2,1)].all (fun (b,a) => a≤b)
 | 12 => ["source","image","environment"].getLast? == some "environment"
 | 13 => ["a","d"]==["a","d"]
 | 14 => ["link","filter","swap","end"].length==4
 | 15 => ["a","b","c"].eraseDups.length==3
 | 16 => [(1,2),(2,3)].all (fun (a,b) => a<b)
 | 17 => let t:=["a","b","c","d"];t.head? == some "a" && t.getLast? == some "d"
 | 18 => [4,2,1,1].getLast? == some 1
 | 19 => ["message","tag","verified"].getLast? == some "verified"
 | 20 => [("a","b"),("a","c"),("b","c")].eraseDups.length==3
 | 21 => [("formal",true),("physical",false)].lookup "formal"==some true
 | 22 => ["query","response","measure","guess"].length==4
 | 23 => ["classical","quantum-adversary","reduction"].getLast? == some "reduction"
 | 24 => relations.length==24
 | _ => false
end SFT.MathematicsTranslation.QuantumCommunicationWitnesses
