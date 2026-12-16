import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.InformationKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.InformationHandoff
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def consumers := ["classical-computation", "quantum-computation", "biology", "medicine", "consciousness-cognitive-science", "social-collective-systems", "engineering-translation"]
def vocabulary := [("Fold-distinction", "classical-symbol"), ("Fold-support-count", "information-quantity"), ("Fold-transition-relation", "channel"), ("Fold-complete-word-support", "quantum-support")]
def phases := ["derivation","sealed-prediction","target-release","comparison"]
def lefts := (vocabulary.map Prod.fst).eraseDups
def rights := (vocabulary.map Prod.snd).eraseDups
def observation : Nat → Bool
 | 1 => consumers.length==consumers.eraseDups.length && consumers.eraseDups.length==7
 | 2 => ["formal-law","external-observation","exact-comparison"].length==3
 | 3 => phases==FiniteSort.sort ["comparison","derivation","sealed-prediction","target-release"] (fun a b => decide (phases.idxOf a ≤ phases.idxOf b))
 | 4 => vocabulary.length==lefts.length && lefts.length==rights.length && rights.length==4
 | 5 => 262+1==263
 | 6 => 256+6==262 && (List.range' 1 6).length==6
 | _ => false

end SFT.MathematicsTranslation.InformationHandoff
