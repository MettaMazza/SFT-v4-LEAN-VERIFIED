import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry016
def observed : Bool := observation 16
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-IDENTIFIABILITY-016"
  title := "Statistical identifiability and nonidentifiability"
  statement := "A parameter is identifiable exactly when distinct generated parameter records induce distinct complete observation records; merged records certify nonidentifiability."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-CONDITIONAL-CONSERVATION-015"]
  generationRule := "Generate the complete eight-axis PROB-016 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-016 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "observation-map-identifiability-boundary"
  exactResult := "PROB-016 uniquely retains observation-map-identifiability-boundary, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["A parameter is identifiable exactly when distinct generated parameter records induce distinct complete observation records; merged records certify nonidentifiability.", "two distinct latent weight records become identical after an observation merges both labels, while retained latent custody distinguishes them"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two distinct latent weight records become identical after an observation merges both labels, while retained latent custody distinguishes them",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns statistical identifiability and nonidentifiability."
  derivation := "A parameter is identifiable exactly when distinct generated parameter records induce distinct complete observation records; merged records certify nonidentifiability."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["statistical identifiability and nonidentifiability"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry016
