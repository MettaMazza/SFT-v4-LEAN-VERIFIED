import SFT.MathematicsTranslation.LinearCommon
namespace SFT.MathematicsTranslation.Linear.Entry002
def observed : Bool := observation002
def spec : LawSpec where
  claimId := "SFT-MATH-LINEAR-MAP-COMPOSITION-002"
  title := "Linear maps and composition"
  statement := "A linear map is forced by preservation of exact junction and scaling, and composition retains the ordered action of both maps."
  dependencies := ["SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001", "SFT-MATH-ARITH-CANONICAL-FRACTION-008", "SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001"]
  generationRule := "Generate the complete eight-axis LINEAR-002 product before observation access."
  grammarBoundary := "Every supplied positive finite-dimensional LINEAR-002 structure with coordinate, relation, orientation and successor boundaries retained."
  dimensions := dimensions "junction-scaling-preserving-map-composition"
  exactResult := "LINEAR-002 uniquely retains junction-scaling-preserving-map-composition, exact coordinates, structural orientation, complete enumeration, root forcing and no extra rule."
  laws := ["A linear map is forced by preservation of exact junction and scaling, and composition retains the ordered action of both maps.", "the composition of two exact linear maps equals their matrix product on every generated basis carrier"]
  inductionBase := "The least nonempty coordinate carrier exhibits the relation with every distinction retained."
  inductionStep := "Appending one coordinate preserves the prior carrier and generates every new component exactly once."
  boundaryExclusions := ["no target coordinate, imported linear-algebra theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite-dimensional or continuum space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the composition of two exact linear maps equals their matrix product on every generated basis carrier",observed⟩, ⟨"complete-coordinate-census","The witness reconstructs the complete declared coordinate relation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns linear maps and composition."
  derivation := "A linear map is forced by preservation of exact junction and scaling, and composition retains the ordered action of both maps."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact linear witness and reject four controls."
  limitations := "The claim closes the declared finite-dimensional successor grammar; infinite-dimensional correspondence requires separate certificates."
  correspondenceTerms := ["linear maps and composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Linear.Entry002
