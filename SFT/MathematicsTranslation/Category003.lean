import SFT.MathematicsTranslation.CategoryCommon
namespace SFT.MathematicsTranslation.Category.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-CAT-FUNCTOR-PRESERVATION-003"
  title := "Functorial structure preservation"
  statement := "A functor is a total object-and-arrow translation preserving types, identities and composition across the complete generated category."
  dependencies := ["SFT-MATH-LOGIC-CONSISTENCY-SELF-VERIFICATION-016", "SFT-MATH-ALG-OPERADIC-COMPOSITION-016", "SFT-MATH-CAT-IDENTITY-ASSOCIATIVITY-002"]
  generationRule := "Generate the complete eight-axis CAT-003 product before observation access."
  grammarBoundary := "Every supplied positive finite CAT-003 object, arrow, diagram, type record and registered successor boundary."
  dimensions := dimensions "identity-composition-preserving-map"
  exactResult := "CAT-003 uniquely retains identity-composition-preserving-map, complete typed-diagram custody, root forcing, post-registry observation and no extra rule."
  laws := ["A functor is a total object-and-arrow translation preserving types, identities and composition across the complete generated category.", "the generated functor maps a composed plus-one then times-two arrow to the same map as composing their images"]
  inductionBase := "The least generated object has one identity arrow and a complete type record."
  inductionStep := "Appending one object, arrow, diagram node, fibre or input slot preserves prior laws and enumerates every new typed composition exactly once."
  boundaryExclusions := ["no axiom, imported categorical system, theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no untyped composition, opaque universal construction or ungenerated infinite category", "no unrestricted higher coherence beyond the registered arity and successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the generated functor maps a composed plus-one then times-two arrow to the same map as composing their images",observed⟩, ⟨"complete-typed-diagram-census","Every declared object, arrow, diagram and record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns functorial structure preservation."
  derivation := "A functor is a total object-and-arrow translation preserving types, identities and composition across the complete generated category."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact compositional witness and reject four controls."
  limitations := "The claim closes the declared finite typed and successor grammar; unrestricted totalities require separate certificates."
  correspondenceTerms := ["functorial structure preservation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Category.Entry003
