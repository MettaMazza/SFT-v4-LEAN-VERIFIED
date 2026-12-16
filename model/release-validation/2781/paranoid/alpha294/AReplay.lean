import SFT.Physics.AlphaGrammar
open SFT.Physics.AlphaGrammar
namespace AlphaReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted promotion termination target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted promotion termination target extension) := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk cover depth tower boundary returns join promotion termination target extension =>
    cases cover <;> cases depth <;> cases tower <;> cases boundary <;> cases returns <;> cases join
    · exact sourceDecisionMatchesCriteria0 promotion termination target extension
    · exact sourceDecisionMatchesCriteria1 promotion termination target extension
    · exact sourceDecisionMatchesCriteria2 promotion termination target extension
    · exact sourceDecisionMatchesCriteria3 promotion termination target extension
    · exact sourceDecisionMatchesCriteria4 promotion termination target extension
    · exact sourceDecisionMatchesCriteria5 promotion termination target extension
    · exact sourceDecisionMatchesCriteria6 promotion termination target extension
    · exact sourceDecisionMatchesCriteria7 promotion termination target extension
    · exact sourceDecisionMatchesCriteria8 promotion termination target extension
    · exact sourceDecisionMatchesCriteria9 promotion termination target extension
    · exact sourceDecisionMatchesCriteria10 promotion termination target extension
    · exact sourceDecisionMatchesCriteria11 promotion termination target extension
    · exact sourceDecisionMatchesCriteria12 promotion termination target extension
    · exact sourceDecisionMatchesCriteria13 promotion termination target extension
    · exact sourceDecisionMatchesCriteria14 promotion termination target extension
    · exact sourceDecisionMatchesCriteria15 promotion termination target extension
    · exact sourceDecisionMatchesCriteria16 promotion termination target extension
    · exact sourceDecisionMatchesCriteria17 promotion termination target extension
    · exact sourceDecisionMatchesCriteria18 promotion termination target extension
    · exact sourceDecisionMatchesCriteria19 promotion termination target extension
    · exact sourceDecisionMatchesCriteria20 promotion termination target extension
    · exact sourceDecisionMatchesCriteria21 promotion termination target extension
    · exact sourceDecisionMatchesCriteria22 promotion termination target extension
    · exact sourceDecisionMatchesCriteria23 promotion termination target extension
    · exact sourceDecisionMatchesCriteria24 promotion termination target extension
    · exact sourceDecisionMatchesCriteria25 promotion termination target extension
    · exact sourceDecisionMatchesCriteria26 promotion termination target extension
    · exact sourceDecisionMatchesCriteria27 promotion termination target extension
    · exact sourceDecisionMatchesCriteria28 promotion termination target extension
    · exact sourceDecisionMatchesCriteria29 promotion termination target extension
    · exact sourceDecisionMatchesCriteria30 promotion termination target extension
    · exact sourceDecisionMatchesCriteria31 promotion termination target extension
    · exact sourceDecisionMatchesCriteria32 promotion termination target extension
    · exact sourceDecisionMatchesCriteria33 promotion termination target extension
    · exact sourceDecisionMatchesCriteria34 promotion termination target extension
    · exact sourceDecisionMatchesCriteria35 promotion termination target extension
    · exact sourceDecisionMatchesCriteria36 promotion termination target extension
    · exact sourceDecisionMatchesCriteria37 promotion termination target extension
    · exact sourceDecisionMatchesCriteria38 promotion termination target extension
    · exact sourceDecisionMatchesCriteria39 promotion termination target extension
    · exact sourceDecisionMatchesCriteria40 promotion termination target extension
    · exact sourceDecisionMatchesCriteria41 promotion termination target extension
    · exact sourceDecisionMatchesCriteria42 promotion termination target extension
    · exact sourceDecisionMatchesCriteria43 promotion termination target extension
    · exact sourceDecisionMatchesCriteria44 promotion termination target extension
    · exact sourceDecisionMatchesCriteria45 promotion termination target extension
    · exact sourceDecisionMatchesCriteria46 promotion termination target extension
    · exact sourceDecisionMatchesCriteria47 promotion termination target extension
    · exact sourceDecisionMatchesCriteria48 promotion termination target extension
    · exact sourceDecisionMatchesCriteria49 promotion termination target extension
    · exact sourceDecisionMatchesCriteria50 promotion termination target extension
    · exact sourceDecisionMatchesCriteria51 promotion termination target extension
    · exact sourceDecisionMatchesCriteria52 promotion termination target extension
    · exact sourceDecisionMatchesCriteria53 promotion termination target extension
    · exact sourceDecisionMatchesCriteria54 promotion termination target extension
    · exact sourceDecisionMatchesCriteria55 promotion termination target extension
    · exact sourceDecisionMatchesCriteria56 promotion termination target extension
    · exact sourceDecisionMatchesCriteria57 promotion termination target extension
    · exact sourceDecisionMatchesCriteria58 promotion termination target extension
    · exact sourceDecisionMatchesCriteria59 promotion termination target extension
    · exact sourceDecisionMatchesCriteria60 promotion termination target extension
    · exact sourceDecisionMatchesCriteria61 promotion termination target extension
    · exact sourceDecisionMatchesCriteria62 promotion termination target extension
    · exact sourceDecisionMatchesCriteria63 promotion termination target extension
