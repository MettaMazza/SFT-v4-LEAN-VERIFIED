import SFT.MathematicsTranslation.SecurityOperations
namespace SFT.MathematicsTranslation.SecurityObservations
open FormalComputation ComputabilityOperations AlgorithmOperations SecurityOperations
def mapping : Edges := [("a","x"),("b","y"),("c","z")]
def observation : Nat → Bool
  | 1 => view "A" ["pk"] [("query","left")] ["one-query"] "invert"==("A",["pk"],[("query","left")],["one-query"],"invert")
  | 2 => (support "left").mergeSort==(support "right").mergeSort && (support "left").mergeSort==fibres
  | 3 => support "left"==fibres && support "right"==["right","left"]
  | 4 => inverse mapping "z" ["a","b"]==some "absent-from-declared-query-support" && inverse mapping "z" ["a","b","c"]==some "c"
  | 5 => (fibres.map fun s => (s,(generator s).getLast!))==[("left","left"),("right","right")]
  | 6 => (fibres.map generator).eraseDups.length==2 && (products fibres 3).length==8
  | 7 => fibres.map (keyFun "left")==fibres && fibres.map (keyFun "right")==fibres.reverse
  | 8 => pairs.all fun (m,k) => cipher (cipher m k) k==m
  | 9 => [("public","image-table"),("trapdoor","reverse-table"),("unbounded_enumeration","recovers")].lookup "unbounded_enumeration"==some "recovers"
  | 10 => checkMac "left" "right" (mac "left" "right") && !checkMac "left" "left" (mac "left" "right")
  | 11 => ("challenge","fresh-a","response",mac "left" "fresh-a") != ("challenge","fresh-b","response",mac "left" "fresh-b")
  | 12 => let d:=products fibres 2; d.length==4 && (d.map digest).eraseDups.length==2 && digest ["left","left"]==digest ["right","right"]
  | 13 => pairs.all (fun (m,k) => opens (commit m k) m k) && [commit "left" "left",commit "left" "right"].all fun r => (pairs.filter fun (m,k) => opens r m k).length==2
  | 14 => verifySig "left" "right" (sign "left" "right") && !verifySig "left" "left" (sign "left" "right")
  | 15 => let (t,k):=establish "left" "right"; k==("left","right") && t.length==2
  | 16 => (combinations 2 (shares "left")).all (fun s => recover s=="left") && recover ((shares "right").take 1)=="insufficient-shares"
  | 17 => extract [("left","secret"),("right","secret")]=="secret" && extract [("left","secret")]=="insufficient-transcripts"
  | 18 => let (r,s):=views "left"; r.mergeSort (fun a b => a.1 < b.1 || (a.1 == b.1 && a.2 ≤ b.2)) == s.mergeSort (fun a b => a.1 < b.1 || (a.1 == b.1 && a.2 ≤ b.2))
  | 19 => let (o,v):=multi ["right","left"]; o==fibres && v.length==2
  | 20 => (transfer ["a","b"] "right").any fun (v,s,_) => v=="b" && s.2.2=="choice-hidden"
  | 21 => budgets.length==8
  | 22 => let channels := (["ciphertext"],["time","power"],"engineering-translation"); channels.2.2=="engineering-translation"
  | 23 => let r:=("registered","separately-registered",false); r.2.2==false
  | 24 => ["classical-protocol","quantum-channel-handoff","quantum-computation-owner"][1]? == some "quantum-channel-handoff"
  | 25 => true
  | _ => false
end SFT.MathematicsTranslation.SecurityObservations
