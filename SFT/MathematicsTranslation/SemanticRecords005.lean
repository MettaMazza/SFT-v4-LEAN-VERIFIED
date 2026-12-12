import SFT.MathematicsTranslation.SemanticRecordsCommon
namespace SFT.MathematicsTranslation.SemanticRecords.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-SEM-GENETIC-CORRESPONDENCE-005"
  title := "Genetic representation correspondence"
  statement := "A four-symbol genetic alphabet corresponds exactly to the complete length-two words over the two forced fibre labels when encoding and decoding preserve every symbol and order position."
  dependencies := ["SFT-INFO-CORR-COMPLETENESS-016", "SFT-INFO-SEM-BIOLOGICAL-HANDOFF-004"]
  generationRule := "Generate the complete eight-axis SEM-005 product before observation access."
  grammarBoundary := "Every positive finite SEM-005 symbol, reference, context, interpretation, ownership, handoff and provenance record."
  dimensions := dimensions "four-symbol-two-fibre-bijection"
  exactResult := "SEM-005 uniquely retains four-symbol-two-fibre-bijection, complete semantic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A four-symbol genetic alphabet corresponds exactly to the complete length-two words over the two forced fibre labels when encoding and decoding preserve every symbol and order position.", "the four registered genetic symbols correspond bijectively to the four complete length-two Fold words and reconstruct exactly"]
  inductionBase := "The least semantic record contains one symbol, one declared context, one reference relation, one owner and one provenance path."
  inductionStep := "Appending one symbol, context, reference, translation row or handoff preserves every prior relation and generates every new semantic cell exactly once."
  boundaryExclusions := ["no axiom, imported semantic theory, consensus interpretation or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden referent, context, interpretation rule, duplicate owner or fitted correspondence", "no biological function, cognition, consciousness, qualia, social agreement or purpose inferred from a symbol record alone", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the four registered genetic symbols correspond bijectively to the four complete length-two Fold words and reconstruct exactly",observed⟩, ⟨"complete-semantic-census","Every symbol, context, reference, translation, owner, handoff and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns genetic representation correspondence and forbids omission or duplicate ownership."
  derivation := "A four-symbol genetic alphabet corresponds exactly to the complete length-two words over the two forced fibre labels when encoding and decoding preserve every symbol and order position."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact semantic witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite semantic-information grammar; downstream biological function, cognition, consciousness, qualia, collective interpretation and action laws remain explicit handoffs."
  correspondenceTerms := ["genetic representation correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SemanticRecords.Entry005
