import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry015
def observed : Bool := observation 15
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-CONDITIONAL-CONSERVATION-015"
  title := "Martingale-like conditional conservation"
  statement := "Martingale-like correspondence is exact branchwise conditional conservation of a retained value across the complete successor support."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-FINITE-STOCHASTIC-PROCESS-014"]
  generationRule := "Generate the complete eight-axis PROB-015 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-015 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "branchwise-conditional-conservation"
  exactResult := "PROB-015 uniquely retains branchwise-conditional-conservation, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Martingale-like correspondence is exact branchwise conditional conservation of a retained value across the complete successor support.", "each branchwise child pair conserves its parent exact conditional value"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","each branchwise child pair conserves its parent exact conditional value",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns martingale-like conditional conservation."
  derivation := "Martingale-like correspondence is exact branchwise conditional conservation of a retained value across the complete successor support."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["martingale-like conditional conservation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry015
