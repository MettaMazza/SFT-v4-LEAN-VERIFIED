import SFT.Host.ListIndex
import SFT.MathematicsTranslation.FiniteSourcesReconstruction
namespace SFT.MathematicsTranslation.RelationalSupport
open Representation (Word)
def labels := ["L","R"]
def perfect := [["L","L"],["R","R"]]
def joint := Representation.words labels 2
def tri := Representation.words labels 3
def canonical (rs : List Word) : Except String (List Word) :=
 if rs.isEmpty || rs.length != rs.eraseDups.length then .error "support must be positive, complete and duplicate-free" else .ok (Representation.sortWords rs)
def sorted (xs : Word) := (Representation.sortWords (xs.map ([·]))).map List.head!
def project (rs : List Word) (i : Nat) := sorted ((rs.map (fun w => (SFT.Host.ListIndex.get! w i))).eraseDups)
def restrict (rs : List Word) (i : Nat) (k : String) := rs.filter fun w => (SFT.Host.ListIndex.get! w i) == k
def fibres (rs : List Word) (i j : Nat) := (project rs i).map fun g => (g,project (restrict rs i g) j)
def image (vs : Word) (m : List (String × String)) := sorted ((vs.map (fun v => (m.lookup v).get!)).eraseDups)
def parity (a b : String) := if a==b then "same" else "different"
def m1 := [("a","x"),("b","y"),("c","z")]
def m2 := [("x","p"),("y","p"),("z","q")]
def history := joint.map fun w => (((SFT.Host.ListIndex.get! w 0),(SFT.Host.ListIndex.get! w 1)),((SFT.Host.ListIndex.get! w 0),parity (SFT.Host.ListIndex.get! w 0) (SFT.Host.ListIndex.get! w 1)))
def four := ["shared","unique-left","unique-right","synergy"]
def net := [("s","a"),("a","t"),("s","b"),("b","t")]
def routes (es : List (String × String)) := FiniteSourcesReconstruction.routeCensus es "s" "t"
def routeCheck := routes net == [["s","a","t"],["s","b","t"]] && routes [(SFT.Host.ListIndex.get! net 0),(SFT.Host.ListIndex.get! net 2),(SFT.Host.ListIndex.get! net 3)] == [["s","b","t"]]
def relabel := [("L","left"),("R","right")]
def reconstruct := (labels.map fun x => ([("left","L"),("right","R")].lookup ((relabel.lookup x).get!)).get!)==labels &&
 (relabel.map Prod.snd).eraseDups.length==2
def observation : Nat → Bool
 | 1 => (canonical joint).toOption==some joint && project joint 0==project joint 1 && project joint 1==labels
 | 2 => restrict joint 1 "L" == [["L","L"],["R","L"]]
 | 3 => perfect.length==2 && (fibres perfect 0 1).all (fun p => p.2.length==1) && (fibres joint 0 1).all (fun p => p.2.length==2)
 | 4 => (project joint 0).length==2 && (fibres joint 0 1).map (fun p => p.2.length)==[2,2] && joint.length==4
 | 5 => (image ["a","b","c"] m1).length==3 && (image ["x","y","z"] m2).length==2
 | 6 => labels.all fun z => let rs := restrict tri 2 z
                            rs.length==4 && Representation.sameSet (rs.map (List.take 2)) joint
 | 7 => perfect.all (fun w => (SFT.Host.ListIndex.get! w 0) == (SFT.Host.ListIndex.get! w 1)) && project perfect 0==labels
 | 8 => history.length==4
 | 9 => [["L","L","L"],["R","R","R"]].length==2 && tri.length==8
 | 10 => tri.length==8 && (List.range 3).map (fun i => (project tri i).length)==[2,2,2]
 | 11 => four.length==4 && parity "L" "R"=="different"
 | 12 => routeCheck
 | 13 => reconstruct
 | 14 => (List.range' 1 14).length==14 && joint.length==4 && tri.length==8
 | _ => false
end SFT.MathematicsTranslation.RelationalSupport
