import SFT.InformationScience.ClassicalGrammar
open SFT.InformationScience.ClassicalGrammar
namespace ClassicalReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk support classical observation parts meaning resolution transformation normalization generality addition =>
    cases support <;> cases classical <;> cases observation <;> cases parts <;> cases meaning <;> cases resolution
    · exact sourceDecisionMatchesCriteria0 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria1 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria2 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria3 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria4 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria5 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria6 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria7 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria8 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria9 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria10 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria11 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria12 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria13 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria14 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria15 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria16 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria17 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria18 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria19 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria20 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria21 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria22 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria23 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria24 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria25 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria26 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria27 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria28 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria29 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria30 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria31 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria32 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria33 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria34 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria35 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria36 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria37 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria38 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria39 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria40 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria41 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria42 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria43 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria44 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria45 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria46 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria47 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria48 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria49 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria50 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria51 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria52 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria53 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria54 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria55 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria56 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria57 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria58 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria59 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria60 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria61 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria62 transformation normalization generality addition
    · exact sourceDecisionMatchesCriteria63 transformation normalization generality addition
#print axioms ClassicalReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (transformation : SFT.InformationScience.ClassicalGrammar.Transformation) (normalization : SFT.InformationScience.ClassicalGrammar.Normalization) (generality : SFT.InformationScience.ClassicalGrammar.Generality) (addition : SFT.InformationScience.ClassicalGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted transformation normalization generality addition) = survivor := by
  cases transformation <;> cases normalization <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk support classical observation parts meaning resolution transformation normalization generality addition =>
    cases support <;> cases classical <;> cases observation <;> cases parts <;> cases meaning <;> cases resolution
    · exact uniqueCriteriaSurvivor0 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor1 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor2 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor3 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor4 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor5 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor6 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor7 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor8 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor9 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor10 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor11 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor12 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor13 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor14 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor15 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor16 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor17 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor18 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor19 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor20 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor21 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor22 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor23 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor24 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor25 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor26 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor27 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor28 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor29 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor30 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor31 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor32 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor33 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor34 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor35 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor36 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor37 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor38 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor39 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor40 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor41 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor42 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor43 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor44 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor45 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor46 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor47 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor48 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor49 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor50 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor51 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor52 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor53 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor54 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor55 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor56 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor57 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor58 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor59 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor60 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor61 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor62 transformation normalization generality addition
    · exact uniqueCriteriaSurvivor63 transformation normalization generality addition
#print axioms ClassicalReplay.uniqueCriteriaSurvivor
end ClassicalReplay