#print axioms AlphaReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (promotion : SFT.Physics.AlphaGrammar.Promotion) (termination : SFT.Physics.AlphaGrammar.Termination) (target : SFT.Physics.AlphaGrammar.Target) (extension : SFT.Physics.AlphaGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted promotion termination target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted promotion termination target extension) = survivor := by
  cases promotion <;> cases termination <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk cover depth tower boundary returns join promotion termination target extension =>
    cases cover <;> cases depth <;> cases tower <;> cases boundary <;> cases returns <;> cases join
    · exact uniqueCriteriaSurvivor0 promotion termination target extension
    · exact uniqueCriteriaSurvivor1 promotion termination target extension
    · exact uniqueCriteriaSurvivor2 promotion termination target extension
    · exact uniqueCriteriaSurvivor3 promotion termination target extension
    · exact uniqueCriteriaSurvivor4 promotion termination target extension
    · exact uniqueCriteriaSurvivor5 promotion termination target extension
    · exact uniqueCriteriaSurvivor6 promotion termination target extension
    · exact uniqueCriteriaSurvivor7 promotion termination target extension
    · exact uniqueCriteriaSurvivor8 promotion termination target extension
    · exact uniqueCriteriaSurvivor9 promotion termination target extension
    · exact uniqueCriteriaSurvivor10 promotion termination target extension
    · exact uniqueCriteriaSurvivor11 promotion termination target extension
    · exact uniqueCriteriaSurvivor12 promotion termination target extension
    · exact uniqueCriteriaSurvivor13 promotion termination target extension
    · exact uniqueCriteriaSurvivor14 promotion termination target extension
    · exact uniqueCriteriaSurvivor15 promotion termination target extension
    · exact uniqueCriteriaSurvivor16 promotion termination target extension
    · exact uniqueCriteriaSurvivor17 promotion termination target extension
    · exact uniqueCriteriaSurvivor18 promotion termination target extension
    · exact uniqueCriteriaSurvivor19 promotion termination target extension
    · exact uniqueCriteriaSurvivor20 promotion termination target extension
    · exact uniqueCriteriaSurvivor21 promotion termination target extension
    · exact uniqueCriteriaSurvivor22 promotion termination target extension
    · exact uniqueCriteriaSurvivor23 promotion termination target extension
    · exact uniqueCriteriaSurvivor24 promotion termination target extension
    · exact uniqueCriteriaSurvivor25 promotion termination target extension
    · exact uniqueCriteriaSurvivor26 promotion termination target extension
    · exact uniqueCriteriaSurvivor27 promotion termination target extension
    · exact uniqueCriteriaSurvivor28 promotion termination target extension
    · exact uniqueCriteriaSurvivor29 promotion termination target extension
    · exact uniqueCriteriaSurvivor30 promotion termination target extension
    · exact uniqueCriteriaSurvivor31 promotion termination target extension
    · exact uniqueCriteriaSurvivor32 promotion termination target extension
    · exact uniqueCriteriaSurvivor33 promotion termination target extension
    · exact uniqueCriteriaSurvivor34 promotion termination target extension
    · exact uniqueCriteriaSurvivor35 promotion termination target extension
    · exact uniqueCriteriaSurvivor36 promotion termination target extension
    · exact uniqueCriteriaSurvivor37 promotion termination target extension
    · exact uniqueCriteriaSurvivor38 promotion termination target extension
    · exact uniqueCriteriaSurvivor39 promotion termination target extension
    · exact uniqueCriteriaSurvivor40 promotion termination target extension
    · exact uniqueCriteriaSurvivor41 promotion termination target extension
    · exact uniqueCriteriaSurvivor42 promotion termination target extension
    · exact uniqueCriteriaSurvivor43 promotion termination target extension
    · exact uniqueCriteriaSurvivor44 promotion termination target extension
    · exact uniqueCriteriaSurvivor45 promotion termination target extension
    · exact uniqueCriteriaSurvivor46 promotion termination target extension
    · exact uniqueCriteriaSurvivor47 promotion termination target extension
    · exact uniqueCriteriaSurvivor48 promotion termination target extension
    · exact uniqueCriteriaSurvivor49 promotion termination target extension
    · exact uniqueCriteriaSurvivor50 promotion termination target extension
    · exact uniqueCriteriaSurvivor51 promotion termination target extension
    · exact uniqueCriteriaSurvivor52 promotion termination target extension
    · exact uniqueCriteriaSurvivor53 promotion termination target extension
    · exact uniqueCriteriaSurvivor54 promotion termination target extension
    · exact uniqueCriteriaSurvivor55 promotion termination target extension
    · exact uniqueCriteriaSurvivor56 promotion termination target extension
    · exact uniqueCriteriaSurvivor57 promotion termination target extension
    · exact uniqueCriteriaSurvivor58 promotion termination target extension
    · exact uniqueCriteriaSurvivor59 promotion termination target extension
    · exact uniqueCriteriaSurvivor60 promotion termination target extension
    · exact uniqueCriteriaSurvivor61 promotion termination target extension
    · exact uniqueCriteriaSurvivor62 promotion termination target extension
    · exact uniqueCriteriaSurvivor63 promotion termination target extension
#print axioms AlphaReplay.uniqueCriteriaSurvivor
end AlphaReplay
