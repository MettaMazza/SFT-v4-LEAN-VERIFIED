import SFT.MathematicsTranslation.LearningFormsCommon
import SFT.MathematicsTranslation.LearningObservations
namespace SFT.MathematicsTranslation.LearningForms.Entry010
def group := "LEARNX"
def slug := "classification-and-decision-boundary-computation"
def observed : Bool := LearningObservations.observation 10
def spec : LawSpec where
  claimId := "SFT-COMP-LEARNX-CLASSIFICATION-010"
  title := "Classification and decision-boundary computation"
  statement := "Classification applies one generated decision relation to every input and retains its boundary, label, trace, correct rows and errors; an output label without this custody is not a learned law."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SECX-COMPLETENESS-025", "SFT-COMP-LEARN-CLASSIFICATION-PREDICTION-001", "SFT-COMP-LEARNX-PAC-CORRESPONDENCE-009"]
  generationRule := "Generate the complete eight-axis LEARNX-010 product before observation access."
  grammarBoundary := "Every positive finite LEARNX-010 example, target, hypothesis, update, evaluation support, trace and registered application boundary."
  dimensions := dimensions "decision-boundary-classifier"
  exactResult := "LEARNX-010 uniquely retains decision-boundary-classifier, complete learning custody, root forcing, post-registry execution and no extra rule."
  laws := ["Classification applies one generated decision relation to every input and retains its boundary, label, trace, correct rows and errors; an output label without this custody is not a learned law.", "classification"]
  inductionBase := "The least learner contains one identified example, one generated hypothesis and one retained evaluation."
  inductionStep := "Adding one example, feature, target, hypothesis, update or environment state preserves prior identities and generates every new lawful learning relation exactly once."
  boundaryExclusions := ["no axiom, pretrained consensus model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden training row, target label, branch, randomness, hyperparameter or oracle", "no favorable benchmark or opaque prediction substitutes for complete learning evidence", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-learning-execution","classification",observed⟩, ⟨"complete-learning-census","Every declared example, hypothesis, update, prediction and evaluation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns classification and decision-boundary computation and forbids omission or duplicate ownership."
  derivation := "Classification applies one generated decision relation to every input and retains its boundary, label, trace, correct rows and errors; an output label without this custody is not a learned law."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact learning execution and reject four adverse controls."
  limitations := "The claim closes only its declared generated support; application systems and quantum learners remain explicit handoffs."
  correspondenceTerms := ["classification and decision-boundary computation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.LearningForms.Entry010
