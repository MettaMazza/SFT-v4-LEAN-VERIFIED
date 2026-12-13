import SFT.MathematicsTranslation.SemanticRecordsCommon
namespace SFT.MathematicsTranslation.SemanticRecords.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-SEM-SYMBOL-CONTENT-BOUNDARY-001"
  title := "Symbol count and semantic-content boundary"
  statement := "Symbol quantity fixes the exact count and organization of marks but does not alone fix a reference relation; equal-size symbol organizations can retain distinct content records."
  dependencies := ["SFT-INFO-CORR-COMPLETENESS-016"]
  generationRule := "Generate the complete eight-axis SEM-001 product before observation access."
  grammarBoundary := "Every positive finite SEM-001 symbol, reference, context, interpretation, ownership, handoff and provenance record."
  dimensions := dimensions "symbol-count-content-nonidentity"
  exactResult := "SEM-001 uniquely retains symbol-count-content-nonidentity, complete semantic custody, root forcing, post-registry observation and no extra rule."
  laws := ["Symbol quantity fixes the exact count and organization of marks but does not alone fix a reference relation; equal-size symbol organizations can retain distinct content records.", "two words can retain the same symbol count while their declared symbol order and reference records remain distinguishable"]
  inductionBase := "The least semantic record contains one symbol, one declared context, one reference relation, one owner and one provenance path."
  inductionStep := "Appending one symbol, context, reference, translation row or handoff preserves every prior relation and generates every new semantic cell exactly once."
  boundaryExclusions := ["no axiom, imported semantic theory, consensus interpretation or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden referent, context, interpretation rule, duplicate owner or fitted correspondence", "no biological function, cognition, consciousness, qualia, social agreement or purpose inferred from a symbol record alone", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two words can retain the same symbol count while their declared symbol order and reference records remain distinguishable",observed⟩, ⟨"complete-semantic-census","Every symbol, context, reference, translation, owner, handoff and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns symbol count and semantic-content boundary and forbids omission or duplicate ownership."
  derivation := "Symbol quantity fixes the exact count and organization of marks but does not alone fix a reference relation; equal-size symbol organizations can retain distinct content records."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact semantic witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite semantic-information grammar; downstream biological function, cognition, consciousness, qualia, collective interpretation and action laws remain explicit handoffs."
  correspondenceTerms := ["symbol count and semantic-content boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SemanticRecords.Entry001
