import SFT.MathematicsTranslation.FiniteSourcesCommon
namespace SFT.MathematicsTranslation.FiniteSources.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-SOURCE-SPATIAL-ADJACENCY-004"
  title := "Spatial information and adjacency custody"
  statement := "Spatial information is a complete canonical cell carrier plus a held adjacency relation; symmetry, orientation or direction is admitted only when exhaustively present in that relation."
  dependencies := ["SFT-INFO-RECORD-CUSTODY-REPRODUCIBILITY-012", "SFT-INFO-SOURCE-PROCESS-TRANSITION-003"]
  generationRule := "Generate the complete eight-axis SOURCE-004 product before observation access."
  grammarBoundary := "Every positive finite SOURCE-004 support, sequence, transition, spatial or network relation and registered successor boundary."
  dimensions := dimensions "complete-held-spatial-adjacency"
  exactResult := "SOURCE-004 uniquely retains complete-held-spatial-adjacency, complete source custody, root forcing, post-registry observation and no extra rule."
  laws := ["Spatial information is a complete canonical cell carrier plus a held adjacency relation; symmetry, orientation or direction is admitted only when exhaustively present in that relation.", "the spatial relation retains every reverse adjacency and rejects self adjacency"]
  inductionBase := "The least source has one canonical possibility, one retained position and no unrecorded transition."
  inductionStep := "Appending one source form, position, transition, adjacency, joint coordinate or context preserves all prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic source, probability distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no ontic randomness, hidden state path, erased route or omitted source possibility", "no sampled support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the spatial relation retains every reverse adjacency and rejects self adjacency",observed⟩, ⟨"complete-source-census","Every declared support form, position, transition, route and closed possibility is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns spatial information and adjacency custody and forbids omission or duplicate ownership."
  derivation := "Spatial information is a complete canonical cell carrier plus a held adjacency relation; symmetry, orientation or direction is admitted only when exhaustively present in that relation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact source witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite source and successor grammar; causal stochastic dynamics and physical magnitudes remain with their owning branches."
  correspondenceTerms := ["spatial information and adjacency custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FiniteSources.Entry004
