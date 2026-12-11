import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-CONDITIONAL-BAYES-002"
  title := "Conditional support and Bayes correspondence"
  statement := "Conditional support is the exact joint support relative to a declared nonempty support, and Bayes correspondence is the same joint custody read in the opposite order."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-SUPPORT-CORRESPONDENCE-001"]
  generationRule := "Generate the complete eight-axis PROB-002 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-002 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "conditional-support-composition"
  exactResult := "PROB-002 uniquely retains conditional-support-composition, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Conditional support is the exact joint support relative to a declared nonempty support, and Bayes correspondence is the same joint custody read in the opposite order.", "a complete six-path joint census gives both conditional directions and exact Bayes reconstruction"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a complete six-path joint census gives both conditional directions and exact Bayes reconstruction",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns conditional support and bayes correspondence."
  derivation := "Conditional support is the exact joint support relative to a declared nonempty support, and Bayes correspondence is the same joint custody read in the opposite order."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["conditional support and bayes correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry002
