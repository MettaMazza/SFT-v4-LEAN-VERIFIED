import SFT.Host.ListIndex
import SFT.MathematicsTranslation.ChannelFormsObservations
namespace SFT.MathematicsTranslation.ChannelFormsReconstruction
open ChannelForms
def lookup (m : List (String × String)) (x : String) := (m.lookup x).get!
def image := lookup identityRows
def bw := lookup (lr.zip lr)
def ws := Representation.words lr 2
def ys := ws.map (List.map bw)
def componentAt : Nat → Bool
 | 1 => Representation.sameSet (mixed.map Prod.fst) abc && mixed.length==4
 | 2 => abc.map image == xyz
 | 3 => (abc.map (fun x => lookup obs (image x))).eraseDups.length==2 && (identityRows.map Prod.snd).eraseDups.length==3
 | 4 => (identityRows.map Prod.snd).eraseDups.length==3 && ["x","y"].eraseDups.length==2
 | 5 => (["a","c"].map image).eraseDups.length==2
 | 6 => abc.map (fun x => lookup [("x","v"),("y","w"),("z","u")] (image x)) == ["v","w","u"]
 | 7 => (abc.map fun x => lookup [("x","p"),("y","p"),("z","q")] (image x)).eraseDups.length==2
 | 8 => ((cross lr abc).map fun (a,b) => (bw a,image b)).eraseDups.length==6
 | 9 => ws.length==ys.eraseDups.length && ys.eraseDups.length==4
 | 10 => multiple.length==4 && (multiple.map Prod.fst).eraseDups.length==4 && (multiple.map Prod.snd).eraseDups.length==2
 | 11 => broadcast == [("L",("L","L")),("R",("R","R"))]
 | 12 => paths relay "s" "t" == [["s","r1","t"],["s","r2","t"]]
 | 13 => interference.length==4 && (SFT.Host.ListIndex.get! interference 1).2==("R","R") && (SFT.Host.ListIndex.get! interference 2).2==("R","L")
 | 14 => exchange.length==4
 | 15 => (paths net "s" "t").length==2 && paths [("a","t"),("b","t")] "s" "t" == []
 | 16 => ys.eraseDups.length==4
 | 17 => (["a","b"].map fun x => lookup [("L","R"),("R","L")] (bw (lookup [("a","L"),("b","R")] x))) == ["R","L"]
 | _ => false
def component (i : Nat) := if i==18 then (List.range' 1 17).all componentAt else componentAt i
end SFT.MathematicsTranslation.ChannelFormsReconstruction
