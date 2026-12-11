import SFT.MathematicsTranslation.LinearRemaining
namespace SFT.MathematicsTranslation.Linear.Entry013
def observed : Bool := observation013
def spec : LawSpec where
  claimId := "SFT-MATH-LINEAR-EXTERIOR-SYMMETRIC-013"
  title := "Exterior and symmetric composition"
  statement := "Exterior composition retains orientation and makes repeated direction absent; symmetric composition quotients order alone while retaining multiplicity."
  dependencies := ["SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001", "SFT-MATH-ARITH-CANONICAL-FRACTION-008", "SFT-MATH-LINEAR-TENSOR-CONTRACTION-012"]
  generationRule := "Generate the complete eight-axis LINEAR-013 product before observation access."
  grammarBoundary := "Every supplied positive finite-dimensional LINEAR-013 structure with coordinate, relation, orientation and successor boundaries retained."
  dimensions := dimensions "orientation-and-symmetry-quotient"
  exactResult := "LINEAR-013 uniquely retains orientation-and-symmetry-quotient, exact coordinates, structural orientation, complete enumeration, root forcing and no extra rule."
  laws := ["Exterior composition retains orientation and makes repeated direction absent; symmetric composition quotients order alone while retaining multiplicity.", "exterior composition of a repeated carrier is absence while distinct orientation and three symmetric degree-two pairs are retained"]
  inductionBase := "The least nonempty coordinate carrier exhibits the relation with every distinction retained."
  inductionStep := "Appending one coordinate preserves the prior carrier and generates every new component exactly once."
  boundaryExclusions := ["no target coordinate, imported linear-algebra theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite-dimensional or continuum space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exterior composition of a repeated carrier is absence while distinct orientation and three symmetric degree-two pairs are retained",observed⟩, ⟨"complete-coordinate-census","The witness reconstructs the complete declared coordinate relation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exterior and symmetric composition."
  derivation := "Exterior composition retains orientation and makes repeated direction absent; symmetric composition quotients order alone while retaining multiplicity."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact linear witness and reject four controls."
  limitations := "The claim closes the declared finite-dimensional successor grammar; infinite-dimensional correspondence requires separate certificates."
  correspondenceTerms := ["exterior and symmetric composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Linear.Entry013
