import SFT.Physics.AtomicTransitionRateEntryGrammar
open SFT.Physics.AtomicTransitionRateEntryGrammar
namespace AtomicTransitionRateEntryReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk predecessor gap space strength weight lifetime multipole forbidden target extension =>
    cases predecessor <;> cases gap <;> cases space <;> cases strength <;> cases weight <;> cases lifetime
    · exact sourceDecisionMatchesCriteria0 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria1 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria2 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria3 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria4 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria5 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria6 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria7 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria8 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria9 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria10 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria11 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria12 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria13 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria14 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria15 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria16 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria17 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria18 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria19 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria20 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria21 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria22 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria23 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria24 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria25 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria26 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria27 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria28 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria29 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria30 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria31 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria32 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria33 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria34 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria35 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria36 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria37 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria38 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria39 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria40 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria41 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria42 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria43 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria44 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria45 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria46 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria47 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria48 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria49 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria50 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria51 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria52 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria53 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria54 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria55 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria56 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria57 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria58 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria59 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria60 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria61 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria62 multipole forbidden target extension
    · exact sourceDecisionMatchesCriteria63 multipole forbidden target extension
#print axioms AtomicTransitionRateEntryReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (multipole : SFT.Physics.AtomicTransitionRateEntryGrammar.Multipole) (forbidden : SFT.Physics.AtomicTransitionRateEntryGrammar.Forbidden) (target : SFT.Physics.AtomicTransitionRateEntryGrammar.Target) (extension : SFT.Physics.AtomicTransitionRateEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted multipole forbidden target extension) = survivor := by
  cases multipole <;> cases forbidden <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk predecessor gap space strength weight lifetime multipole forbidden target extension =>
    cases predecessor <;> cases gap <;> cases space <;> cases strength <;> cases weight <;> cases lifetime
    · exact uniqueCriteriaSurvivor0 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor1 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor2 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor3 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor4 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor5 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor6 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor7 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor8 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor9 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor10 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor11 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor12 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor13 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor14 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor15 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor16 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor17 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor18 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor19 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor20 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor21 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor22 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor23 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor24 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor25 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor26 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor27 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor28 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor29 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor30 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor31 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor32 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor33 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor34 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor35 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor36 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor37 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor38 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor39 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor40 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor41 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor42 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor43 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor44 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor45 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor46 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor47 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor48 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor49 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor50 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor51 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor52 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor53 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor54 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor55 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor56 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor57 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor58 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor59 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor60 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor61 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor62 multipole forbidden target extension
    · exact uniqueCriteriaSurvivor63 multipole forbidden target extension
#print axioms AtomicTransitionRateEntryReplay.uniqueCriteriaSurvivor
end AtomicTransitionRateEntryReplay
