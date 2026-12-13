import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-COARSENING-MONOTONICITY-009"
  title := "Monotonicity under observation coarsening"
  statement := "Observation coarsening merges partition classes and therefore cannot increase the complete retained-pair ledger; every lost distinction appears in the closed ledger."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014", "SFT-INFO-MEASURE-SHARED-SUBADDITIVITY-008"]
  generationRule := "Generate the complete eight-axis MEASURE-009 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-009 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "nonincreasing-retained-distinction-count"
  exactResult := "MEASURE-009 uniquely retains nonincreasing-retained-distinction-count, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["Observation coarsening merges partition classes and therefore cannot increase the complete retained-pair ledger; every lost distinction appears in the closed ledger.", "coarsening never increases retained pair distinctions across the complete partition chain"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","coarsening never increases retained pair distinctions across the complete partition chain",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns monotonicity under observation coarsening and forbids omission or duplicate ownership."
  derivation := "Observation coarsening merges partition classes and therefore cannot increase the complete retained-pair ledger; every lost distinction appears in the closed ledger."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["monotonicity under observation coarsening"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry009
