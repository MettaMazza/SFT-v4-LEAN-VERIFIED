import SFT.MathematicsTranslation.LearningFormsCommon
import SFT.MathematicsTranslation.LearningObservations
namespace SFT.MathematicsTranslation.LearningForms.Entry003
def group := "LEARNX"
def slug := "exact-loss-and-risk-as-parts-of-a-finite-whole"
def observed : Bool := LearningObservations.observation 3
def spec : LawSpec where
  claimId := "SFT-COMP-LEARNX-LOSS-RISK-003"
  title := "Exact loss and risk as parts of a finite whole"
  statement := "Loss counts exact retained disagreement events and risk is that count as a reduced part of the complete evaluation whole; floating surrogates and hidden weighting are excluded."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SECX-COMPLETENESS-025", "SFT-COMP-LEARN-CLASSIFICATION-PREDICTION-001", "SFT-COMP-LEARNX-HYPOTHESIS-FAMILY-002"]
  generationRule := "Generate the complete eight-axis LEARNX-003 product before observation access."
  grammarBoundary := "Every positive finite LEARNX-003 example, target, hypothesis, update, evaluation support, trace and registered application boundary."
  dimensions := dimensions "exact-loss-risk-part"
  exactResult := "LEARNX-003 uniquely retains exact-loss-risk-part, complete learning custody, root forcing, post-registry execution and no extra rule."
  laws := ["Loss counts exact retained disagreement events and risk is that count as a reduced part of the complete evaluation whole; floating surrogates and hidden weighting are excluded.", "exact_loss_risk"]
  inductionBase := "The least learner contains one identified example, one generated hypothesis and one retained evaluation."
  inductionStep := "Adding one example, feature, target, hypothesis, update or environment state preserves prior identities and generates every new lawful learning relation exactly once."
  boundaryExclusions := ["no axiom, pretrained consensus model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden training row, target label, branch, randomness, hyperparameter or oracle", "no favorable benchmark or opaque prediction substitutes for complete learning evidence", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-learning-execution","exact_loss_risk",observed⟩, ⟨"complete-learning-census","Every declared example, hypothesis, update, prediction and evaluation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns exact loss and risk as parts of a finite whole and forbids omission or duplicate ownership."
  derivation := "Loss counts exact retained disagreement events and risk is that count as a reduced part of the complete evaluation whole; floating surrogates and hidden weighting are excluded."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact learning execution and reject four adverse controls."
  limitations := "The claim closes only its declared generated support; application systems and quantum learners remain explicit handoffs."
  correspondenceTerms := ["exact loss and risk as parts of a finite whole"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.LearningForms.Entry003
