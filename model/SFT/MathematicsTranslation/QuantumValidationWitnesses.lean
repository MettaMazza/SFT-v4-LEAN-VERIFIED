import SFT.MathematicsTranslation.QuantumValidationOperations
namespace SFT.MathematicsTranslation.QuantumValidationWitnesses
def counts : List Nat := [18,28,22,30,26,24,32,24,22,22]
def component (_ : List String) (i : Nat) :=
  ((counts++[counts.length,22+counts.sum])[i-1]?).any fun actual =>
    (counts++[10,270])[i-1]? == some actual
end SFT.MathematicsTranslation.QuantumValidationWitnesses
