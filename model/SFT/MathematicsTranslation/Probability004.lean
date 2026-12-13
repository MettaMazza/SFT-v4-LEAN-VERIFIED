import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-EXPECTATION-004"
  title := "Expectation as exact support accumulation"
  statement := "Expectation is the exact finite accumulation of each generated value with its retained support weight."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-INDEPENDENCE-FACTORIZATION-003"]
  generationRule := "Generate the complete eight-axis PROB-004 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-004 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "exact-weighted-expectation"
  exactResult := "PROB-004 uniquely retains exact-weighted-expectation, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Expectation is the exact finite accumulation of each generated value with its retained support weight.", "exact support accumulation of one two three four under equal quarter weights is five-halves"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact support accumulation of one two three four under equal quarter weights is five-halves",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns expectation as exact support accumulation."
  derivation := "Expectation is the exact finite accumulation of each generated value with its retained support weight."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["expectation as exact support accumulation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry004
