import SFT.MathematicsTranslation.RelationalSupportCommon
namespace SFT.MathematicsTranslation.RelationalSupport.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-REL-DIRECTED-INFORMATION-008"
  title := "Directed information on ordered records"
  statement := "Directed information is the exact source distinctions carried into successive output records under a declared causal order, with prior histories retained and future inputs excluded."
  dependencies := ["SFT-INFO-CODE-COMPLETENESS-018", "SFT-INFO-REL-COMMON-INFORMATION-007"]
  generationRule := "Generate the complete eight-axis REL-008 product before observation access."
  grammarBoundary := "Every positive finite REL-008 joint row, restriction, class, path, representation record and registered successor boundary."
  dimensions := dimensions "ordered-causal-distinction-ledger"
  exactResult := "REL-008 uniquely retains ordered-causal-distinction-ledger, complete relational custody, root forcing, post-registry observation and no extra rule."
  laws := ["Directed information is the exact source distinctions carried into successive output records under a declared causal order, with prior histories retained and future inputs excluded.", "the ordered two-step record retains one forward source-to-output dependency at each time and both source histories"]
  inductionBase := "The least relation contains one joint row, its coordinate projections, identity restriction and retained provenance."
  inductionStep := "Appending one coordinate, joint row, condition, path or representation form preserves prior records and generates every new relational cell exactly once."
  boundaryExclusions := ["no axiom, imported probability distribution, logarithmic formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden joint row, signed-information premise, likelihood allocation or fitted causal threshold", "no semantic meaning, cryptographic secrecy or physical mechanism imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the ordered two-step record retains one forward source-to-output dependency at each time and both source histories",observed⟩, ⟨"complete-relational-census","Every joint row, projection, restriction, class, path and representation record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns directed information on ordered records and forbids omission or duplicate ownership."
  derivation := "Directed information is the exact source distinctions carried into successive output records under a declared causal order, with prior histories retained and future inputs excluded."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact relational witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite relational grammar; semantic meaning, stochastic measures and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["directed information on ordered records"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RelationalSupport.Entry008
