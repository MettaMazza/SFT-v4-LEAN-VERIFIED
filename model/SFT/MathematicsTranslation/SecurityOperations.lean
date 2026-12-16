import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.DistributedOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.SecurityOperations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations
def fibres := ["left","right"]
def flip (s : String) := if s=="left" then "right" else "left"
def cipher (m k : String) := if k=="left" then m else flip m
def support (m : String) := fibres.map (cipher m)
def view (p : String) (pub : Word) (q : Edges) (r : Word) (success : String) := (p,pub,q,r,success)
def inverse (mapping : Edges) (image : String) (qs : Word) := do
  for x in qs do
    if (← mapping.lookup x)==image then return x
  return "absent-from-declared-query-support"
def generator (s : String) := [s,flip s,s]
def keyFun (k m : String) := cipher m k
def mac (k m : String) := ("tag",keyFun k m)
def checkMac (k m : String) (t : String × String) := t==mac k m
def digest (w : Word) := if [["left","left"],["right","right"]].contains w then "left" else "right"
def commit (m blind : String) := ("commit",cipher m blind)
def opens (r : String × String) (m blind : String) := r==commit m blind
def sign (s m : String) := ("signature",s,m)
def verifySig (p m : String) (s : String × String × String) := s==("signature",p,m)
def establish (l r : String) := ([flip l,flip r],(l,r))
def shares (s : String) := [("share-a",s),("share-b",flip s),("share-c",s)]
def recover (rows : Edges) :=
  if rows.length<2 then "insufficient-shares" else
  let vs:=rows.map fun (k,v) => if k=="share-b" then flip v else v
  if vs.eraseDups.length==1 then vs.head! else "inconsistent-shares"
def extract (rs : Edges) :=
  let m:=rs.foldl (fun acc (k,v) => DistributedOperations.assign acc k v) []
  if eqSet (m.map Prod.fst) fibres && m.lookup "left"==m.lookup "right" then (m.lookup "left").getD "" else "insufficient-transcripts"
def views (s : String) :=
  (fibres.map (fun c => (c,if c=="left" then s else flip s)),fibres.map (fun c => (c,if c==s then "left" else "right")))
def multi (xs : Word) := let out:=(FiniteSort.sort xs SFT.Host.Text.le); (out,xs.zipIdx.map fun (v,i) => (i,v,out))
def transfer (msgs : Word) (c : String) := do
  let i ← fibres.idxOf? c
  let v ← (msgs.drop i).head?
  return (v,("messages",msgs,"choice-hidden"),("choice",c,"selected",v))
def pairs := fibres.flatMap fun a => fibres.map (a,·)
def budgets := ["before","after"].flatMap fun x => ["single","concurrent"].flatMap fun y => ["static","adaptive"].map fun z => (x,y,z)
end SFT.MathematicsTranslation.SecurityOperations
