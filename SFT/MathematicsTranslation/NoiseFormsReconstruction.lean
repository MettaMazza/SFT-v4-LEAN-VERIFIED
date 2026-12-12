import SFT.MathematicsTranslation.NoiseFormsObservations
namespace SFT.MathematicsTranslation.NoiseFormsReconstruction
open NoiseForms
def m := maskRows 3 1
def componentAt : Nat → Bool
 | 1 => predClass code [[1],[2,3]] rll == code
 | 2 => changed a rll == [(1,"L","R")] && changed a a == []
 | 3 => m==[[1],[2],[3]] && (m.map (applyMask a)).eraseDups.length==3
 | 4 => applyMask (applyMask a [1]) [3]==rlr && changed a rlr == [(1,"L","R"),(3,"L","R")]
 | 5 => code.all fun s => m.all fun x => !code.contains (applyMask s x)
 | 6 => (m.map fun x => (changed a (applyMask a x)).head!.1)==[1,2,3]
 | 7 => code.all fun s => m.all fun x => (predClass code m (applyMask s x)).length==1
 | 8 => actionE != actionS
 | 9 => ((combinations [1,2,3] 2).filter fun x => x==List.range' x.head! x.length)==[[1,2],[2,3]]
 | 10 => Representation.sameSet (maskRows 4 1) [[1],[2],[3],[4]]
 | 11 => (maskRows 4 1).all (fun x => (changed four (applyMask four x)).length ≤ 1) && (changed four (applyMask four [1,3])).length>1
 | _ => false
def component (i : Nat) := if i==12 then (List.range' 1 11).all componentAt else componentAt i
end SFT.MathematicsTranslation.NoiseFormsReconstruction
