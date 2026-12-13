import Std
import SFT.Host.IntegerEquality
open scoped SFT.Host.IntegerEquality
namespace SFT.MathematicsTranslation.ValidityChecks

def exactList {α : Type} [BEq α] (expected actual : List α) :=
  expected == actual && !expected.isEmpty
def positiveInteger (x : Int) := decide (x > 0)
def zeroNonzero (required observed : Int) := required == 0 && observed > 0
def tokenCoverage (required observed : List String) :=
  !required.isEmpty && required == observed && required.length == required.eraseDups.length
def distinctIdentity (left right : String) :=
  !left.isEmpty && !right.isEmpty && left != right
def allFalse (values : List Bool) := !values.isEmpty && values.all (· == false)

end SFT.MathematicsTranslation.ValidityChecks
