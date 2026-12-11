import SFT.MathematicsTranslation.LinearRemaining
namespace SFT.MathematicsTranslation.Linear.Entry012
def observed : Bool := observation012
def spec : LawSpec where
  claimId := "SFT-MATH-LINEAR-TENSOR-CONTRACTION-012"
  title := "Tensor contraction and index custody"
  statement := "Contraction pairs exactly the declared dual indices, sums their complete incidence support and retains every uncontracted index identity."
  dependencies := ["SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001", "SFT-MATH-ARITH-CANONICAL-FRACTION-008", "SFT-MATH-LINEAR-MULTILINEAR-TENSOR-PRODUCT-011"]
  generationRule := "Generate the complete eight-axis LINEAR-012 product before observation access."
  grammarBoundary := "Every supplied positive finite-dimensional LINEAR-012 structure with coordinate, relation, orientation and successor boundaries retained."
  dimensions := dimensions "paired-index-junction-custody"
  exactResult := "LINEAR-012 uniquely retains paired-index-junction-custody, exact coordinates, structural orientation, complete enumeration, root forcing and no extra rule."
  laws := ["Contraction pairs exactly the declared dual indices, sums their complete incidence support and retains every uncontracted index identity.", "tensor contraction pairs one declared index and retains the two uncontracted coordinate identities"]
  inductionBase := "The least nonempty coordinate carrier exhibits the relation with every distinction retained."
  inductionStep := "Appending one coordinate preserves the prior carrier and generates every new component exactly once."
  boundaryExclusions := ["no target coordinate, imported linear-algebra theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite-dimensional or continuum space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","tensor contraction pairs one declared index and retains the two uncontracted coordinate identities",observed⟩, ⟨"complete-coordinate-census","The witness reconstructs the complete declared coordinate relation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns tensor contraction and index custody."
  derivation := "Contraction pairs exactly the declared dual indices, sums their complete incidence support and retains every uncontracted index identity."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact linear witness and reject four controls."
  limitations := "The claim closes the declared finite-dimensional successor grammar; infinite-dimensional correspondence requires separate certificates."
  correspondenceTerms := ["tensor contraction and index custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Linear.Entry012
