import SFT.MathematicsTranslation.RelationalSupportCommon
namespace SFT.MathematicsTranslation.RelationalSupport.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-REL-CONDITIONAL-INDEPENDENCE-006"
  title := "Conditional independence support"
  statement := "Two coordinates are conditionally independent exactly when, inside every held condition class, their complete joint support equals the ordered product of their restricted projections."
  dependencies := ["SFT-INFO-CODE-COMPLETENESS-018", "SFT-INFO-REL-DATA-PROCESSING-005"]
  generationRule := "Generate the complete eight-axis REL-006 product before observation access."
  grammarBoundary := "Every positive finite REL-006 joint row, restriction, class, path, representation record and registered successor boundary."
  dimensions := dimensions "held-condition-product-factorization"
  exactResult := "REL-006 uniquely retains held-condition-product-factorization, complete relational custody, root forcing, post-registry observation and no extra rule."
  laws := ["Two coordinates are conditionally independent exactly when, inside every held condition class, their complete joint support equals the ordered product of their restricted projections.", "inside each held third-coordinate class the first two coordinates retain the complete four-pair product"]
  inductionBase := "The least relation contains one joint row, its coordinate projections, identity restriction and retained provenance."
  inductionStep := "Appending one coordinate, joint row, condition, path or representation form preserves prior records and generates every new relational cell exactly once."
  boundaryExclusions := ["no axiom, imported probability distribution, logarithmic formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden joint row, signed-information premise, likelihood allocation or fitted causal threshold", "no semantic meaning, cryptographic secrecy or physical mechanism imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","inside each held third-coordinate class the first two coordinates retain the complete four-pair product",observed⟩, ⟨"complete-relational-census","Every joint row, projection, restriction, class, path and representation record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns conditional independence support and forbids omission or duplicate ownership."
  derivation := "Two coordinates are conditionally independent exactly when, inside every held condition class, their complete joint support equals the ordered product of their restricted projections."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact relational witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite relational grammar; semantic meaning, stochastic measures and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["conditional independence support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RelationalSupport.Entry006
