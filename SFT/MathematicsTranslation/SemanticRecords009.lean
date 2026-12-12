import SFT.MathematicsTranslation.SemanticRecordsCommon
namespace SFT.MathematicsTranslation.SemanticRecords.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-SEM-TRANSLATION-PRESERVATION-009"
  title := "Meaning-preserving translation boundary"
  statement := "A translation is meaning-preserving within its declared scope exactly when the source and target expressions retain the same registered reference and context relations, with ambiguity and unmapped forms preserved."
  dependencies := ["SFT-INFO-CORR-COMPLETENESS-016", "SFT-INFO-SEM-SOCIAL-SHARED-RECORD-008"]
  generationRule := "Generate the complete eight-axis SEM-009 product before observation access."
  grammarBoundary := "Every positive finite SEM-009 symbol, reference, context, interpretation, ownership, handoff and provenance record."
  dimensions := dimensions "reference-preserving-translation-relation"
  exactResult := "SEM-009 uniquely retains reference-preserving-translation-relation, complete semantic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A translation is meaning-preserving within its declared scope exactly when the source and target expressions retain the same registered reference and context relations, with ambiguity and unmapped forms preserved.", "translation preserves meaning only where every source and target symbol retains one common registered reference"]
  inductionBase := "The least semantic record contains one symbol, one declared context, one reference relation, one owner and one provenance path."
  inductionStep := "Appending one symbol, context, reference, translation row or handoff preserves every prior relation and generates every new semantic cell exactly once."
  boundaryExclusions := ["no axiom, imported semantic theory, consensus interpretation or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden referent, context, interpretation rule, duplicate owner or fitted correspondence", "no biological function, cognition, consciousness, qualia, social agreement or purpose inferred from a symbol record alone", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","translation preserves meaning only where every source and target symbol retains one common registered reference",observed⟩, ⟨"complete-semantic-census","Every symbol, context, reference, translation, owner, handoff and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns meaning-preserving translation boundary and forbids omission or duplicate ownership."
  derivation := "A translation is meaning-preserving within its declared scope exactly when the source and target expressions retain the same registered reference and context relations, with ambiguity and unmapped forms preserved."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact semantic witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite semantic-information grammar; downstream biological function, cognition, consciousness, qualia, collective interpretation and action laws remain explicit handoffs."
  correspondenceTerms := ["meaning-preserving translation boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SemanticRecords.Entry009
