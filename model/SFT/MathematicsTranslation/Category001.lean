import SFT.MathematicsTranslation.CategoryCommon
namespace SFT.MathematicsTranslation.Category.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-CAT-OBJECT-ARROW-COMPOSITION-001"
  title := "Objects, arrows and typed composition"
  statement := "Objects are generated type boundaries; arrows retain source and target, and composition exists exactly when adjacent boundaries match."
  dependencies := ["SFT-MATH-LOGIC-CONSISTENCY-SELF-VERIFICATION-016", "SFT-MATH-ALG-OPERADIC-COMPOSITION-016"]
  generationRule := "Generate the complete eight-axis CAT-001 product before observation access."
  grammarBoundary := "Every supplied positive finite CAT-001 object, arrow, diagram, type record and registered successor boundary."
  dimensions := dimensions "typed-arrow-composition"
  exactResult := "CAT-001 uniquely retains typed-arrow-composition, complete typed-diagram custody, root forcing, post-registry observation and no extra rule."
  laws := ["Objects are generated type boundaries; arrows retain source and target, and composition exists exactly when adjacent boundaries match.", "arrows A-to-B and B-to-C compose to exactly one typed A-to-C arrow while mismatched endpoints do not compose"]
  inductionBase := "The least generated object has one identity arrow and a complete type record."
  inductionStep := "Appending one object, arrow, diagram node, fibre or input slot preserves prior laws and enumerates every new typed composition exactly once."
  boundaryExclusions := ["no axiom, imported categorical system, theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no untyped composition, opaque universal construction or ungenerated infinite category", "no unrestricted higher coherence beyond the registered arity and successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","arrows A-to-B and B-to-C compose to exactly one typed A-to-C arrow while mismatched endpoints do not compose",observed⟩, ⟨"complete-typed-diagram-census","Every declared object, arrow, diagram and record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns objects, arrows and typed composition."
  derivation := "Objects are generated type boundaries; arrows retain source and target, and composition exists exactly when adjacent boundaries match."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact compositional witness and reject four controls."
  limitations := "The claim closes the declared finite typed and successor grammar; unrestricted totalities require separate certificates."
  correspondenceTerms := ["objects, arrows and typed composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Category.Entry001
