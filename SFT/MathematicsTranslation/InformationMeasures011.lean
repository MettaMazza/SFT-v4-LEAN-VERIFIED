import SFT.MathematicsTranslation.InformationMeasuresCommon
namespace SFT.MathematicsTranslation.InformationMeasures.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-MEASURE-RELATIVE-011"
  title := "Relative information between observations"
  statement := "Relative information from one observation to its refinement is exactly the source-pair distinctions retained by the refinement but closed by the coarser observation."
  dependencies := ["SFT-INFO-SOURCE-COMPLETENESS-014", "SFT-INFO-MEASURE-BALANCE-LEDGER-010"]
  generationRule := "Generate the complete eight-axis MEASURE-011 product before observation access."
  grammarBoundary := "Every positive finite MEASURE-011 support, partition, description grammar, unit record and registered successor boundary."
  dimensions := dimensions "refinement-restored-distinction-ledger"
  exactResult := "MEASURE-011 uniquely retains refinement-restored-distinction-ledger, complete measure custody, root forcing, post-registry observation and no extra rule."
  laws := ["Relative information from one observation to its refinement is exactly the source-pair distinctions retained by the refinement but closed by the coarser observation.", "relative information from coarse to fine is exactly the distinctions restored by refinement"]
  inductionBase := "The least measure has one canonical source form, structural absence of nonidentity pairs and one retained unit record."
  inductionStep := "Appending one source form, observation class, description token, product position or scale preserves all prior ledgers and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported entropy formula, logarithmic continuum or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unregistered grammar, universal-complexity oracle, hidden unit conversion or fitted threshold", "no sampled partition support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","relative information from coarse to fine is exactly the distinctions restored by refinement",observed⟩, ⟨"complete-measure-census","Every declared support, pair, partition, program, scale and unit row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns relative information between observations and forbids omission or duplicate ownership."
  derivation := "Relative information from one observation to its refinement is exactly the source-pair distinctions retained by the refinement but closed by the coarser observation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact information-measure witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite measure and successor grammar; unrestricted universal description complexity and physical magnitudes remain explicit boundaries."
  correspondenceTerms := ["relative information between observations"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationMeasures.Entry011
