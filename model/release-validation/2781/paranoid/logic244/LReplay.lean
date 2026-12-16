import SFT.Mathematics.LogicGrammar
open SFT.Mathematics.LogicGrammar
namespace LogicReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk proposition denial conjunction disjunction implication inference consistency soundness completeness addition =>
    cases proposition <;> cases denial <;> cases conjunction <;> cases disjunction <;> cases implication <;> cases inference
    · exact sourceDecisionMatchesCriteria0 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria1 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria2 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria3 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria4 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria5 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria6 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria7 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria8 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria9 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria10 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria11 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria12 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria13 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria14 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria15 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria16 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria17 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria18 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria19 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria20 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria21 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria22 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria23 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria24 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria25 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria26 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria27 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria28 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria29 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria30 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria31 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria32 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria33 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria34 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria35 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria36 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria37 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria38 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria39 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria40 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria41 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria42 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria43 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria44 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria45 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria46 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria47 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria48 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria49 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria50 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria51 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria52 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria53 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria54 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria55 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria56 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria57 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria58 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria59 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria60 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria61 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria62 consistency soundness completeness addition
    · exact sourceDecisionMatchesCriteria63 consistency soundness completeness addition
#print axioms LogicReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (consistency : SFT.Mathematics.LogicGrammar.Consistency) (soundness : SFT.Mathematics.LogicGrammar.Soundness) (completeness : SFT.Mathematics.LogicGrammar.Completeness) (addition : SFT.Mathematics.LogicGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted consistency soundness completeness addition) = survivor := by
  cases consistency <;> cases soundness <;> cases completeness <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk proposition denial conjunction disjunction implication inference consistency soundness completeness addition =>
    cases proposition <;> cases denial <;> cases conjunction <;> cases disjunction <;> cases implication <;> cases inference
    · exact uniqueCriteriaSurvivor0 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor1 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor2 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor3 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor4 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor5 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor6 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor7 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor8 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor9 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor10 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor11 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor12 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor13 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor14 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor15 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor16 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor17 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor18 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor19 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor20 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor21 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor22 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor23 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor24 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor25 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor26 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor27 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor28 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor29 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor30 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor31 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor32 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor33 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor34 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor35 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor36 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor37 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor38 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor39 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor40 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor41 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor42 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor43 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor44 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor45 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor46 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor47 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor48 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor49 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor50 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor51 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor52 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor53 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor54 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor55 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor56 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor57 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor58 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor59 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor60 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor61 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor62 consistency soundness completeness addition
    · exact uniqueCriteriaSurvivor63 consistency soundness completeness addition
#print axioms LogicReplay.uniqueCriteriaSurvivor
end LogicReplay
