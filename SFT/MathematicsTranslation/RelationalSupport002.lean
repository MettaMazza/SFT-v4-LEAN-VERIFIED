import SFT.MathematicsTranslation.RelationalSupportCommon
namespace SFT.MathematicsTranslation.RelationalSupport.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-REL-CONDITIONAL-RESTRICTION-002"
  title := "Conditional information by exact restriction"
  statement := "Conditional information is the exact support remaining after restricting a complete joint record to one explicitly held condition; no conditional probability is presumed."
  dependencies := ["SFT-INFO-CODE-COMPLETENESS-018", "SFT-INFO-REL-JOINT-SUPPORT-001"]
  generationRule := "Generate the complete eight-axis REL-002 product before observation access."
  grammarBoundary := "Every positive finite REL-002 joint row, restriction, class, path, representation record and registered successor boundary."
  dimensions := dimensions "held-condition-support-restriction"
  exactResult := "REL-002 uniquely retains held-condition-support-restriction, complete relational custody, root forcing, post-registry observation and no extra rule."
  laws := ["Conditional information is the exact support remaining after restricting a complete joint record to one explicitly held condition; no conditional probability is presumed.", "restriction to second-coordinate L retains exactly the two compatible joint rows and one held condition"]
  inductionBase := "The least relation contains one joint row, its coordinate projections, identity restriction and retained provenance."
  inductionStep := "Appending one coordinate, joint row, condition, path or representation form preserves prior records and generates every new relational cell exactly once."
  boundaryExclusions := ["no axiom, imported probability distribution, logarithmic formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden joint row, signed-information premise, likelihood allocation or fitted causal threshold", "no semantic meaning, cryptographic secrecy or physical mechanism imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","restriction to second-coordinate L retains exactly the two compatible joint rows and one held condition",observed⟩, ⟨"complete-relational-census","Every joint row, projection, restriction, class, path and representation record is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns conditional information by exact restriction and forbids omission or duplicate ownership."
  derivation := "Conditional information is the exact support remaining after restricting a complete joint record to one explicitly held condition; no conditional probability is presumed."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact relational witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite relational grammar; semantic meaning, stochastic measures and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["conditional information by exact restriction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RelationalSupport.Entry002
