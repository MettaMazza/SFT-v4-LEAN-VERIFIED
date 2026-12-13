import SFT.MathematicsTranslation.RelationalSupportCommon
namespace SFT.MathematicsTranslation.RelationalSupport.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-REL-CHAIN-RULE-004"
  title := "Chain rule for retained information"
  statement := "The information chain rule is the one-to-one decomposition of complete joint support into first-coordinate forms and each form's conditional continuation support."
  dependencies := ["SFT-INFO-CODE-COMPLETENESS-018", "SFT-INFO-REL-MUTUAL-SHARED-003"]
  generationRule := "Generate the complete eight-axis REL-004 product before observation access."
  grammarBoundary := "Every positive finite REL-004 joint row, restriction, class, path, representation record and registered successor boundary."
  dimensions := dimensions "joint-as-marginal-conditional-composition"
  exactResult := "REL-004 uniquely retains joint-as-marginal-conditional-composition, complete relational custody, root forcing, post-registry observation and no extra rule."
  laws := ["The information chain rule is the one-to-one decomposition of complete joint support into first-coordinate forms and each form's conditional continuation support.", "two first-coordinate forms each with two conditional continuations generate exactly four joint forms"]
  inductionBase := "The least relation contains one joint row, its coordinate projections, identity restriction and retained provenance."
  inductionStep := "Appending one coordinate, joint row, condition, path or representation form preserves prior records and generates every new relational cell exactly once."
  boundaryExclusions := ["no axiom, imported probability distribution, logarithmic formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden joint row, signed-information premise, likelihood allocation or fitted causal threshold", "no semantic meaning, cryptographic secrecy or physical mechanism imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two first-coordinate forms each with two conditional continuations generate exactly four joint forms",observed⟩, ⟨"complete-relational-census","Every joint row, projection, restriction, class, path and representation record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns chain rule for retained information and forbids omission or duplicate ownership."
  derivation := "The information chain rule is the one-to-one decomposition of complete joint support into first-coordinate forms and each form's conditional continuation support."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact relational witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite relational grammar; semantic meaning, stochastic measures and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["chain rule for retained information"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RelationalSupport.Entry004
