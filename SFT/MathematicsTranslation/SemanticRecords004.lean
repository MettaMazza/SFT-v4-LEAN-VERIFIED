import SFT.MathematicsTranslation.SemanticRecordsCommon
namespace SFT.MathematicsTranslation.SemanticRecords.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-SEM-BIOLOGICAL-HANDOFF-004"
  title := "Biological information ownership handoff"
  statement := "Information Science owns the exact sequence, code and provenance record; Biology owns whether that record participates in replication, regulation, metabolism, phenotype or selection."
  dependencies := ["SFT-INFO-CORR-COMPLETENESS-016", "SFT-INFO-SEM-CONTEXT-DISTINGUISHABILITY-003"]
  generationRule := "Generate the complete eight-axis SEM-004 product before observation access."
  grammarBoundary := "Every positive finite SEM-004 symbol, reference, context, interpretation, ownership, handoff and provenance record."
  dimensions := dimensions "sequence-record-biology-handoff"
  exactResult := "SEM-004 uniquely retains sequence-record-biology-handoff, complete semantic custody, root forcing, post-registry observation and no extra rule."
  laws := ["Information Science owns the exact sequence, code and provenance record; Biology owns whether that record participates in replication, regulation, metabolism, phenotype or selection.", "the information owner retains the biological sequence and provenance record while functional consequence remains a separately named Biology handoff"]
  inductionBase := "The least semantic record contains one symbol, one declared context, one reference relation, one owner and one provenance path."
  inductionStep := "Appending one symbol, context, reference, translation row or handoff preserves every prior relation and generates every new semantic cell exactly once."
  boundaryExclusions := ["no axiom, imported semantic theory, consensus interpretation or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden referent, context, interpretation rule, duplicate owner or fitted correspondence", "no biological function, cognition, consciousness, qualia, social agreement or purpose inferred from a symbol record alone", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the information owner retains the biological sequence and provenance record while functional consequence remains a separately named Biology handoff",observed⟩, ⟨"complete-semantic-census","Every symbol, context, reference, translation, owner, handoff and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns biological information ownership handoff and forbids omission or duplicate ownership."
  derivation := "Information Science owns the exact sequence, code and provenance record; Biology owns whether that record participates in replication, regulation, metabolism, phenotype or selection."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact semantic witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite semantic-information grammar; downstream biological function, cognition, consciousness, qualia, collective interpretation and action laws remain explicit handoffs."
  correspondenceTerms := ["biological information ownership handoff"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SemanticRecords.Entry004
