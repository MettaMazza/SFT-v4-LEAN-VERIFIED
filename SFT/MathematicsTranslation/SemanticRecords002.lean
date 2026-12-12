import SFT.MathematicsTranslation.SemanticRecordsCommon
namespace SFT.MathematicsTranslation.SemanticRecords.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-SEM-REFERENCE-INTERPRETATION-002"
  title := "Reference and interpretation record"
  statement := "A semantic reference is an exact registered relation among a symbol, context, interpretation rule and referent; absent relation records force structural empty-One and halt inference."
  dependencies := ["SFT-INFO-CORR-COMPLETENESS-016", "SFT-INFO-SEM-SYMBOL-CONTENT-BOUNDARY-001"]
  generationRule := "Generate the complete eight-axis SEM-002 product before observation access."
  grammarBoundary := "Every positive finite SEM-002 symbol, reference, context, interpretation, ownership, handoff and provenance record."
  dimensions := dimensions "complete-symbol-context-reference-record"
  exactResult := "SEM-002 uniquely retains complete-symbol-context-reference-record, complete semantic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A semantic reference is an exact registered relation among a symbol, context, interpretation rule and referent; absent relation records force structural empty-One and halt inference.", "a reference is determined only by the complete symbol-context-interpretation record and an unregistered context returns structural empty-One"]
  inductionBase := "The least semantic record contains one symbol, one declared context, one reference relation, one owner and one provenance path."
  inductionStep := "Appending one symbol, context, reference, translation row or handoff preserves every prior relation and generates every new semantic cell exactly once."
  boundaryExclusions := ["no axiom, imported semantic theory, consensus interpretation or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden referent, context, interpretation rule, duplicate owner or fitted correspondence", "no biological function, cognition, consciousness, qualia, social agreement or purpose inferred from a symbol record alone", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a reference is determined only by the complete symbol-context-interpretation record and an unregistered context returns structural empty-One",observed⟩, ⟨"complete-semantic-census","Every symbol, context, reference, translation, owner, handoff and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns reference and interpretation record and forbids omission or duplicate ownership."
  derivation := "A semantic reference is an exact registered relation among a symbol, context, interpretation rule and referent; absent relation records force structural empty-One and halt inference."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact semantic witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite semantic-information grammar; downstream biological function, cognition, consciousness, qualia, collective interpretation and action laws remain explicit handoffs."
  correspondenceTerms := ["reference and interpretation record"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SemanticRecords.Entry002
