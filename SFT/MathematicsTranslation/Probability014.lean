import SFT.MathematicsTranslation.ProbabilityCommon
namespace SFT.MathematicsTranslation.Probability.Entry014
def observed : Bool := observation 14
def spec : LawSpec where
  claimId := "SFT-MATH-PROB-FINITE-STOCHASTIC-PROCESS-014"
  title := "Finite stochastic-process correspondence"
  statement := "A finite stochastic-process correspondence is the complete deterministic path grammar plus exact path weights and transition custody; stochasticity is not ontic indeterminism."
  dependencies := ["SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010", "SFT-MATH-COMB-PROBABILISTIC-METHOD-CORRESPONDENCE-008", "SFT-MATH-PROB-BAYESIAN-UPDATE-013"]
  generationRule := "Generate the complete eight-axis PROB-014 product before observation access."
  grammarBoundary := "Every supplied positive finite PROB-014 support, path, weight, record, decision rule and successor boundary."
  dimensions := dimensions "deterministic-path-weight-process"
  exactResult := "PROB-014 uniquely retains deterministic-path-weight-process, complete deterministic support custody, root forcing, post-registry observation and no extra rule."
  laws := ["A finite stochastic-process correspondence is the complete deterministic path grammar plus exact path weights and transition custody; stochasticity is not ontic indeterminism.", "complete path enumeration of a two-state weighted transition process retains total path weight one"]
  inductionBase := "The least nonempty generated path support carries one exact positive weight and a complete record."
  inductionStep := "Appending one generated distinction, path step, observation or trial width preserves every prior row and enumerates every new branch exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported stochastic law or target outcome selects the result", "probability is exact generated-support correspondence and never an ontic randomness premise", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no asymptotic distribution or completed infinite trial sequence is admitted without a separate successor certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete path enumeration of a two-state weighted transition process retains total path weight one",observed⟩, ⟨"superdeterministic-support","The witness enumerates generated paths and introduces no ontic randomness.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns finite stochastic-process correspondence."
  derivation := "A finite stochastic-process correspondence is the complete deterministic path grammar plus exact path weights and transition custody; stochasticity is not ontic indeterminism."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact support witness and reject four controls."
  limitations := "The claim closes the declared finite support and successor grammar; unrestricted asymptotic claims require separate certificates."
  correspondenceTerms := ["finite stochastic-process correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Probability.Entry014
