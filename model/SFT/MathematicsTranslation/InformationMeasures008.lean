import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-SHARED-SUBADDITIVITY-008"
  title := "Subadditivity under shared support"
  statement := "For restricted joint support, a complete pair of marginal descriptions reconstructs each joint form, so the least joint discrimination cost cannot exceed their combined retained costs."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014", "SFT-INFO-MEASURE-PRODUCT-ADDITIVITY-007"]
  generationRule := "Generate the complete eight-axis MEASURE-008 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-008 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "joint-cost-bounded-by-marginal-costs"
  exactResult := "MEASURE-008 uniquely retains joint-cost-bounded-by-marginal-costs, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["For restricted joint support, a complete pair of marginal descriptions reconstructs each joint form, so the least joint discrimination cost cannot exceed their combined retained costs.", "a two-cell dependent joint support needs one distinction, not more than the two marginal distinctions"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a two-cell dependent joint support needs one distinction, not more than the two marginal distinctions",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns subadditivity under shared support and forbids omission or duplicate ownership."
  derivation := "For restricted joint support, a complete pair of marginal descriptions reconstructs each joint form, so the least joint discrimination cost cannot exceed their combined retained costs."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["subadditivity under shared support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry008
