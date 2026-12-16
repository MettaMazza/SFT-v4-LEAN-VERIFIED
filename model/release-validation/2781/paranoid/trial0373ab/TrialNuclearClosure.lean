import SFT.Physics.NuclearClosureGrammar
open SFT.Physics.NuclearClosureGrammar
namespace NuclearClosureReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk composition labels base coupling shift threshold reorder recurrence target extension =>
    cases composition <;> cases labels <;> cases base <;> cases coupling <;> cases shift <;> cases threshold
    · exact sourceDecisionMatchesCriteria0 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria1 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria2 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria3 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria4 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria5 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria6 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria7 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria8 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria9 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria10 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria11 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria12 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria13 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria14 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria15 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria16 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria17 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria18 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria19 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria20 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria21 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria22 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria23 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria24 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria25 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria26 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria27 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria28 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria29 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria30 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria31 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria32 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria33 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria34 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria35 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria36 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria37 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria38 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria39 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria40 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria41 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria42 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria43 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria44 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria45 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria46 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria47 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria48 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria49 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria50 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria51 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria52 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria53 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria54 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria55 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria56 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria57 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria58 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria59 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria60 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria61 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria62 reorder recurrence target extension
    · exact sourceDecisionMatchesCriteria63 reorder recurrence target extension
#print axioms NuclearClosureReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (reorder : SFT.Physics.NuclearClosureGrammar.Reorder) (recurrence : SFT.Physics.NuclearClosureGrammar.Recurrence) (target : SFT.Physics.NuclearClosureGrammar.Target) (extension : SFT.Physics.NuclearClosureGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted reorder recurrence target extension) = survivor := by
  cases reorder <;> cases recurrence <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk composition labels base coupling shift threshold reorder recurrence target extension =>
    cases composition <;> cases labels <;> cases base <;> cases coupling <;> cases shift <;> cases threshold
    · exact uniqueCriteriaSurvivor0 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor1 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor2 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor3 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor4 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor5 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor6 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor7 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor8 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor9 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor10 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor11 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor12 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor13 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor14 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor15 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor16 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor17 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor18 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor19 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor20 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor21 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor22 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor23 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor24 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor25 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor26 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor27 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor28 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor29 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor30 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor31 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor32 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor33 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor34 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor35 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor36 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor37 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor38 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor39 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor40 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor41 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor42 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor43 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor44 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor45 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor46 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor47 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor48 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor49 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor50 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor51 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor52 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor53 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor54 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor55 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor56 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor57 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor58 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor59 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor60 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor61 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor62 reorder recurrence target extension
    · exact uniqueCriteriaSurvivor63 reorder recurrence target extension
#print axioms NuclearClosureReplay.uniqueCriteriaSurvivor
end NuclearClosureReplay
