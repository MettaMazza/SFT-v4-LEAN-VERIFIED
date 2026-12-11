import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-CENTRAL-LIMIT-ENCLOSURE-008"
  title := "Central-limit enclosure correspondence"
  statement := "Central-limit correspondence is admitted only through exact finite count families and certified rational tail enclosures; no Gaussian or irrational scalar selects the result."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-LARGE-COUNT-007"]
  generationRule := "Generate the complete eight-axis PROB-008 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-008 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "exact-central-tail-enclosure"
  exactResult := "PROB-008 uniquely retains exact-central-tail-enclosure, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Central-limit correspondence is admitted only through exact finite count families and certified rational tail enclosures; no Gaussian or irrational scalar selects the result.", "the exact two-extreme tail of each generated symmetric count family obeys the registered one-over-width enclosure"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact two-extreme tail of each generated symmetric count family obeys the registered one-over-width enclosure",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns central-limit enclosure correspondence."
  derivation := "Central-limit correspondence is admitted only through exact finite count families and certified rational tail enclosures; no Gaussian or irrational scalar selects the result."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["central-limit enclosure correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry008
