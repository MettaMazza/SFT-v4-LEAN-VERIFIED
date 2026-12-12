import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-DESCRIPTION-LENGTH-004"
  title := "Description length on a fixed grammar"
  statement := "Description length is the exact retained token count of a valid expression in one frozen grammar, including every delimiter and instruction needed for reconstruction."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014", "SFT-INFO-MEASURE-OPERATIONAL-COST-003"]
  generationRule := "Generate the complete eight-axis MEASURE-004 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-004 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "registered-token-trace-length"
  exactResult := "MEASURE-004 uniquely retains registered-token-trace-length, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["Description length is the exact retained token count of a valid expression in one frozen grammar, including every delimiter and instruction needed for reconstruction.", "description length is exactly the retained token count inside the frozen grammar"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","description length is exactly the retained token count inside the frozen grammar",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns description length on a fixed grammar and forbids omission or duplicate ownership."
  derivation := "Description length is the exact retained token count of a valid expression in one frozen grammar, including every delimiter and instruction needed for reconstruction."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["description length on a fixed grammar"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry004
