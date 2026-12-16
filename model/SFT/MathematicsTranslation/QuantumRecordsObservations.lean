import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.InformationKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumRecords
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
abbrev Word := String × String
def fibre := ["L","R"]
def cart (a b : List String) := a.flatMap fun x => b.map (x,·)
def joint := cart fibre fibre
def full : List Word := [("L","L"),("L","R"),("R","L"),("R","R")]
def paired : List Word := [("L","L"),("R","R")]
def marginals (r : List Word) := ((FiniteSort.sort (r.map Prod.fst).eraseDups SFT.Host.Text.le),(FiniteSort.sort (r.map Prod.snd).eraseDups SFT.Host.Text.le))
def factorable (r : List Word) := let (a,b) := marginals r; r==cart a b
def label (w : Word) := if w.1==w.2 then "same" else "different"
def classes := joint.map fun w => (w,label w)
def channel : List Word := [("L","L"),("L","R"),("R","R")]
def image (r : List Word) (s : String) := (r.filter (fun w => w.1==s)).map Prod.snd
def copied := fibre.map fun x => (x,x,x)
def copyExpected := [("L","L","L"),("R","R","R")]
def disjoint (a b : List String) := a.all fun x => !b.contains x
def observation : Nat → Bool
 | 1 => fibre.map (fun x => [("L","symbol-left"),("R","symbol-right")].lookup x) == [some "symbol-left",some "symbol-right"]
 | 2 => (1,1)==(["L"].length,["L"].length)
 | 3 => fibre.map (·,"public") == [("L","public"),("R","public")]
 | 4 => joint==full
 | 5 => fibre.length==2 && fibre==["L","R"]
 | 6 => cart fibre fibre==joint && joint.length==4
 | 7 => paired.length==2 && (cart (marginals paired).1 (marginals paired).2).length==4 && !factorable paired
 | 8 => fibre.map (fun x => (x,if x=="L" then "phase-even" else "phase-odd")) == [("L","phase-even"),("R","phase-odd")]
 | 9 => joint.map (fun w => (w,classes.lookup w)) == full.zip [some "same",some "different",some "different",some "same"]
 | 10 => fibre.map (fun x => (x,[("L",("basis","L")),("R",("basis","R"))].lookup x)) == [("L",some ("basis","L")),("R",some ("basis","R"))]
 | 11 => joint.filter (fun w => classes.lookup w==some "different") == [("L","R"),("R","L")]
 | 12 => copied==copyExpected
 | 13 => channel.length==3 && image channel "L"==["L","R"] && image channel "R"==["R"]
 | 14 => ["basis-support","joint-support","observation-classes","error-support","quantum-coding-handoff"].length==5
 | 15 => disjoint ["support","partition","record"] ["gate","amplitude","phase-composition","measurement-dynamics"]
 | 16 => (List.range' 1 16).length==16 && joint.length==4 && !factorable paired
 | _ => false
end SFT.MathematicsTranslation.QuantumRecords
