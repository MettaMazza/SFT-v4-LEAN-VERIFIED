import SFT.InformationScience.MutualGrammar
open SFT.InformationScience.MutualGrammar
namespace MutualReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk support observations marginals joint conditional mutualBit factorization cause generality addition =>
    cases support <;> cases observations <;> cases marginals <;> cases joint <;> cases conditional <;> cases mutualBit
    · exact sourceDecisionMatchesCriteria0 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria1 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria2 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria3 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria4 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria5 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria6 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria7 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria8 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria9 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria10 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria11 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria12 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria13 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria14 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria15 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria16 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria17 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria18 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria19 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria20 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria21 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria22 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria23 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria24 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria25 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria26 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria27 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria28 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria29 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria30 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria31 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria32 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria33 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria34 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria35 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria36 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria37 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria38 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria39 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria40 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria41 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria42 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria43 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria44 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria45 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria46 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria47 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria48 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria49 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria50 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria51 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria52 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria53 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria54 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria55 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria56 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria57 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria58 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria59 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria60 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria61 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria62 factorization cause generality addition
    · exact sourceDecisionMatchesCriteria63 factorization cause generality addition
#print axioms MutualReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (factorization : SFT.InformationScience.MutualGrammar.Factorization) (cause : SFT.InformationScience.MutualGrammar.Cause) (generality : SFT.InformationScience.MutualGrammar.Generality) (addition : SFT.InformationScience.MutualGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted factorization cause generality addition) = survivor := by
  cases factorization <;> cases cause <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk support observations marginals joint conditional mutualBit factorization cause generality addition =>
    cases support <;> cases observations <;> cases marginals <;> cases joint <;> cases conditional <;> cases mutualBit
    · exact uniqueCriteriaSurvivor0 factorization cause generality addition
    · exact uniqueCriteriaSurvivor1 factorization cause generality addition
    · exact uniqueCriteriaSurvivor2 factorization cause generality addition
    · exact uniqueCriteriaSurvivor3 factorization cause generality addition
    · exact uniqueCriteriaSurvivor4 factorization cause generality addition
    · exact uniqueCriteriaSurvivor5 factorization cause generality addition
    · exact uniqueCriteriaSurvivor6 factorization cause generality addition
    · exact uniqueCriteriaSurvivor7 factorization cause generality addition
    · exact uniqueCriteriaSurvivor8 factorization cause generality addition
    · exact uniqueCriteriaSurvivor9 factorization cause generality addition
    · exact uniqueCriteriaSurvivor10 factorization cause generality addition
    · exact uniqueCriteriaSurvivor11 factorization cause generality addition
    · exact uniqueCriteriaSurvivor12 factorization cause generality addition
    · exact uniqueCriteriaSurvivor13 factorization cause generality addition
    · exact uniqueCriteriaSurvivor14 factorization cause generality addition
    · exact uniqueCriteriaSurvivor15 factorization cause generality addition
    · exact uniqueCriteriaSurvivor16 factorization cause generality addition
    · exact uniqueCriteriaSurvivor17 factorization cause generality addition
    · exact uniqueCriteriaSurvivor18 factorization cause generality addition
    · exact uniqueCriteriaSurvivor19 factorization cause generality addition
    · exact uniqueCriteriaSurvivor20 factorization cause generality addition
    · exact uniqueCriteriaSurvivor21 factorization cause generality addition
    · exact uniqueCriteriaSurvivor22 factorization cause generality addition
    · exact uniqueCriteriaSurvivor23 factorization cause generality addition
    · exact uniqueCriteriaSurvivor24 factorization cause generality addition
    · exact uniqueCriteriaSurvivor25 factorization cause generality addition
    · exact uniqueCriteriaSurvivor26 factorization cause generality addition
    · exact uniqueCriteriaSurvivor27 factorization cause generality addition
    · exact uniqueCriteriaSurvivor28 factorization cause generality addition
    · exact uniqueCriteriaSurvivor29 factorization cause generality addition
    · exact uniqueCriteriaSurvivor30 factorization cause generality addition
    · exact uniqueCriteriaSurvivor31 factorization cause generality addition
    · exact uniqueCriteriaSurvivor32 factorization cause generality addition
    · exact uniqueCriteriaSurvivor33 factorization cause generality addition
    · exact uniqueCriteriaSurvivor34 factorization cause generality addition
    · exact uniqueCriteriaSurvivor35 factorization cause generality addition
    · exact uniqueCriteriaSurvivor36 factorization cause generality addition
    · exact uniqueCriteriaSurvivor37 factorization cause generality addition
    · exact uniqueCriteriaSurvivor38 factorization cause generality addition
    · exact uniqueCriteriaSurvivor39 factorization cause generality addition
    · exact uniqueCriteriaSurvivor40 factorization cause generality addition
    · exact uniqueCriteriaSurvivor41 factorization cause generality addition
    · exact uniqueCriteriaSurvivor42 factorization cause generality addition
    · exact uniqueCriteriaSurvivor43 factorization cause generality addition
    · exact uniqueCriteriaSurvivor44 factorization cause generality addition
    · exact uniqueCriteriaSurvivor45 factorization cause generality addition
    · exact uniqueCriteriaSurvivor46 factorization cause generality addition
    · exact uniqueCriteriaSurvivor47 factorization cause generality addition
    · exact uniqueCriteriaSurvivor48 factorization cause generality addition
    · exact uniqueCriteriaSurvivor49 factorization cause generality addition
    · exact uniqueCriteriaSurvivor50 factorization cause generality addition
    · exact uniqueCriteriaSurvivor51 factorization cause generality addition
    · exact uniqueCriteriaSurvivor52 factorization cause generality addition
    · exact uniqueCriteriaSurvivor53 factorization cause generality addition
    · exact uniqueCriteriaSurvivor54 factorization cause generality addition
    · exact uniqueCriteriaSurvivor55 factorization cause generality addition
    · exact uniqueCriteriaSurvivor56 factorization cause generality addition
    · exact uniqueCriteriaSurvivor57 factorization cause generality addition
    · exact uniqueCriteriaSurvivor58 factorization cause generality addition
    · exact uniqueCriteriaSurvivor59 factorization cause generality addition
    · exact uniqueCriteriaSurvivor60 factorization cause generality addition
    · exact uniqueCriteriaSurvivor61 factorization cause generality addition
    · exact uniqueCriteriaSurvivor62 factorization cause generality addition
    · exact uniqueCriteriaSurvivor63 factorization cause generality addition
#print axioms MutualReplay.uniqueCriteriaSurvivor
end MutualReplay
