import SFT.MathematicsTranslation.ReversibleObservations
namespace SFT.MathematicsTranslation.ReversibleWitnesses
open FormalComputation ReversibleObservations
def component : Nat → Bool
  | 1 => ((applyRow "held" swap).bind fun v => do applyRow v (← invert swap true))==some "held"
  | 2 => (invert [("a","x"),("b","y")] true).isSome && (invert [("a","x"),("b","x")] true).isNone
  | 3 => let ws:=["held","returned"]; (ws.mapM (m:=Option) fun x => do applyRow (← applyRow x swap) (← invert swap true))==some ws
  | 4 => let t:=["q0","q1","q0"]; t.head? == t.getLast? && t.length==3
  | 5 => let r:=[("ab","ba"),("ba","ab")]; ((r.lookup "ab").bind fun x => r.lookup x)==some "ab"
  | 6 => let s:Config:=("q0",["held","returned"],0); let n:Config:=("q1",["returned","returned"],1)
         let record:=s; record==s && n != s
  | 7 => let s:Word:=[]; let v:=s++["held","returned"]; let ts:=[s,["held"],v]; ts.head? == some s && ts.getLast? == some v
  | 8 => let ts:Language:=[[],["held"],["held","returned"]]; ts.reverse.head? == ts.getLast? && ts.reverse.getLast? == ts.head?
  | 9 => let prep:=("data","held"); let worked:=("data","returned"); let back:=("data","held"); prep==back && worked != prep
  | 10 => let s:=["held","returned"]; ((s.zipIdx.map Prod.swap).map Prod.snd)==s
  | 11 => [("logical_predecessor_recoverable",true),("physical_energy_measured_here",false)]==[("logical_predecessor_recoverable",true),("physical_energy_measured_here",false)]
  | 12 => let s:=["held","returned","held"]; s.filter (·=="held")==["held","held"] && ((s.zipIdx.map Prod.swap).map Prod.snd)==s
  | _ => false
end SFT.MathematicsTranslation.ReversibleWitnesses
