import SFT.InformationScience.NoiseGrammar
open SFT.InformationScience.NoiseGrammar
namespace NoiseReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted correction cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted correction cause generality addition) := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk source received action error detection predecessors correction cause generality addition =>
    cases source <;> cases received <;> cases action <;> cases error <;> cases detection <;> cases predecessors
    · exact sourceDecisionMatchesCriteria0 correction cause generality addition
    · exact sourceDecisionMatchesCriteria1 correction cause generality addition
    · exact sourceDecisionMatchesCriteria2 correction cause generality addition
    · exact sourceDecisionMatchesCriteria3 correction cause generality addition
    · exact sourceDecisionMatchesCriteria4 correction cause generality addition
    · exact sourceDecisionMatchesCriteria5 correction cause generality addition
    · exact sourceDecisionMatchesCriteria6 correction cause generality addition
    · exact sourceDecisionMatchesCriteria7 correction cause generality addition
    · exact sourceDecisionMatchesCriteria8 correction cause generality addition
    · exact sourceDecisionMatchesCriteria9 correction cause generality addition
    · exact sourceDecisionMatchesCriteria10 correction cause generality addition
    · exact sourceDecisionMatchesCriteria11 correction cause generality addition
    · exact sourceDecisionMatchesCriteria12 correction cause generality addition
    · exact sourceDecisionMatchesCriteria13 correction cause generality addition
    · exact sourceDecisionMatchesCriteria14 correction cause generality addition
    · exact sourceDecisionMatchesCriteria15 correction cause generality addition
    · exact sourceDecisionMatchesCriteria16 correction cause generality addition
    · exact sourceDecisionMatchesCriteria17 correction cause generality addition
    · exact sourceDecisionMatchesCriteria18 correction cause generality addition
    · exact sourceDecisionMatchesCriteria19 correction cause generality addition
    · exact sourceDecisionMatchesCriteria20 correction cause generality addition
    · exact sourceDecisionMatchesCriteria21 correction cause generality addition
    · exact sourceDecisionMatchesCriteria22 correction cause generality addition
    · exact sourceDecisionMatchesCriteria23 correction cause generality addition
    · exact sourceDecisionMatchesCriteria24 correction cause generality addition
    · exact sourceDecisionMatchesCriteria25 correction cause generality addition
    · exact sourceDecisionMatchesCriteria26 correction cause generality addition
    · exact sourceDecisionMatchesCriteria27 correction cause generality addition
    · exact sourceDecisionMatchesCriteria28 correction cause generality addition
    · exact sourceDecisionMatchesCriteria29 correction cause generality addition
    · exact sourceDecisionMatchesCriteria30 correction cause generality addition
    · exact sourceDecisionMatchesCriteria31 correction cause generality addition
    · exact sourceDecisionMatchesCriteria32 correction cause generality addition
    · exact sourceDecisionMatchesCriteria33 correction cause generality addition
    · exact sourceDecisionMatchesCriteria34 correction cause generality addition
    · exact sourceDecisionMatchesCriteria35 correction cause generality addition
    · exact sourceDecisionMatchesCriteria36 correction cause generality addition
    · exact sourceDecisionMatchesCriteria37 correction cause generality addition
    · exact sourceDecisionMatchesCriteria38 correction cause generality addition
    · exact sourceDecisionMatchesCriteria39 correction cause generality addition
    · exact sourceDecisionMatchesCriteria40 correction cause generality addition
    · exact sourceDecisionMatchesCriteria41 correction cause generality addition
    · exact sourceDecisionMatchesCriteria42 correction cause generality addition
    · exact sourceDecisionMatchesCriteria43 correction cause generality addition
    · exact sourceDecisionMatchesCriteria44 correction cause generality addition
    · exact sourceDecisionMatchesCriteria45 correction cause generality addition
    · exact sourceDecisionMatchesCriteria46 correction cause generality addition
    · exact sourceDecisionMatchesCriteria47 correction cause generality addition
    · exact sourceDecisionMatchesCriteria48 correction cause generality addition
    · exact sourceDecisionMatchesCriteria49 correction cause generality addition
    · exact sourceDecisionMatchesCriteria50 correction cause generality addition
    · exact sourceDecisionMatchesCriteria51 correction cause generality addition
    · exact sourceDecisionMatchesCriteria52 correction cause generality addition
    · exact sourceDecisionMatchesCriteria53 correction cause generality addition
    · exact sourceDecisionMatchesCriteria54 correction cause generality addition
    · exact sourceDecisionMatchesCriteria55 correction cause generality addition
    · exact sourceDecisionMatchesCriteria56 correction cause generality addition
    · exact sourceDecisionMatchesCriteria57 correction cause generality addition
    · exact sourceDecisionMatchesCriteria58 correction cause generality addition
    · exact sourceDecisionMatchesCriteria59 correction cause generality addition
    · exact sourceDecisionMatchesCriteria60 correction cause generality addition
    · exact sourceDecisionMatchesCriteria61 correction cause generality addition
    · exact sourceDecisionMatchesCriteria62 correction cause generality addition
    · exact sourceDecisionMatchesCriteria63 correction cause generality addition
