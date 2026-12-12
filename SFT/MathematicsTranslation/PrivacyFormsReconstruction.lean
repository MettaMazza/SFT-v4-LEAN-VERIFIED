import SFT.MathematicsTranslation.PrivacyFormsObservations
namespace SFT.MathematicsTranslation.PrivacyFormsReconstruction
open PrivacyForms
def cipherRows := secrets.flatMap fun a => secrets.map fun b => (a,b,if a==b then "same" else "different")
def support (cipher : String) := secrets.filter fun s => cipherRows.any fun r => r.1==s && r.2.2==cipher
def componentAt : Nat → Bool
 | 1 => distinctions secrets id == [("L","R")] && distinctions secrets (fun _ => "One") == []
 | 2 => support "same"==support "different" && support "different"==secrets
 | 3 => support "same"==secrets && (cipherRows.filter (fun r => r.2.1=="L" && r.2.2=="same")).map Prod.fst==["L"]
 | 4 => (memberRows.map Prod.snd).eraseDups.length==1 && (roles.map Prod.snd).eraseDups.length==2
 | 5 => ((fields.lookup "reader").getD []).length==1 && ((fields.lookup "editor").getD []).length==2
 | 6 => (distinctions people (fun x => (pairLabel x,secondLabel x))).length==6
 | 7 => query.length==4 && balanced
 | 8 => sufficient pairLabel && (distinctions people pairLabel).length < (distinctions people id).length
 | 9 => handoff.length==4
 | _ => false
def component (i : Nat) := if i==10 then (List.range' 1 9).all componentAt else componentAt i
end SFT.MathematicsTranslation.PrivacyFormsReconstruction
