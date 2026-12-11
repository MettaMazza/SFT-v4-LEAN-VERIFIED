import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-SUPPORT-CORRESPONDENCE-001"
  title := "Exact support-based probability correspondence"
  statement := "Probability correspondence is the exact retained weight or count ratio of an event inside a completely generated support; it does not assert ontic randomness."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008"]
  generationRule := "Generate the complete eight-axis PROB-001 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-001 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "exact-support-count-ratio"
  exactResult := "PROB-001 uniquely retains exact-support-count-ratio, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Probability correspondence is the exact retained weight or count ratio of an event inside a completely generated support; it does not assert ontic randomness.", "two retained labels among a complete four-label support carry exact support fraction one-half"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two retained labels among a complete four-label support carry exact support fraction one-half",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact support-based probability correspondence."
  derivation := "Probability correspondence is the exact retained weight or count ratio of an event inside a completely generated support; it does not assert ontic randomness."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["exact support-based probability correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry001
