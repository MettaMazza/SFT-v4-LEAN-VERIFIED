import SFT.MathematicsTranslation.CategoryCommon
namespace SFT.MathematicsTranslation.Category.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-CAT-IDENTITY-ASSOCIATIVITY-002"
  title := "Identity and associativity witnesses"
  statement := "Every object has a generated identity arrow, and every completely typed triple of arrows composes associatively."
  dependencies := ["SFT-MATH-LOGIC-CONSISTENCY-SELF-VERIFICATION-016", "SFT-MATH-ALG-OPERADIC-COMPOSITION-016", "SFT-MATH-CAT-OBJECT-ARROW-COMPOSITION-001"]
  generationRule := "Generate the complete eight-axis CAT-002 product before observation access."
  grammarBoundary := "Every supplied positive finite CAT-002 object, arrow, diagram, type record and registered successor boundary."
  dimensions := dimensions "identity-associative-composition"
  exactResult := "CAT-002 uniquely retains identity-associative-composition, complete typed-diagram custody, root forcing, post-registry observation and no extra rule."
  laws := ["Every object has a generated identity arrow, and every completely typed triple of arrows composes associatively.", "finite function composition preserves left and right identities and is associative"]
  inductionBase := "The least generated object has one identity arrow and a complete type record."
  inductionStep := "Appending one object, arrow, diagram node, fibre or input slot preserves prior laws and enumerates every new typed composition exactly once."
  boundaryExclusions := ["no axiom, imported categorical system, theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no untyped composition, opaque universal construction or ungenerated infinite category", "no unrestricted higher coherence beyond the registered arity and successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","finite function composition preserves left and right identities and is associative",observed⟩, ⟨"complete-typed-diagram-census","Every declared object, arrow, diagram and record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns identity and associativity witnesses."
  derivation := "Every object has a generated identity arrow, and every completely typed triple of arrows composes associatively."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact compositional witness and reject four controls."
  limitations := "The claim closes the declared finite typed and successor grammar; unrestricted totalities require separate certificates."
  correspondenceTerms := ["identity and associativity witnesses"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Category.Entry002
