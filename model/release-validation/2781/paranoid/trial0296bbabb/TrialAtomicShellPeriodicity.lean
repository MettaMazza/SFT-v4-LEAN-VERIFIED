import SFT.Physics.AtomicShellPeriodicityEntryGrammar
open SFT.Physics.AtomicShellPeriodicityEntryGrammar
namespace AtomicShellPeriodicityReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted ionization target trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted ionization target trace extension) := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk predecessor shell sum order closure recurrence ionization target trace extension =>
    cases predecessor <;> cases shell <;> cases sum <;> cases order <;> cases closure <;> cases recurrence
    · exact sourceDecisionMatchesCriteria0 ionization target trace extension
    · exact sourceDecisionMatchesCriteria1 ionization target trace extension
    · exact sourceDecisionMatchesCriteria2 ionization target trace extension
    · exact sourceDecisionMatchesCriteria3 ionization target trace extension
    · exact sourceDecisionMatchesCriteria4 ionization target trace extension
    · exact sourceDecisionMatchesCriteria5 ionization target trace extension
    · exact sourceDecisionMatchesCriteria6 ionization target trace extension
    · exact sourceDecisionMatchesCriteria7 ionization target trace extension
    · exact sourceDecisionMatchesCriteria8 ionization target trace extension
    · exact sourceDecisionMatchesCriteria9 ionization target trace extension
    · exact sourceDecisionMatchesCriteria10 ionization target trace extension
    · exact sourceDecisionMatchesCriteria11 ionization target trace extension
    · exact sourceDecisionMatchesCriteria12 ionization target trace extension
    · exact sourceDecisionMatchesCriteria13 ionization target trace extension
    · exact sourceDecisionMatchesCriteria14 ionization target trace extension
    · exact sourceDecisionMatchesCriteria15 ionization target trace extension
    · exact sourceDecisionMatchesCriteria16 ionization target trace extension
    · exact sourceDecisionMatchesCriteria17 ionization target trace extension
    · exact sourceDecisionMatchesCriteria18 ionization target trace extension
    · exact sourceDecisionMatchesCriteria19 ionization target trace extension
    · exact sourceDecisionMatchesCriteria20 ionization target trace extension
    · exact sourceDecisionMatchesCriteria21 ionization target trace extension
    · exact sourceDecisionMatchesCriteria22 ionization target trace extension
    · exact sourceDecisionMatchesCriteria23 ionization target trace extension
    · exact sourceDecisionMatchesCriteria24 ionization target trace extension
    · exact sourceDecisionMatchesCriteria25 ionization target trace extension
    · exact sourceDecisionMatchesCriteria26 ionization target trace extension
    · exact sourceDecisionMatchesCriteria27 ionization target trace extension
    · exact sourceDecisionMatchesCriteria28 ionization target trace extension
    · exact sourceDecisionMatchesCriteria29 ionization target trace extension
    · exact sourceDecisionMatchesCriteria30 ionization target trace extension
    · exact sourceDecisionMatchesCriteria31 ionization target trace extension
    · exact sourceDecisionMatchesCriteria32 ionization target trace extension
    · exact sourceDecisionMatchesCriteria33 ionization target trace extension
    · exact sourceDecisionMatchesCriteria34 ionization target trace extension
    · exact sourceDecisionMatchesCriteria35 ionization target trace extension
    · exact sourceDecisionMatchesCriteria36 ionization target trace extension
    · exact sourceDecisionMatchesCriteria37 ionization target trace extension
    · exact sourceDecisionMatchesCriteria38 ionization target trace extension
    · exact sourceDecisionMatchesCriteria39 ionization target trace extension
    · exact sourceDecisionMatchesCriteria40 ionization target trace extension
    · exact sourceDecisionMatchesCriteria41 ionization target trace extension
    · exact sourceDecisionMatchesCriteria42 ionization target trace extension
    · exact sourceDecisionMatchesCriteria43 ionization target trace extension
    · exact sourceDecisionMatchesCriteria44 ionization target trace extension
    · exact sourceDecisionMatchesCriteria45 ionization target trace extension
    · exact sourceDecisionMatchesCriteria46 ionization target trace extension
    · exact sourceDecisionMatchesCriteria47 ionization target trace extension
    · exact sourceDecisionMatchesCriteria48 ionization target trace extension
    · exact sourceDecisionMatchesCriteria49 ionization target trace extension
    · exact sourceDecisionMatchesCriteria50 ionization target trace extension
    · exact sourceDecisionMatchesCriteria51 ionization target trace extension
    · exact sourceDecisionMatchesCriteria52 ionization target trace extension
    · exact sourceDecisionMatchesCriteria53 ionization target trace extension
    · exact sourceDecisionMatchesCriteria54 ionization target trace extension
    · exact sourceDecisionMatchesCriteria55 ionization target trace extension
    · exact sourceDecisionMatchesCriteria56 ionization target trace extension
    · exact sourceDecisionMatchesCriteria57 ionization target trace extension
    · exact sourceDecisionMatchesCriteria58 ionization target trace extension
    · exact sourceDecisionMatchesCriteria59 ionization target trace extension
    · exact sourceDecisionMatchesCriteria60 ionization target trace extension
    · exact sourceDecisionMatchesCriteria61 ionization target trace extension
    · exact sourceDecisionMatchesCriteria62 ionization target trace extension
    · exact sourceDecisionMatchesCriteria63 ionization target trace extension
#print axioms AtomicShellPeriodicityReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (ionization : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Ionization) (target : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Target) (trace : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Trace) (extension : SFT.Physics.AtomicShellPeriodicityEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted ionization target trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted ionization target trace extension) = survivor := by
  cases ionization <;> cases target <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk predecessor shell sum order closure recurrence ionization target trace extension =>
    cases predecessor <;> cases shell <;> cases sum <;> cases order <;> cases closure <;> cases recurrence
    · exact uniqueCriteriaSurvivor0 ionization target trace extension
    · exact uniqueCriteriaSurvivor1 ionization target trace extension
    · exact uniqueCriteriaSurvivor2 ionization target trace extension
    · exact uniqueCriteriaSurvivor3 ionization target trace extension
    · exact uniqueCriteriaSurvivor4 ionization target trace extension
    · exact uniqueCriteriaSurvivor5 ionization target trace extension
    · exact uniqueCriteriaSurvivor6 ionization target trace extension
    · exact uniqueCriteriaSurvivor7 ionization target trace extension
    · exact uniqueCriteriaSurvivor8 ionization target trace extension
    · exact uniqueCriteriaSurvivor9 ionization target trace extension
    · exact uniqueCriteriaSurvivor10 ionization target trace extension
    · exact uniqueCriteriaSurvivor11 ionization target trace extension
    · exact uniqueCriteriaSurvivor12 ionization target trace extension
    · exact uniqueCriteriaSurvivor13 ionization target trace extension
    · exact uniqueCriteriaSurvivor14 ionization target trace extension
    · exact uniqueCriteriaSurvivor15 ionization target trace extension
    · exact uniqueCriteriaSurvivor16 ionization target trace extension
    · exact uniqueCriteriaSurvivor17 ionization target trace extension
    · exact uniqueCriteriaSurvivor18 ionization target trace extension
    · exact uniqueCriteriaSurvivor19 ionization target trace extension
    · exact uniqueCriteriaSurvivor20 ionization target trace extension
    · exact uniqueCriteriaSurvivor21 ionization target trace extension
    · exact uniqueCriteriaSurvivor22 ionization target trace extension
    · exact uniqueCriteriaSurvivor23 ionization target trace extension
    · exact uniqueCriteriaSurvivor24 ionization target trace extension
    · exact uniqueCriteriaSurvivor25 ionization target trace extension
    · exact uniqueCriteriaSurvivor26 ionization target trace extension
    · exact uniqueCriteriaSurvivor27 ionization target trace extension
    · exact uniqueCriteriaSurvivor28 ionization target trace extension
    · exact uniqueCriteriaSurvivor29 ionization target trace extension
    · exact uniqueCriteriaSurvivor30 ionization target trace extension
    · exact uniqueCriteriaSurvivor31 ionization target trace extension
    · exact uniqueCriteriaSurvivor32 ionization target trace extension
    · exact uniqueCriteriaSurvivor33 ionization target trace extension
    · exact uniqueCriteriaSurvivor34 ionization target trace extension
    · exact uniqueCriteriaSurvivor35 ionization target trace extension
    · exact uniqueCriteriaSurvivor36 ionization target trace extension
    · exact uniqueCriteriaSurvivor37 ionization target trace extension
    · exact uniqueCriteriaSurvivor38 ionization target trace extension
    · exact uniqueCriteriaSurvivor39 ionization target trace extension
    · exact uniqueCriteriaSurvivor40 ionization target trace extension
    · exact uniqueCriteriaSurvivor41 ionization target trace extension
    · exact uniqueCriteriaSurvivor42 ionization target trace extension
    · exact uniqueCriteriaSurvivor43 ionization target trace extension
    · exact uniqueCriteriaSurvivor44 ionization target trace extension
    · exact uniqueCriteriaSurvivor45 ionization target trace extension
    · exact uniqueCriteriaSurvivor46 ionization target trace extension
    · exact uniqueCriteriaSurvivor47 ionization target trace extension
    · exact uniqueCriteriaSurvivor48 ionization target trace extension
    · exact uniqueCriteriaSurvivor49 ionization target trace extension
    · exact uniqueCriteriaSurvivor50 ionization target trace extension
    · exact uniqueCriteriaSurvivor51 ionization target trace extension
    · exact uniqueCriteriaSurvivor52 ionization target trace extension
    · exact uniqueCriteriaSurvivor53 ionization target trace extension
    · exact uniqueCriteriaSurvivor54 ionization target trace extension
    · exact uniqueCriteriaSurvivor55 ionization target trace extension
    · exact uniqueCriteriaSurvivor56 ionization target trace extension
    · exact uniqueCriteriaSurvivor57 ionization target trace extension
    · exact uniqueCriteriaSurvivor58 ionization target trace extension
    · exact uniqueCriteriaSurvivor59 ionization target trace extension
    · exact uniqueCriteriaSurvivor60 ionization target trace extension
    · exact uniqueCriteriaSurvivor61 ionization target trace extension
    · exact uniqueCriteriaSurvivor62 ionization target trace extension
    · exact uniqueCriteriaSurvivor63 ionization target trace extension
#print axioms AtomicShellPeriodicityReplay.uniqueCriteriaSurvivor
end AtomicShellPeriodicityReplay
