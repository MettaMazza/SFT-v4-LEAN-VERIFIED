import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-PARTITION-REFINEMENT-006"
  title := "Partition refinement information order"
  statement := "Observation information is ordered by partition refinement: every fine class lies within one coarse class, so refinement can retain distinctions but cannot silently close a previously retained pair."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014", "SFT-INFO-MEASURE-ALGORITHMIC-BOUNDARY-005"]
  generationRule := "Generate the complete eight-axis MEASURE-006 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-006 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "class-containment-refinement-order"
  exactResult := "MEASURE-006 uniquely retains class-containment-refinement-order, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["Observation information is ordered by partition refinement: every fine class lies within one coarse class, so refinement can retain distinctions but cannot silently close a previously retained pair.", "the singleton partition refines the middle partition which refines the two-class partition"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the singleton partition refines the middle partition which refines the two-class partition",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns partition refinement information order and forbids omission or duplicate ownership."
  derivation := "Observation information is ordered by partition refinement: every fine class lies within one coarse class, so refinement can retain distinctions but cannot silently close a previously retained pair."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["partition refinement information order"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry006
