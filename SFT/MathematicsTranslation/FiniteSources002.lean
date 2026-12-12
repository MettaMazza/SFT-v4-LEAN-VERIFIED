import SFT.MathematicsTranslation.FiniteSourcesCommon
namespace SFT.MathematicsTranslation.FiniteSources.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-SOURCE-SEQUENCE-ORDER-002"
  title := "Sequence information and retained order"
  statement := "Sequence information is a complete successor-indexed source record; equal values at different positions remain distinct occurrences and permutation changes the ordered record."
  dependencies := ["SFT-INFO-RECORD-CUSTODY-REPRODUCIBILITY-012", "SFT-INFO-SOURCE-SUPPORT-001"]
  generationRule := "Generate the complete eight-axis SOURCE-002 product before observation access."
  grammarBoundary := "Every positive finite SOURCE-002 support, sequence, transition, spatial or network relation and registered successor boundary."
  dimensions := dimensions "complete-position-labelled-sequence"
  exactResult := "SOURCE-002 uniquely retains complete-position-labelled-sequence, complete source custody, root forcing, post-registry observation and no extra rule."
  laws := ["Sequence information is a complete successor-indexed source record; equal values at different positions remain distinct occurrences and permutation changes the ordered record.", "sequence records preserve all three values and distinguish their two generated orders"]
  inductionBase := "The least source has one canonical possibility, one retained position and no unrecorded transition."
  inductionStep := "Appending one source form, position, transition, adjacency, joint coordinate or context preserves all prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic source, probability distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no ontic randomness, hidden state path, erased route or omitted source possibility", "no sampled support or unregistered completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","sequence records preserve all three values and distinguish their two generated orders",observed⟩, ⟨"complete-source-census","Every declared support form, position, transition, route and closed possibility is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns sequence information and retained order and forbids omission or duplicate ownership."
  derivation := "Sequence information is a complete successor-indexed source record; equal values at different positions remain distinct occurrences and permutation changes the ordered record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact source witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite source and successor grammar; causal stochastic dynamics and physical magnitudes remain with their owning branches."
  correspondenceTerms := ["sequence information and retained order"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FiniteSources.Entry002
