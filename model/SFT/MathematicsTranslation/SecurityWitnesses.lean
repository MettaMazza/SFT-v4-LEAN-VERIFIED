import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.SecurityObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.SecurityWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations AlgorithmOperations SecurityOperations SecurityObservations
def cipher2 (m k : String) := if k=="left" then m else if m=="left" then "right" else "left"
def tag (k m : String) := ("tag",cipher2 m k)
def hash2 (w : Word) := if (w.drop 0).head? == (w.drop 1).head? then "left" else "right"
def commits (m b : String) := ("commit",cipher2 m b)
def recover2 (rs : Edges) := if rs.length<2 then "insufficient" else
  let (k,v):=rs.head!; if k=="b" then flip v else v
def component : Nat → Bool
  | 1 => let record:=("A",["pk"],[("query","left")],["one-query"],"invert")
         [record.1,"public","queries","resources",record.2.2.2.2].length==5 && record.2.2.2.2=="invert"
  | 2 => let s:=fun m => FiniteSort.sort (fibres.map (cipher2 m)) SFT.Host.Text.le; s "left"==s "right" && s "left"==fibres
  | 3 => fibres.map (cipher2 "left")==["left","right"] && fibres.map (cipher2 "right")==["right","left"]
  | 4 => let p:=fun x => mapping.lookup x==some "z"
         (["a","b"].find? p).isNone && ((mapping.map Prod.fst).find? p)==some "c"
  | 5 => (fibres.map fun s => (s,[s,flip s,s].getLast!))==[("left","left"),("right","right")]
  | 6 => (fibres.map (fun s => (s,flip s,s))).eraseDups.length==2 && (products fibres 3).length==8
  | 7 => fibres.map (fun k => (k,fibres.map (fun m => cipher2 m k)))==[("left",fibres),("right",fibres.reverse)]
  | 8 => pairs.all fun (m,k) => cipher2 (cipher2 m k) k==m
  | 9 => let f:=[("a","x"),("b","y")]; ((f.lookup "a").bind (fun x => (f.map Prod.swap).lookup x))==some "a"
  | 10 => tag "left" "right"==("tag","right") && tag "left" "left" != tag "left" "right"
  | 11 => tag "left" "fresh-a" != tag "left" "fresh-b"
  | 12 => let dom:=products fibres 2; dom.length==4 && (dom.map hash2).eraseDups.length==2 && hash2 ["left","left"]==hash2 ["right","right"]
  | 13 => let rs:=(pairs.map fun (m,b) => commits m b).eraseDups
          rs.length==2 && rs.all fun r => (pairs.filter fun (m,b) => commits m b==r).length==2
  | 14 => let s:=("signature","left","right"); s==("signature","left","right") && s != ("signature","left","left")
  | 15 => let t:=[flip "left",flip "right"]; t.length==2 && ("left","right")==("left","right")
  | 16 => let split:=fun s => [("a",s),("b",flip s),("c",s)]
          (combinations 2 (split "left")).all (fun r => recover2 r=="left") && recover2 ((split "right").take 1)=="insufficient"
  | 17 => let rows:=[("left","secret"),("right","secret")]; rows.length==2 && (rows.map Prod.snd).eraseDups.length==1 && [("left","secret")].length==1
  | 18 => let r:=[("left","left"),("right","right")]; let s:=[("left","left"),("right","right")]
          let le:=fun (x y : String × String) => !(SFT.Host.Text.le y.1 x.1) || (x.1 == y.1 && SFT.Host.Text.le x.2 y.2)
          FiniteSort.sort r le==FiniteSort.sort s le
  | 19 => let xs:=["right","left"]; let out:=FiniteSort.sort xs SFT.Host.Text.le; out==fibres && (xs.zipIdx.map fun (v,i) => (i,v,out)).length==2
  | 20 => let ms:=["a","b"]; (ms.drop (fibres.idxOf "right")).head? == some "b" && (ms,"choice-hidden").2=="choice-hidden"
  | 21 => budgets.length==8
  | 22 => eqSet ([("algorithm",["ciphertext"]),("implementation",["time","power"])].map Prod.fst) ["algorithm","implementation"]
  | 23 => (["classical-budget","quantum-budget"].drop 0).head? != (["classical-budget","quantum-budget"].drop 1).head?
  | 24 => (["classical-owner","quantum-channel-handoff","quantum-owner"].drop 1).head? == some "quantum-channel-handoff"
  | _ => false
end SFT.MathematicsTranslation.SecurityWitnesses
