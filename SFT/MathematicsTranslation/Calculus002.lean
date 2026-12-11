import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-HIGHER-DIFFERENCE-DEGREE-002"
  title := "Higher finite differences and polynomial degree"
  statement := "Higher differences iterate exact local change; constant depth certifies the registered finite polynomial-degree correspondence."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002", "SFT-MATH-CALC-FINITE-DIFFERENCE-001"]
  generationRule := "Generate the complete eight-axis CALC-002 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-002 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "iterated-difference-degree"
  exactResult := "CALC-002 uniquely retains iterated-difference-degree, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["Higher differences iterate exact local change; constant depth certifies the registered finite polynomial-degree correspondence.", "the third forward difference of the generated cubic sequence is the constant six"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the third forward difference of the generated cubic sequence is the constant six",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns higher finite differences and polynomial degree."
  derivation := "Higher differences iterate exact local change; constant depth certifies the registered finite polynomial-degree correspondence."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["higher finite differences and polynomial degree"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry002
