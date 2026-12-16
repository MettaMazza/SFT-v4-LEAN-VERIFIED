import SFT.Physics.HadronReggeEntryGrammar
open SFT.Physics.HadronReggeEntryGrammar
namespace HadronReggeReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted tube Regge target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted tube Regge target extension) := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk predecessor flavour meson mesonPartition baryon exchange tube Regge target extension =>
    cases predecessor <;> cases flavour <;> cases meson <;> cases mesonPartition <;> cases baryon <;> cases exchange
    · exact sourceDecisionMatchesCriteria0 tube Regge target extension
    · exact sourceDecisionMatchesCriteria1 tube Regge target extension
    · exact sourceDecisionMatchesCriteria2 tube Regge target extension
    · exact sourceDecisionMatchesCriteria3 tube Regge target extension
    · exact sourceDecisionMatchesCriteria4 tube Regge target extension
    · exact sourceDecisionMatchesCriteria5 tube Regge target extension
    · exact sourceDecisionMatchesCriteria6 tube Regge target extension
    · exact sourceDecisionMatchesCriteria7 tube Regge target extension
    · exact sourceDecisionMatchesCriteria8 tube Regge target extension
    · exact sourceDecisionMatchesCriteria9 tube Regge target extension
    · exact sourceDecisionMatchesCriteria10 tube Regge target extension
    · exact sourceDecisionMatchesCriteria11 tube Regge target extension
    · exact sourceDecisionMatchesCriteria12 tube Regge target extension
    · exact sourceDecisionMatchesCriteria13 tube Regge target extension
    · exact sourceDecisionMatchesCriteria14 tube Regge target extension
    · exact sourceDecisionMatchesCriteria15 tube Regge target extension
    · exact sourceDecisionMatchesCriteria16 tube Regge target extension
    · exact sourceDecisionMatchesCriteria17 tube Regge target extension
    · exact sourceDecisionMatchesCriteria18 tube Regge target extension
    · exact sourceDecisionMatchesCriteria19 tube Regge target extension
    · exact sourceDecisionMatchesCriteria20 tube Regge target extension
    · exact sourceDecisionMatchesCriteria21 tube Regge target extension
    · exact sourceDecisionMatchesCriteria22 tube Regge target extension
    · exact sourceDecisionMatchesCriteria23 tube Regge target extension
    · exact sourceDecisionMatchesCriteria24 tube Regge target extension
    · exact sourceDecisionMatchesCriteria25 tube Regge target extension
    · exact sourceDecisionMatchesCriteria26 tube Regge target extension
    · exact sourceDecisionMatchesCriteria27 tube Regge target extension
    · exact sourceDecisionMatchesCriteria28 tube Regge target extension
    · exact sourceDecisionMatchesCriteria29 tube Regge target extension
    · exact sourceDecisionMatchesCriteria30 tube Regge target extension
    · exact sourceDecisionMatchesCriteria31 tube Regge target extension
    · exact sourceDecisionMatchesCriteria32 tube Regge target extension
    · exact sourceDecisionMatchesCriteria33 tube Regge target extension
    · exact sourceDecisionMatchesCriteria34 tube Regge target extension
    · exact sourceDecisionMatchesCriteria35 tube Regge target extension
    · exact sourceDecisionMatchesCriteria36 tube Regge target extension
    · exact sourceDecisionMatchesCriteria37 tube Regge target extension
    · exact sourceDecisionMatchesCriteria38 tube Regge target extension
    · exact sourceDecisionMatchesCriteria39 tube Regge target extension
    · exact sourceDecisionMatchesCriteria40 tube Regge target extension
    · exact sourceDecisionMatchesCriteria41 tube Regge target extension
    · exact sourceDecisionMatchesCriteria42 tube Regge target extension
    · exact sourceDecisionMatchesCriteria43 tube Regge target extension
    · exact sourceDecisionMatchesCriteria44 tube Regge target extension
    · exact sourceDecisionMatchesCriteria45 tube Regge target extension
    · exact sourceDecisionMatchesCriteria46 tube Regge target extension
    · exact sourceDecisionMatchesCriteria47 tube Regge target extension
    · exact sourceDecisionMatchesCriteria48 tube Regge target extension
    · exact sourceDecisionMatchesCriteria49 tube Regge target extension
    · exact sourceDecisionMatchesCriteria50 tube Regge target extension
    · exact sourceDecisionMatchesCriteria51 tube Regge target extension
    · exact sourceDecisionMatchesCriteria52 tube Regge target extension
    · exact sourceDecisionMatchesCriteria53 tube Regge target extension
    · exact sourceDecisionMatchesCriteria54 tube Regge target extension
    · exact sourceDecisionMatchesCriteria55 tube Regge target extension
    · exact sourceDecisionMatchesCriteria56 tube Regge target extension
    · exact sourceDecisionMatchesCriteria57 tube Regge target extension
    · exact sourceDecisionMatchesCriteria58 tube Regge target extension
    · exact sourceDecisionMatchesCriteria59 tube Regge target extension
    · exact sourceDecisionMatchesCriteria60 tube Regge target extension
    · exact sourceDecisionMatchesCriteria61 tube Regge target extension
    · exact sourceDecisionMatchesCriteria62 tube Regge target extension
    · exact sourceDecisionMatchesCriteria63 tube Regge target extension
