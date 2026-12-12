import SFT.MathematicsTranslation.RelationalSupportCommon
namespace SFT.MathematicsTranslation.RelationalSupport.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-INFO-REL-CAUSAL-FLOW-012"
  title := "Information flow on causal paths"
  statement := "Information flow retains every directed source-terminal path, transition and observation class; terminal association alone cannot establish a causal path."
  dependencies := ["SFT-INFO-CODE-COMPLETENESS-018", "SFT-INFO-REL-PARTIAL-DECOMPOSITION-011"]
  generationRule := "Generate the complete eight-axis REL-012 product before observation access."
  grammarBoundary := "Every positive finite REL-012 joint row, restriction, class, path, representation record and registered successor boundary."
  dimensions := dimensions "complete-directed-path-custody"
  exactResult := "REL-012 uniquely retains complete-directed-path-custody, complete relational custody, root forcing, post-registry observation and no extra rule."
  laws := ["Information flow retains every directed source-terminal path, transition and observation class; terminal association alone cannot establish a causal path.", "both directed source-terminal paths are retained and removing one middle transition leaves exactly the other path"]
  inductionBase := "The least relation contains one joint row, its coordinate projections, identity restriction and retained provenance."
  inductionStep := "Appending one coordinate, joint row, condition, path or representation form preserves prior records and generates every new relational cell exactly once."
  boundaryExclusions := ["no axiom, imported probability distribution, logarithmic formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden joint row, signed-information premise, likelihood allocation or fitted causal threshold", "no semantic meaning, cryptographic secrecy or physical mechanism imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","both directed source-terminal paths are retained and removing one middle transition leaves exactly the other path",observed⟩, ⟨"complete-relational-census","Every joint row, projection, restriction, class, path and representation record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns information flow on causal paths and forbids omission or duplicate ownership."
  derivation := "Information flow retains every directed source-terminal path, transition and observation class; terminal association alone cannot establish a causal path."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact relational witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite relational grammar; semantic meaning, stochastic measures and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["information flow on causal paths"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RelationalSupport.Entry012
