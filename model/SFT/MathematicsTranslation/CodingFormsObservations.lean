import SFT.Host.ListIndex
import SFT.MathematicsTranslation.NoiseFormsObservations
namespace SFT.MathematicsTranslation.CodingForms
open NoiseForms (Word)
def alphabet := ["L","R"]
def opposite (x : String) : Except String String :=
 if !alphabet.contains x then .error "a code label must be one of the two forced fibre labels" else .ok (if x=="L" then "R" else "L")
def countDiff (l r : Word) := ((l.zip r).filter (fun (a,b) => a != b)).length
def distance (l r : Word) : Except String Nat :=
 if l.length != r.length || l.isEmpty then .error "distance requires positive common codeword width" else .ok (countDiff l r)
def injective (rows : List (String × Word)) :=
 let ss := rows.map Prod.fst
 let ws := rows.map Prod.snd
 ss.length==ss.eraseDups.length && ws.length==ws.eraseDups.length
def nearest (cs : List Word) (w : Word) (radius : Nat) : Except String (List Word) := do
 if radius<1 then throw "the registered correction radius is positive"
 cs.filterM fun c => do return (← distance c w) ≤ radius
def vote (w : Word) := if w.count "L" > w.count "R" then "L" else "R"
def majority (w : Word) : Except String String :=
 if w.isEmpty || w.length%2 != 1 then .error "majority requires positive odd width" else .ok (vote w)
def parity (a b : String) := if a==b then "same" else "different"
def combine (a b : String) := if a==b then "L" else "R"
def convolution (w : Word) := (w.zip ("L"::w)).map fun (l,p) => (l,p,l,combine l p)
def rep := NoiseForms.code
def even := [["L","L","L"],["L","R","R"],["R","L","R"],["R","R","L"]]
def words := Representation.words alphabet
def flipAt (w : Word) (p width : Nat) := w.zipIdx.mapM fun (x,i) => if p≤i && i<p+width then opposite x else .ok x
def everyOne (test : Word → Word → Bool) := rep.all fun s => (List.range 3).all fun p => (flipAt s p 1).toOption.any (test s)
def burst (f : Word → Option String) := alphabet.all fun l => (List.range 4).all fun p =>
 (flipAt (List.replicate 5 l) p 2).toOption.any fun w => f w == some l
def convExpected := [("L","L","L","L"),("R","L","R","R"),("R","R","R","L")]
def checks : List (Nat × Nat) := [(0,1),(1,2),(0,2)]
def accepted := (words 3).filter fun w => checks.all fun (a,b) => (SFT.Host.ListIndex.get! w a) == (SFT.Host.ListIndex.get! w b)
def widths := checks.map fun (a,b) => [a,b].length
def composeRate := (1,3)==(1,(SFT.Host.ListIndex.get! rep 0).length) && (1,6)==(1,(SFT.Host.ListIndex.get! rep 0).length*2)
def observation : Nat → Bool
 | 1 => injective [("L",["L","L"]),("R",["R","R"])]
 | 2 => (distance (SFT.Host.ListIndex.get! rep 0) (SFT.Host.ListIndex.get! rep 1)).toOption==some 3 && everyOne (fun _ w => ((nearest rep w 1).toOption.map List.length)==some 1)
 | 3 => rep.length==2 && Representation.sameSet (rep.map List.length) [3]
 | 4 => even.length==4 && even.all fun l => even.all fun r => even.contains ((l.zip r).map fun (a,b) => combine a b)
 | 5 => ((["R","L","L"].zip ["L","L"]).map fun (a,b) => parity a b)==["different","same"]
 | 6 => everyOne fun s w => (majority w).toOption==s.head?
 | 7 => rep.all fun s => (List.range 3).all fun p => ((s.zipIdx.filterMap fun (x,i) => if i != p then some x else none).eraseDups.length==1)
 | 8 => everyOne fun s w => (nearest rep w 1).toOption==some [s]
 | 9 => burst (fun w => (majority w).toOption)
 | 10 => convolution ["L","R","R"]==convExpected
 | 11 => words 2 == [["L","L"],["L","R"],["R","L"],["R","R"]] && (words 2).filter (· == ["R","L"])==[["R","L"]]
 | 12 => alphabet.all fun l => ((List.range 2).map fun _ => List.replicate 3 l)==[List.replicate 3 l,List.replicate 3 l]
 | 13 => widths.all (· == 2) && accepted==rep
 | 14 => (words 2).all fun w => ((SFT.Host.ListIndex.get! w 0),if parity (SFT.Host.ListIndex.get! w 0) (SFT.Host.ListIndex.get! w 1) == "same" then (SFT.Host.ListIndex.get! w 0) else ((opposite (SFT.Host.ListIndex.get! w 0)).toOption.get!)) == ((SFT.Host.ListIndex.get! w 0),(SFT.Host.ListIndex.get! w 1))
 | 15 => (nearest rep ["L","L","R"] 1).toOption==some [(SFT.Host.ListIndex.get! rep 0)] && (nearest rep ["L","L","R"] 2).toOption==some rep
 | 16 => (List.range 3).all (fun p => ((flipAt (SFT.Host.ListIndex.get! rep 0) p 1).bind majority).toOption==some "L") && (majority ["R","R","L"]).toOption==some "R"
 | 17 => rep.length==2 && composeRate
 | 18 => (List.range' 1 18).length==18 && injective [("L",(SFT.Host.ListIndex.get! rep 0)),("R",(SFT.Host.ListIndex.get! rep 1))] && (distance (SFT.Host.ListIndex.get! rep 0) (SFT.Host.ListIndex.get! rep 1)).toOption==some 3
 | _ => false
end SFT.MathematicsTranslation.CodingForms
