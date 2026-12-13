import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-INDEPENDENCE-FACTORIZATION-003"
  title := "Independence and factorization witnesses"
  statement := "Independence correspondence holds when complete joint-support enumeration equals the exact product of the retained marginal supports."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-CONDITIONAL-BAYES-002"]
  generationRule := "Generate the complete eight-axis PROB-003 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-003 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "complete-product-factorization"
  exactResult := "PROB-003 uniquely retains complete-product-factorization, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Independence correspondence holds when complete joint-support enumeration equals the exact product of the retained marginal supports.", "the complete two-by-three word support factorizes joint one-sixth into marginals one-half and one-third"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete two-by-three word support factorizes joint one-sixth into marginals one-half and one-third",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns independence and factorization witnesses."
  derivation := "Independence correspondence holds when complete joint-support enumeration equals the exact product of the retained marginal supports."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["independence and factorization witnesses"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry003
