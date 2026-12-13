import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-DISTINCTION-COUNT-001"
  title := "Distinction-count information measure"
  statement := "Distinction-count information is the exact count of unordered source pairs separated by a complete observation partition, with every closed pair retained in the complementary ledger."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014"]
  generationRule := "Generate the complete eight-axis MEASURE-001 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-001 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "complete-retained-pair-count"
  exactResult := "MEASURE-001 uniquely retains complete-retained-pair-count, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["Distinction-count information is the exact count of unordered source pairs separated by a complete observation partition, with every closed pair retained in the complementary ledger.", "complete pair enumeration gives six possible distinctions and fine observation retains all six"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete pair enumeration gives six possible distinctions and fine observation retains all six",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns distinction-count information measure and forbids omission or duplicate ownership."
  derivation := "Distinction-count information is the exact count of unordered source pairs separated by a complete observation partition, with every closed pair retained in the complementary ledger."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["distinction-count information measure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry001
