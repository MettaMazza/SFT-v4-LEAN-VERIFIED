import SFT.MathematicsTranslation.SemanticRecordsCommon
namespace SFT.MathematicsTranslation.SemanticRecords.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-SEM-CROSS-DOMAIN-PROVENANCE-011"
  title := "Cross-domain provenance and nonduplication"
  statement := "Every cross-domain semantic result retains one derivation owner, explicit handoff dependencies and a single provenance path, preventing omission, duplicate closure or silent substitution across branches."
  dependencies := ["SFT-INFO-CORR-COMPLETENESS-016", "SFT-INFO-SEM-PRAGMATIC-ACTION-BOUNDARY-010"]
  generationRule := "Generate the complete eight-axis SEM-011 product before observation access."
  grammarBoundary := "Every positive finite SEM-011 symbol, reference, context, interpretation, ownership, handoff and provenance record."
  dimensions := dimensions "single-owner-semantic-provenance-ledger"
  exactResult := "SEM-011 uniquely retains single-owner-semantic-provenance-ledger, complete semantic custody, root forcing, post-registry observation and no extra rule."
  laws := ["Every cross-domain semantic result retains one derivation owner, explicit handoff dependencies and a single provenance path, preventing omission, duplicate closure or silent substitution across branches.", "each semantic boundary has one declared owner and one provenance path without duplicating biological, cognitive, conscious, social or pragmatic laws"]
  inductionBase := "The least semantic record contains one symbol, one declared context, one reference relation, one owner and one provenance path."
  inductionStep := "Appending one symbol, context, reference, translation row or handoff preserves every prior relation and generates every new semantic cell exactly once."
  boundaryExclusions := ["no axiom, imported semantic theory, consensus interpretation or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden referent, context, interpretation rule, duplicate owner or fitted correspondence", "no biological function, cognition, consciousness, qualia, social agreement or purpose inferred from a symbol record alone", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","each semantic boundary has one declared owner and one provenance path without duplicating biological, cognitive, conscious, social or pragmatic laws",observed⟩, ⟨"complete-semantic-census","Every symbol, context, reference, translation, owner, handoff and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns cross-domain provenance and nonduplication and forbids omission or duplicate ownership."
  derivation := "Every cross-domain semantic result retains one derivation owner, explicit handoff dependencies and a single provenance path, preventing omission, duplicate closure or silent substitution across branches."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact semantic witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite semantic-information grammar; downstream biological function, cognition, consciousness, qualia, collective interpretation and action laws remain explicit handoffs."
  correspondenceTerms := ["cross-domain provenance and nonduplication"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SemanticRecords.Entry011
