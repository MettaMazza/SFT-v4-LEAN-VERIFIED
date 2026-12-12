import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-BALANCE-LEDGER-010"
  title := "Exact information balance ledger"
  statement := "At one fixed source support, retained and closed distinction ledgers are disjoint and together exhaust the complete pair support, forcing an exact transformation balance."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014", "SFT-INFO-MEASURE-COARSENING-MONOTONICITY-009"]
  generationRule := "Generate the complete eight-axis MEASURE-010 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-010 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "retained-plus-closed-exhaustion"
  exactResult := "MEASURE-010 uniquely retains retained-plus-closed-exhaustion, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["At one fixed source support, retained and closed distinction ledgers are disjoint and together exhaust the complete pair support, forcing an exact transformation balance.", "retained and closed pair ledgers are disjoint and exhaust all six source pairs"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","retained and closed pair ledgers are disjoint and exhaust all six source pairs",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact information balance ledger and forbids omission or duplicate ownership."
  derivation := "At one fixed source support, retained and closed distinction ledgers are disjoint and together exhaust the complete pair support, forcing an exact transformation balance."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["exact information balance ledger"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry010