#print axioms NoiseReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (correction : SFT.InformationScience.NoiseGrammar.Correction) (cause : SFT.InformationScience.NoiseGrammar.Cause) (generality : SFT.InformationScience.NoiseGrammar.Generality) (addition : SFT.InformationScience.NoiseGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted correction cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted correction cause generality addition) = survivor := by
  cases correction <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk source received action error detection predecessors correction cause generality addition =>
    cases source <;> cases received <;> cases action <;> cases error <;> cases detection <;> cases predecessors
    · exact uniqueCriteriaSurvivor0 correction cause generality addition
    · exact uniqueCriteriaSurvivor1 correction cause generality addition
    · exact uniqueCriteriaSurvivor2 correction cause generality addition
    · exact uniqueCriteriaSurvivor3 correction cause generality addition
    · exact uniqueCriteriaSurvivor4 correction cause generality addition
    · exact uniqueCriteriaSurvivor5 correction cause generality addition
    · exact uniqueCriteriaSurvivor6 correction cause generality addition
    · exact uniqueCriteriaSurvivor7 correction cause generality addition
    · exact uniqueCriteriaSurvivor8 correction cause generality addition
    · exact uniqueCriteriaSurvivor9 correction cause generality addition
    · exact uniqueCriteriaSurvivor10 correction cause generality addition
    · exact uniqueCriteriaSurvivor11 correction cause generality addition
    · exact uniqueCriteriaSurvivor12 correction cause generality addition
    · exact uniqueCriteriaSurvivor13 correction cause generality addition
    · exact uniqueCriteriaSurvivor14 correction cause generality addition
    · exact uniqueCriteriaSurvivor15 correction cause generality addition
    · exact uniqueCriteriaSurvivor16 correction cause generality addition
    · exact uniqueCriteriaSurvivor17 correction cause generality addition
    · exact uniqueCriteriaSurvivor18 correction cause generality addition
    · exact uniqueCriteriaSurvivor19 correction cause generality addition
    · exact uniqueCriteriaSurvivor20 correction cause generality addition
    · exact uniqueCriteriaSurvivor21 correction cause generality addition
    · exact uniqueCriteriaSurvivor22 correction cause generality addition
    · exact uniqueCriteriaSurvivor23 correction cause generality addition
    · exact uniqueCriteriaSurvivor24 correction cause generality addition
    · exact uniqueCriteriaSurvivor25 correction cause generality addition
    · exact uniqueCriteriaSurvivor26 correction cause generality addition
    · exact uniqueCriteriaSurvivor27 correction cause generality addition
    · exact uniqueCriteriaSurvivor28 correction cause generality addition
    · exact uniqueCriteriaSurvivor29 correction cause generality addition
    · exact uniqueCriteriaSurvivor30 correction cause generality addition
    · exact uniqueCriteriaSurvivor31 correction cause generality addition
    · exact uniqueCriteriaSurvivor32 correction cause generality addition
    · exact uniqueCriteriaSurvivor33 correction cause generality addition
    · exact uniqueCriteriaSurvivor34 correction cause generality addition
    · exact uniqueCriteriaSurvivor35 correction cause generality addition
    · exact uniqueCriteriaSurvivor36 correction cause generality addition
    · exact uniqueCriteriaSurvivor37 correction cause generality addition
    · exact uniqueCriteriaSurvivor38 correction cause generality addition
    · exact uniqueCriteriaSurvivor39 correction cause generality addition
    · exact uniqueCriteriaSurvivor40 correction cause generality addition
    · exact uniqueCriteriaSurvivor41 correction cause generality addition
    · exact uniqueCriteriaSurvivor42 correction cause generality addition
    · exact uniqueCriteriaSurvivor43 correction cause generality addition
    · exact uniqueCriteriaSurvivor44 correction cause generality addition
    · exact uniqueCriteriaSurvivor45 correction cause generality addition
    · exact uniqueCriteriaSurvivor46 correction cause generality addition
    · exact uniqueCriteriaSurvivor47 correction cause generality addition
    · exact uniqueCriteriaSurvivor48 correction cause generality addition
    · exact uniqueCriteriaSurvivor49 correction cause generality addition
    · exact uniqueCriteriaSurvivor50 correction cause generality addition
    · exact uniqueCriteriaSurvivor51 correction cause generality addition
    · exact uniqueCriteriaSurvivor52 correction cause generality addition
    · exact uniqueCriteriaSurvivor53 correction cause generality addition
    · exact uniqueCriteriaSurvivor54 correction cause generality addition
    · exact uniqueCriteriaSurvivor55 correction cause generality addition
    · exact uniqueCriteriaSurvivor56 correction cause generality addition
    · exact uniqueCriteriaSurvivor57 correction cause generality addition
    · exact uniqueCriteriaSurvivor58 correction cause generality addition
    · exact uniqueCriteriaSurvivor59 correction cause generality addition
    · exact uniqueCriteriaSurvivor60 correction cause generality addition
    · exact uniqueCriteriaSurvivor61 correction cause generality addition
    · exact uniqueCriteriaSurvivor62 correction cause generality addition
    · exact uniqueCriteriaSurvivor63 correction cause generality addition
#print axioms NoiseReplay.uniqueCriteriaSurvivor
end NoiseReplay
