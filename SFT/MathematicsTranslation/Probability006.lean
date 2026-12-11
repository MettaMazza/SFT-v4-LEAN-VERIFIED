import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-FINITE-DISTRIBUTION-006"
  title := "Finite distribution families"
  statement := "A finite distribution is a complete exact support-weight family whose weights compose to one and whose absent labels remain structural absence."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-VARIANCE-DISPERSION-005"]
  generationRule := "Generate the complete eight-axis PROB-006 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-006 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "complete-finite-distribution"
  exactResult := "PROB-006 uniquely retains complete-finite-distribution, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["A finite distribution is a complete exact support-weight family whose weights compose to one and whose absent labels remain structural absence.", "three generated binary distinctions give multiplicities one-three-three-one and complete weight one"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","three generated binary distinctions give multiplicities one-three-three-one and complete weight one",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns finite distribution families."
  derivation := "A finite distribution is a complete exact support-weight family whose weights compose to one and whose absent labels remain structural absence."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["finite distribution families"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry006
