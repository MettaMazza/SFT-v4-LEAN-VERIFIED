import SFT.Host.ListIndex
import SFT.MathematicsTranslation.CodingFormsObservations
namespace SFT.MathematicsTranslation.CodingFormsReconstruction
open CodingForms
def flip (x : String) := if x=="L" then "R" else "L"
def edit (w : NoiseForms.Word) (p n : Nat) := w.zipIdx.map fun (x,i) => if p≤i && i<p+n then flip x else x
def closest (w : NoiseForms.Word) (r : Nat) := rep.filter fun s => countDiff s w ≤ r
def single (test : NoiseForms.Word → NoiseForms.Word → Bool) := rep.all fun s => (List.range 3).all fun p => test s (edit s p 1)
def componentAt : Nat → Bool
 | 1 => let rs := [("L",["L","L"]),("R",["R","R"])]
        (rs.map Prod.fst).eraseDups.length==(rs.map Prod.snd).eraseDups.length && (rs.map Prod.snd).eraseDups.length==2
 | 2 => countDiff (SFT.Host.ListIndex.get! rep 0) (SFT.Host.ListIndex.get! rep 1) == 3 && single (fun _ w => (closest w 1).length==1)
 | 3 => rep.length==2 && rep.map List.length==[3,3]
 | 4 => even.length==4 && even.all fun l => even.all fun r => even.contains ((l.zip r).map fun (a,b) => combine a b)
 | 5 => let w := ["R","L","L"]; ((List.range 2).map fun i => parity (SFT.Host.ListIndex.get! w i) (SFT.Host.ListIndex.get! w (i+1)))==["different","same"]
 | 6 => single fun s w => vote w == s.head!
 | 7 => rep.all fun s => (List.range 3).all fun p => ((s.zipIdx.filterMap fun (x,i) => if i != p then some x else none).eraseDups.length==1)
 | 8 => single fun s w => closest w 1==[s]
 | 9 => alphabet.all fun l => (List.range 4).all fun n => vote (edit (List.replicate 5 l) n 2)==l
 | 10 => let (_,rows) := ["L","R","R"].foldl (fun (s : String × List (String × String × String × String)) l => (l,s.2++[(l,s.1,l,combine l s.1)])) ("L",[])
         rows==convExpected
 | 11 => (words 2).length==4 && (words 2).filter (· == ["R","L"])==[["R","L"]]
 | 12 => alphabet.all fun l => (["first","second"].map fun _ => List.replicate 3 l)==[List.replicate 3 l,List.replicate 3 l]
 | 13 => widths==[2,2,2] && accepted==rep
 | 14 => (words 2).all fun w => ((SFT.Host.ListIndex.get! w 0),if parity (SFT.Host.ListIndex.get! w 0) (SFT.Host.ListIndex.get! w 1) == "same" then (SFT.Host.ListIndex.get! w 0) else flip (SFT.Host.ListIndex.get! w 0))==((SFT.Host.ListIndex.get! w 0),(SFT.Host.ListIndex.get! w 1))
 | 15 => closest ["L","L","R"] 1==[(SFT.Host.ListIndex.get! rep 0)] && closest ["L","L","R"] 2==rep
 | 16 => (List.range 3).all (fun p => vote (edit (SFT.Host.ListIndex.get! rep 0) p 1)=="L") && vote ["R","R","L"]=="R"
 | 17 => composeRate
 | _ => false
def component (i : Nat) := if i==18 then (List.range' 1 17).all componentAt else componentAt i
end SFT.MathematicsTranslation.CodingFormsReconstruction
