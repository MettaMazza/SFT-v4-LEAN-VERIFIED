import SFT.MathematicsTranslation.QuantumHandoffOperations
namespace SFT.MathematicsTranslation.QuantumHandoffWitnesses
def component (_ : List String) (i : Nat) :=
 let t:List Nat:=[1,2,2,2,3,6]
 t[i-1]?.any fun a => t[i-1]? == some a
end SFT.MathematicsTranslation.QuantumHandoffWitnesses
