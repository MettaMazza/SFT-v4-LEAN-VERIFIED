import SFT.MathematicsTranslation.LearningFormsCommon
import SFT.MathematicsTranslation.LearningObservations
namespace SFT.MathematicsTranslation.LearningForms.Entry006
def group := "LEARNX"
def slug := "generalization-as-unseen-support-preservation"
def observed : Bool := LearningObservations.observation 6
def spec : LawSpec where
  claimId := "SFT-COMP-LEARNX-GENERALIZATION-006"
  title := "Generalization as unseen-support preservation"
  statement := "Generalization is the preservation of the registered target relation on unseen generated support, measured separately from training performance with every favorable and adverse row retained."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SECX-COMPLETENESS-025", "SFT-COMP-LEARN-GENERALIZATION-001", "SFT-COMP-LEARNX-EMPIRICAL-RISK-005"]
  generationRule := "Generate the complete eight-axis LEARNX-006 product before observation access."
  grammarBoundary := "Every positive finite LEARNX-006 example, target, hypothesis, update, evaluation support, trace and registered application boundary."
  dimensions := dimensions "unseen-support-preservation"
  exactResult := "LEARNX-006 uniquely retains unseen-support-preservation, complete learning custody, root forcing, post-registry execution and no extra rule."
  laws := ["Generalization is the preservation of the registered target relation on unseen generated support, measured separately from training performance with every favorable and adverse row retained.", "generalization"]
  inductionBase := "The least learner contains one identified example, one generated hypothesis and one retained evaluation."
  inductionStep := "Adding one example, feature, target, hypothesis, update or environment state preserves prior identities and generates every new lawful learning relation exactly once."
  boundaryExclusions := ["no axiom, pretrained consensus model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden training row, target label, branch, randomness, hyperparameter or oracle", "no favorable benchmark or opaque prediction substitutes for complete learning evidence", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-learning-execution","generalization",observed⟩, ⟨"complete-learning-census","Every declared example, hypothesis, update, prediction and evaluation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns generalization as unseen-support preservation and forbids omission or duplicate ownership."
  derivation := "Generalization is the preservation of the registered target relation on unseen generated support, measured separately from training performance with every favorable and adverse row retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact learning execution and reject four adverse controls."
  limitations := "The claim closes only its declared generated support; application systems and quantum learners remain explicit handoffs."
  correspondenceTerms := ["generalization as unseen-support preservation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.LearningForms.Entry006
