import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.InformationKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.PrivacyForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
abbrev Labels := List String
def secrets : Labels := ["L","R"]
def people : Labels := ["a","b","c","d"]
def pairs {α} : List α → List (α × α)
 | [] => []
 | a::xs => xs.map (a,·) ++ pairs xs
def parity (a b : String) := if a==b then "same" else "different"
def enc := secrets.flatMap fun s => secrets.map fun k => (s,k,parity s k)
def possible (c : String) := secrets.filter fun s => enc.any fun r => r.1==s && r.2.2==c
def distinctions [BEq α] (domain : Labels) (f : String → α) :=
 (pairs domain).filter fun (a,b) => f a != f b
def fibres (rows : List (String × String)) :=
 ((FiniteSort.sort (rows.map Prod.snd).eraseDups SFT.Host.Text.le)).map fun k => (k,(rows.filter (fun r => r.2==k)).map Prod.fst)
def pairLabel (s : String) := if ["a","b"].contains s then "x" else "y"
def utility (s : String) := if ["a","b"].contains s then "L" else "R"
def secondLabel (s : String) := if ["a","c"].contains s then "u" else "v"
def memberRows := [("a","member"),("b","member"),("c","member")]
def roles := [("a","reader"),("b","reader"),("c","editor")]
def fields : List (String × Labels) := [("reader",["public"]),("editor",["public","held"])]
def query := secrets.flatMap fun s => secrets.map (s,·)
def balanced := [0,1].all fun (i : Nat) => secrets.all fun v =>
 (query.filter (fun p => (if i==0 then p.1 else p.2)==v)).length==2
def sufficient (f : String → String) := (pairs people).all fun (a,b) => f a != f b || utility a==utility b
def handoff := ["public-class","private-class","leakage-ledger","cryptographic-handoff"]
def observation : Nat → Bool
 | 1 => distinctions secrets id == [("L","R")] && (distinctions secrets (fun _ => "One")).isEmpty
 | 2 => possible "same" == secrets && possible "different" == secrets
 | 3 => possible "same" == secrets && (enc.filter (fun r => r.2.1=="L" && r.2.2=="same")).map Prod.fst == ["L"]
 | 4 => fibres memberRows == [("member",["a","b","c"])] && (fibres roles).length==2
 | 5 => fields.lookup "reader" == some ["public"] && ((fields.lookup "editor").getD []).length==2
 | 6 => distinctions people (fun x => (pairLabel x,secondLabel x)) == pairs people
 | 7 => query.eraseDups.length==4 && balanced
 | 8 => sufficient pairLabel && !(sufficient (fun _ => "One")) && (distinctions people pairLabel).length < (distinctions people id).length
 | 9 => handoff==["public-class","private-class","leakage-ledger","cryptographic-handoff"]
 | 10 => (List.range' 1 10).length==10 && possible "same"==secrets && (fibres [("a","member"),("b","member")]).length==1
 | _ => false
end SFT.MathematicsTranslation.PrivacyForms
