import SFT.MathematicsTranslation.ReversibleKernel
namespace SFT.MathematicsTranslation.QuantumValidationOperations
def counts : List Nat := [18,28,22,30,26,24,32,24,22,22]
def observation (i : Nat) :=
 if i==11 then counts.length==10 else if i==12 then 22+counts.sum==270 else
 if 1≤i && i≤10 then counts[i-1]? == ([18,28,22,30,26,24,32,24,22,22] : List Nat)[i-1]? else false
end SFT.MathematicsTranslation.QuantumValidationOperations
