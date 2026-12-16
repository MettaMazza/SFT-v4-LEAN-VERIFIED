import SFT.MathematicsTranslation.FormalComputationObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ReversibleObservations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation
abbrev Rows := List (String × String)
def invert (rs : Rows) (emptyAllowed := false) :=
  let src:=rs.map Prod.fst; let dst:=rs.map Prod.snd
  if (emptyAllowed || !src.isEmpty) && src.eraseDups.length==src.length && dst.eraseDups.length==dst.length then some (rs.map Prod.swap) else none
def applyRow (v : String) (rs : Rows) := rs.reverse.lookup v
def swap : Rows := [("held","returned"),("returned","held")]
def stages (src : String) (ss : List Rows) := ss.foldlM (m:=Option) (fun (v,t) r => do
  let w ← applyRow v r
  return (w,t++[w])) (src,[src])
def language (ws : Word) (r : Rows) := do
  let images ← ws.mapM (applyRow · r)
  let restored ← images.mapM fun x => do applyRow x (← invert r)
  return (images,restored)
def rewrite (w : String) := do
  let r:=[("ab","ba"),("ba","ab"),("aa","aa"),("bb","bb")]
  let i ← applyRow w r
  return (i,← applyRow i (← invert r))
abbrev Config := String × Word × Nat
abbrev Record := String × String × Nat
def flip (s : String) := if s=="held" then "returned" else "held"
def tapeStep (cfg : Config) : Option (Config × Record) := do
  let (s,w,h):=cfg
  if h+1≥w.length then none else
    let old ← (w.drop h).head?
    return ((flip s,w.take h++[flip old]++w.drop (h+1),h+1),(s,old,h))
def restoreTape (cfg : Config) (record : Record) : Config :=
  let (_,w,_):=cfg; let (s,l,h):=record; (s,w.take h++[l]++w.drop (h+1),h)
abbrev History := List (String × String × Word)
def interpret (p : Rows) (src : Word) : Option (Word × History) :=
  p.foldlM (fun (w,t) (op,v) => do
    let next ← if op=="append" then some (w++[v]) else
      if op=="swap-last" then do pure (w.dropLast++[flip (← w.getLast?)]) else none
    return (next,t++[(op,v,w)])) (src,[])
def uncompute (w : Word) (h : History) := h.reverse.foldlM (m:=Option) (fun _ (op,_,v) => if ["append","swap-last"].contains op then some v else none) w
def ancilla (src : Word) :=
  let prep:=src++["held"]; let worked:=prep.dropLast++[flip prep.getLast!]
  let restored:=worked.dropLast++["held"]; (prep,worked,restored,restored.dropLast)
def garbage (w : Word) := let recs:=w.zipIdx.map Prod.swap; (w.reverse,recs,recs.map Prod.snd)
def simulate (w : Word) := let recs:=w.zipIdx.map Prod.swap; (w.filter (·=="held"),recs,recs.map Prod.snd)
def observation : Nat → Bool
  | 1 => (applyRow "held" swap).bind (fun i => do applyRow i (← invert swap))==some "held"
  | 2 => (invert swap).any fun r => r.length==swap.length && r.all swap.contains
  | 3 => (language ["held","returned"] swap).map Prod.snd==some ["held","returned"]
  | 4 => (stages "held" [swap,swap]).map Prod.fst==some "held"
  | 5 => rewrite "ab"==some ("ba","ab")
  | 6 => let s:Config:=("held",["held","returned"],0); (tapeStep s).any fun (v,t) => restoreTape v t==s
  | 7 => ((interpret [("append","held"),("swap-last","held")] []).bind fun (v,t) => uncompute v t)==some []
  | 8 => ((interpret [("append","held"),("append","returned")] ["held"]).bind fun (v,t) => uncompute v t)==some ["held"]
  | 9 => (ancilla ["returned"]).2.2==(["returned","held"],["returned"])
  | 10 => (garbage ["held","returned"]).2.2==["held","returned"]
  | 11 => (simulate ["held","returned","held"]).2.2==["held","returned","held"]
  | 12 => (simulate ["held","returned","held"]).1==["held","held"]
  | _ => false
end SFT.MathematicsTranslation.ReversibleObservations
