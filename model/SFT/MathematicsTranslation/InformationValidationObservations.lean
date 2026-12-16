import SFT.MathematicsTranslation.InformationKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.InformationValidation
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def counts : List (String × Nat) := [("BASE", 12), ("SYMREP", 14), ("RECORD", 12), ("SOURCE", 14), ("MEASURE", 16), ("SIGNAL", 14), ("COMP", 14), ("CHAN", 18), ("NOISE", 12), ("CODE", 18), ("REL", 14), ("COARSE", 12), ("RETR", 12), ("INFER", 14), ("PRIV", 10), ("THERM", 10), ("CORR", 16), ("SEM", 12)]
def groups : List (List String) := [["BASE", "SYMREP"], ["RECORD"], ["SOURCE", "MEASURE"], ["SIGNAL"], ["COMP"], ["CHAN"], ["NOISE", "CODE"], ["REL", "COARSE"], ["RETR", "INFER"], ["PRIV", "THERM", "CORR"]]
def total (rows : List (String × Nat)) (names : List String) := (names.map (fun n => (rows.lookup n).getD 0)).sum
def observation (i : Nat) := match i with
 | 11 => (counts.map Prod.snd).sum==244 && 4*(counts.map Prod.snd).sum==976
 | 12 => counts.length==18 && (counts.map Prod.snd).sum==244
 | n => ((groups.drop (n-1)).head?).any fun g => some (total counts g)==([26,12,30,14,14,18,30,26,26,36].drop (n-1)).head?

end SFT.MathematicsTranslation.InformationValidation