#print axioms HadronReggeReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (tube : SFT.Physics.HadronReggeEntryGrammar.Tube) (Regge : SFT.Physics.HadronReggeEntryGrammar.Regge) (target : SFT.Physics.HadronReggeEntryGrammar.Target) (extension : SFT.Physics.HadronReggeEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted tube Regge target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted tube Regge target extension) = survivor := by
  cases tube <;> cases Regge <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk predecessor flavour meson mesonPartition baryon exchange tube Regge target extension =>
    cases predecessor <;> cases flavour <;> cases meson <;> cases mesonPartition <;> cases baryon <;> cases exchange
    · exact uniqueCriteriaSurvivor0 tube Regge target extension
    · exact uniqueCriteriaSurvivor1 tube Regge target extension
    · exact uniqueCriteriaSurvivor2 tube Regge target extension
    · exact uniqueCriteriaSurvivor3 tube Regge target extension
    · exact uniqueCriteriaSurvivor4 tube Regge target extension
    · exact uniqueCriteriaSurvivor5 tube Regge target extension
    · exact uniqueCriteriaSurvivor6 tube Regge target extension
    · exact uniqueCriteriaSurvivor7 tube Regge target extension
    · exact uniqueCriteriaSurvivor8 tube Regge target extension
    · exact uniqueCriteriaSurvivor9 tube Regge target extension
    · exact uniqueCriteriaSurvivor10 tube Regge target extension
    · exact uniqueCriteriaSurvivor11 tube Regge target extension
    · exact uniqueCriteriaSurvivor12 tube Regge target extension
    · exact uniqueCriteriaSurvivor13 tube Regge target extension
    · exact uniqueCriteriaSurvivor14 tube Regge target extension
    · exact uniqueCriteriaSurvivor15 tube Regge target extension
    · exact uniqueCriteriaSurvivor16 tube Regge target extension
    · exact uniqueCriteriaSurvivor17 tube Regge target extension
    · exact uniqueCriteriaSurvivor18 tube Regge target extension
    · exact uniqueCriteriaSurvivor19 tube Regge target extension
    · exact uniqueCriteriaSurvivor20 tube Regge target extension
    · exact uniqueCriteriaSurvivor21 tube Regge target extension
    · exact uniqueCriteriaSurvivor22 tube Regge target extension
    · exact uniqueCriteriaSurvivor23 tube Regge target extension
    · exact uniqueCriteriaSurvivor24 tube Regge target extension
    · exact uniqueCriteriaSurvivor25 tube Regge target extension
    · exact uniqueCriteriaSurvivor26 tube Regge target extension
    · exact uniqueCriteriaSurvivor27 tube Regge target extension
    · exact uniqueCriteriaSurvivor28 tube Regge target extension
    · exact uniqueCriteriaSurvivor29 tube Regge target extension
    · exact uniqueCriteriaSurvivor30 tube Regge target extension
    · exact uniqueCriteriaSurvivor31 tube Regge target extension
    · exact uniqueCriteriaSurvivor32 tube Regge target extension
    · exact uniqueCriteriaSurvivor33 tube Regge target extension
    · exact uniqueCriteriaSurvivor34 tube Regge target extension
    · exact uniqueCriteriaSurvivor35 tube Regge target extension
    · exact uniqueCriteriaSurvivor36 tube Regge target extension
    · exact uniqueCriteriaSurvivor37 tube Regge target extension
    · exact uniqueCriteriaSurvivor38 tube Regge target extension
    · exact uniqueCriteriaSurvivor39 tube Regge target extension
    · exact uniqueCriteriaSurvivor40 tube Regge target extension
    · exact uniqueCriteriaSurvivor41 tube Regge target extension
    · exact uniqueCriteriaSurvivor42 tube Regge target extension
    · exact uniqueCriteriaSurvivor43 tube Regge target extension
    · exact uniqueCriteriaSurvivor44 tube Regge target extension
    · exact uniqueCriteriaSurvivor45 tube Regge target extension
    · exact uniqueCriteriaSurvivor46 tube Regge target extension
    · exact uniqueCriteriaSurvivor47 tube Regge target extension
    · exact uniqueCriteriaSurvivor48 tube Regge target extension
    · exact uniqueCriteriaSurvivor49 tube Regge target extension
    · exact uniqueCriteriaSurvivor50 tube Regge target extension
    · exact uniqueCriteriaSurvivor51 tube Regge target extension
    · exact uniqueCriteriaSurvivor52 tube Regge target extension
    · exact uniqueCriteriaSurvivor53 tube Regge target extension
    · exact uniqueCriteriaSurvivor54 tube Regge target extension
    · exact uniqueCriteriaSurvivor55 tube Regge target extension
    · exact uniqueCriteriaSurvivor56 tube Regge target extension
    · exact uniqueCriteriaSurvivor57 tube Regge target extension
    · exact uniqueCriteriaSurvivor58 tube Regge target extension
    · exact uniqueCriteriaSurvivor59 tube Regge target extension
    · exact uniqueCriteriaSurvivor60 tube Regge target extension
    · exact uniqueCriteriaSurvivor61 tube Regge target extension
    · exact uniqueCriteriaSurvivor62 tube Regge target extension
    · exact uniqueCriteriaSurvivor63 tube Regge target extension
#print axioms HadronReggeReplay.uniqueCriteriaSurvivor
end HadronReggeReplay
