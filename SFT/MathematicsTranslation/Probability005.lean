import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-VARIANCE-DISPERSION-005"
  title := "Variance and dispersion without negative magnitudes"
  statement := "Dispersion accumulates squared positive held distances from the exact centre; no negative magnitude is admitted."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-EXPECTATION-004"]
  generationRule := "Generate the complete eight-axis PROB-005 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-005 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "held-distance-dispersion"
  exactResult := "PROB-005 uniquely retains held-distance-dispersion, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Dispersion accumulates squared positive held distances from the exact centre; no negative magnitude is admitted.", "squared held distances from five-halves under equal quarter weights give dispersion five-fourths without negative magnitude"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","squared held distances from five-halves under equal quarter weights give dispersion five-fourths without negative magnitude",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns variance and dispersion without negative magnitudes."
  derivation := "Dispersion accumulates squared positive held distances from the exact centre; no negative magnitude is admitted."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["variance and dispersion without negative magnitudes"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry005
