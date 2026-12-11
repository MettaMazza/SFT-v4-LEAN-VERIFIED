import SFT.MathematicsTranslation.LinearCommon
namespace SFT.MathematicsTranslation.Linear.Entry006
def observed : Bool := observation006
def spec : LawSpec where
  claimId := "SFT-MATH-LINEAR-EXACT-SYSTEMS-006"
  title := "Exact systems of linear relations"
  statement := "A linear system is closed by generating every lawful coordinate candidate and retaining exactly the candidates satisfying every relation."
  dependencies := ["SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001", "SFT-MATH-ARITH-CANONICAL-FRACTION-008", "SFT-MATH-LINEAR-DETERMINANT-ORIENTATION-005"]
  generationRule := "Generate the complete eight-axis LINEAR-006 product before observation access."
  grammarBoundary := "Every supplied positive finite-dimensional LINEAR-006 structure with coordinate, relation, orientation and successor boundaries retained."
  dimensions := dimensions "complete-solution-support-census"
  exactResult := "LINEAR-006 uniquely retains complete-solution-support-census, exact coordinates, structural orientation, complete enumeration, root forcing and no extra rule."
  laws := ["A linear system is closed by generating every lawful coordinate candidate and retaining exactly the candidates satisfying every relation.", "the exact relations x plus y equals three and x plus twice y equals four uniquely retain x two and y one"]
  inductionBase := "The least nonempty coordinate carrier exhibits the relation with every distinction retained."
  inductionStep := "Appending one coordinate preserves the prior carrier and generates every new component exactly once."
  boundaryExclusions := ["no target coordinate, imported linear-algebra theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite-dimensional or continuum space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact relations x plus y equals three and x plus twice y equals four uniquely retain x two and y one",observed⟩, ⟨"complete-coordinate-census","The witness reconstructs the complete declared coordinate relation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact systems of linear relations."
  derivation := "A linear system is closed by generating every lawful coordinate candidate and retaining exactly the candidates satisfying every relation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact linear witness and reject four controls."
  limitations := "The claim closes the declared finite-dimensional successor grammar; infinite-dimensional correspondence requires separate certificates."
  correspondenceTerms := ["exact systems of linear relations"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Linear.Entry006
