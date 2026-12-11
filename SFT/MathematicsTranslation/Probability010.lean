import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-CONFIDENCE-CREDIBLE-REGION-010"
  title := "Confidence and credible-region correspondence"
  statement := "A confidence or credible-region correspondence is a complete candidate region selected by a preregistered exact coverage or evidence rule with all exclusions retained."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-ESTIMATION-SUFFICIENT-RECORD-009"]
  generationRule := "Generate the complete eight-axis PROB-010 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-010 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "preregistered-exact-region-rule"
  exactResult := "PROB-010 uniquely retains preregistered-exact-region-rule, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["A confidence or credible-region correspondence is a complete candidate region selected by a preregistered exact coverage or evidence rule with all exclusions retained.", "the preregistered half-maximum region for three held labels in four trials retains exactly the half and three-quarter candidates"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the preregistered half-maximum region for three held labels in four trials retains exactly the half and three-quarter candidates",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns confidence and credible-region correspondence."
  derivation := "A confidence or credible-region correspondence is a complete candidate region selected by a preregistered exact coverage or evidence rule with all exclusions retained."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["confidence and credible-region correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry010
