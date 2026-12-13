import SFT.MathematicsTranslation.LinearCommon
namespace SFT.MathematicsTranslation.Linear.Entry005
def observed : Bool := observation005
def spec : LawSpec where
  claimId := "SFT-MATH-LINEAR-DETERMINANT-ORIENTATION-005"
  title := "Determinants and orientation custody"
  statement := "Determinant structure is the exact excess between held and opposed permutation products, recorded as an orientation label and nonnegative magnitude."
  dependencies := ["SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001", "SFT-MATH-ARITH-CANONICAL-FRACTION-008", "SFT-MATH-LINEAR-RANK-NULLITY-004"]
  generationRule := "Generate the complete eight-axis LINEAR-005 product before observation access."
  grammarBoundary := "Every supplied positive finite-dimensional LINEAR-005 structure with coordinate, relation, orientation and successor boundaries retained."
  dimensions := dimensions "held-opposed-volume-orientation"
  exactResult := "LINEAR-005 uniquely retains held-opposed-volume-orientation, exact coordinates, structural orientation, complete enumeration, root forcing and no extra rule."
  laws := ["Determinant structure is the exact excess between held and opposed permutation products, recorded as an orientation label and nonnegative magnitude.", "determinant orientation is an exact held-or-opposed label with magnitude two rather than a negative scalar"]
  inductionBase := "The least nonempty coordinate carrier exhibits the relation with every distinction retained."
  inductionStep := "Appending one coordinate preserves the prior carrier and generates every new component exactly once."
  boundaryExclusions := ["no target coordinate, imported linear-algebra theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite-dimensional or continuum space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","determinant orientation is an exact held-or-opposed label with magnitude two rather than a negative scalar",observed⟩, ⟨"complete-coordinate-census","The witness reconstructs the complete declared coordinate relation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns determinants and orientation custody."
  derivation := "Determinant structure is the exact excess between held and opposed permutation products, recorded as an orientation label and nonnegative magnitude."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact linear witness and reject four controls."
  limitations := "The claim closes the declared finite-dimensional successor grammar; infinite-dimensional correspondence requires separate certificates."
  correspondenceTerms := ["determinants and orientation custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Linear.Entry005
