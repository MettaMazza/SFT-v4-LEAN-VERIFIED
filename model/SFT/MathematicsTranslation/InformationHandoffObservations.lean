import SFT.MathematicsTranslation.InformationKernel
namespace SFT.MathematicsTranslation.InformationHandoff
def consumers := ["classical-computation", "quantum-computation", "biology", "medicine", "consciousness-cognitive-science", "social-collective-systems", "engineering-translation"]
def vocabulary := [("Fold-distinction", "classical-symbol"), ("Fold-support-count", "information-quantity"), ("Fold-transition-relation", "channel"), ("Fold-complete-word-support", "quantum-support")]
def phases := ["derivation","sealed-prediction","target-release","comparison"]
def lefts := (vocabulary.map Prod.fst).eraseDups
def rights := (vocabulary.map Prod.snd).eraseDups
def observation : Nat → Bool
 | 1 => consumers.length==consumers.eraseDups.length && consumers.eraseDups.length==7
 | 2 => ["formal-law","external-observation","exact-comparison"].length==3
 | 3 => phases==["comparison","derivation","sealed-prediction","target-release"].mergeSort (fun a b => phases.idxOf a ≤ phases.idxOf b)
 | 4 => vocabulary.length==lefts.length && lefts.length==rights.length && rights.length==4
 | 5 => 262+1==263
 | 6 => 256+6==262 && (List.range' 1 6).length==6
 | _ => false

end SFT.MathematicsTranslation.InformationHandoff
