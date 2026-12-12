import SFT.MathematicsTranslation.LearningFormsCommon
import SFT.MathematicsTranslation.LearningObservations
namespace SFT.MathematicsTranslation.LearningForms.Entry004
def group := "LEARNX"
def slug := "training,-validation-and-held-out-observation-custody"
def observed : Bool := LearningObservations.observation 4
def spec : LawSpec where
  claimId := "SFT-COMP-LEARNX-HELD-OUT-CUSTODY-004"
  title := "Training, validation and held-out observation custody"
  statement := "Training, validation and held-out supports are disjoint identity ledgers frozen before their respective observations; no target row migrates between roles after results are opened."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SECX-COMPLETENESS-025", "SFT-COMP-LEARN-GENERALIZATION-001", "SFT-COMP-LEARNX-LOSS-RISK-003"]
  generationRule := "Generate the complete eight-axis LEARNX-004 product before observation access."
  grammarBoundary := "Every positive finite LEARNX-004 example, target, hypothesis, update, evaluation support, trace and registered application boundary."
  dimensions := dimensions "disjoint-training-validation-test-custody"
  exactResult := "LEARNX-004 uniquely retains disjoint-training-validation-test-custody, complete learning custody, root forcing, post-registry execution and no extra rule."
  laws := ["Training, validation and held-out supports are disjoint identity ledgers frozen before their respective observations; no target row migrates between roles after results are opened.", "held_out_custody"]
  inductionBase := "The least learner contains one identified example, one generated hypothesis and one retained evaluation."
  inductionStep := "Adding one example, feature, target, hypothesis, update or environment state preserves prior identities and generates every new lawful learning relation exactly once."
  boundaryExclusions := ["no axiom, pretrained consensus model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden training row, target label, branch, randomness, hyperparameter or oracle", "no favorable benchmark or opaque prediction substitutes for complete learning evidence", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-learning-execution","held_out_custody",observed⟩, ⟨"complete-learning-census","Every declared example, hypothesis, update, prediction and evaluation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns training, validation and held-out observation custody and forbids omission or duplicate ownership."
  derivation := "Training, validation and held-out supports are disjoint identity ledgers frozen before their respective observations; no target row migrates between roles after results are opened."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact learning execution and reject four adverse controls."
  limitations := "The claim closes only its declared generated support; application systems and quantum learners remain explicit handoffs."
  correspondenceTerms := ["training, validation and held-out observation custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.LearningForms.Entry004
