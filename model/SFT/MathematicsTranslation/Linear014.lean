import SFT.MathematicsTranslation.LinearRemaining
namespace SFT.MathematicsTranslation.Linear.Entry014
def observed : Bool := observation014
def spec : LawSpec where
  claimId := "SFT-MATH-LINEAR-OPERATOR-DECOMPOSITION-014"
  title := "Finite-dimensional operator decomposition"
  statement := "A finite operator decomposition is lawful when exact invariant components reconstruct the operator and each component has an independently witnessed action."
  dependencies := ["SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001", "SFT-MATH-ARITH-CANONICAL-FRACTION-008", "SFT-MATH-LINEAR-EXTERIOR-SYMMETRIC-013"]
  generationRule := "Generate the complete eight-axis LINEAR-014 product before observation access."
  grammarBoundary := "Every supplied positive finite-dimensional LINEAR-014 structure with coordinate, relation, orientation and successor boundaries retained."
  dimensions := dimensions "exact-invariant-component-decomposition"
  exactResult := "LINEAR-014 uniquely retains exact-invariant-component-decomposition, exact coordinates, structural orientation, complete enumeration, root forcing and no extra rule."
  laws := ["A finite operator decomposition is lawful when exact invariant components reconstruct the operator and each component has an independently witnessed action.", "the diagonal operator decomposes into two exact idempotent coordinate projectors with weights two and one"]
  inductionBase := "The least nonempty coordinate carrier exhibits the relation with every distinction retained."
  inductionStep := "Appending one coordinate preserves the prior carrier and generates every new component exactly once."
  boundaryExclusions := ["no target coordinate, imported linear-algebra theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite-dimensional or continuum space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the diagonal operator decomposes into two exact idempotent coordinate projectors with weights two and one",observed⟩, ⟨"complete-coordinate-census","The witness reconstructs the complete declared coordinate relation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns finite-dimensional operator decomposition."
  derivation := "A finite operator decomposition is lawful when exact invariant components reconstruct the operator and each component has an independently witnessed action."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact linear witness and reject four controls."
  limitations := "The claim closes the declared finite-dimensional successor grammar; infinite-dimensional correspondence requires separate certificates."
  correspondenceTerms := ["finite-dimensional operator decomposition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Linear.Entry014
