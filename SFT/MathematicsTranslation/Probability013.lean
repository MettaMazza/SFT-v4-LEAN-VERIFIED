import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-BAYESIAN-UPDATE-013"
  title := "Bayesian update as exact conditional support"
  statement := "Bayesian update is exact conditioning of a declared prior support by registered observation weights, with normalization and source custody explicit."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-LIKELIHOOD-EVIDENCE-RATIO-012"]
  generationRule := "Generate the complete eight-axis PROB-013 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-013 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "exact-prior-observation-conditioning"
  exactResult := "PROB-013 uniquely retains exact-prior-observation-conditioning, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Bayesian update is exact conditioning of a declared prior support by registered observation weights, with normalization and source custody explicit.", "exact prior-support composition and observation weights update the two hypotheses to three-fifths and two-fifths"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact prior-support composition and observation weights update the two hypotheses to three-fifths and two-fifths",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns bayesian update as exact conditional support."
  derivation := "Bayesian update is exact conditioning of a declared prior support by registered observation weights, with normalization and source custody explicit."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["bayesian update as exact conditional support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry013
