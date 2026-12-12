import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry015
def observed : Bool := observation 15
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-UNIT-CUSTODY-015"
  title := "Measure conversion and unit custody"
  statement := "Information-unit conversion is admitted only by exact equality of complete supports; the alphabet base and position width remain attached so numerically equal support counts do not erase units."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014", "SFT-INFO-MEASURE-MULTISCALE-014"]
  generationRule := "Generate the complete eight-axis MEASURE-015 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-015 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "equal-support-unit-labelled-conversion"
  exactResult := "MEASURE-015 uniquely retains equal-support-unit-labelled-conversion, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["Information-unit conversion is admitted only by exact equality of complete supports; the alphabet base and position width remain attached so numerically equal support counts do not erase units.", "one base-eight position and three two-label positions carry the same eight-form support with units retained"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","one base-eight position and three two-label positions carry the same eight-form support with units retained",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns measure conversion and unit custody and forbids omission or duplicate ownership."
  derivation := "Information-unit conversion is admitted only by exact equality of complete supports; the alphabet base and position width remain attached so numerically equal support counts do not erase units."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["measure conversion and unit custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry015
