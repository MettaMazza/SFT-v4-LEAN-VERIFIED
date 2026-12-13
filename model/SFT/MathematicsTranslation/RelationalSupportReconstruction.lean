import SFT.Host.ListIndex
import SFT.MathematicsTranslation.RelationalSupportObservations
namespace SFT.MathematicsTranslation.RelationalSupportReconstruction
open RelationalSupport
def support (rs : List Representation.Word) (i : Nat) := (rs.map fun w => (SFT.Host.ListIndex.get! w i)).eraseDups
def conditional (rs : List Representation.Word) (a : String) := support (rs.filter fun w => (SFT.Host.ListIndex.get! w 0) == a) 1
def componentAt : Nat → Bool
 | 1 => joint.length==4 && Representation.sameSet (support joint 0) (support joint 1) && Representation.sameSet (support joint 1) labels
 | 2 => joint.filter (fun w => (SFT.Host.ListIndex.get! w 1) == "L")==[["L","L"],["R","L"]]
 | 3 => labels.all (fun a => (conditional perfect a).length==1) && labels.all (fun a => (conditional joint a).length==2)
 | 4 => (support joint 0).length==2 && labels.map (fun a => (conditional joint a).length)==[2,2] && joint.length==4
 | 5 => ((["a","b","c"].map fun x => (m1.lookup x).get!).eraseDups.length==3) && ((["x","y","z"].map fun x => (m2.lookup x).get!).eraseDups.length==2)
 | 6 => labels.all fun z => Representation.sameSet ((tri.filter fun w => (SFT.Host.ListIndex.get! w 2) == z).map (List.take 2)) joint
 | 7 => perfect.all fun w => (SFT.Host.ListIndex.get! w 0) == (SFT.Host.ListIndex.get! w 1)
 | 8 => history.length==4
 | 9 => [["L","L","L"],["R","R","R"]].length==2 && tri.length==8
 | 10 => tri.length==8 && (List.range 3).map (fun i => (support tri i).length)==[2,2,2]
 | 11 => four.length==4
 | 12 => routeCheck
 | 13 => reconstruct
 | _ => false
def component (i : Nat) := if i==14 then (List.range' 1 13).all componentAt else componentAt i
end SFT.MathematicsTranslation.RelationalSupportReconstruction
