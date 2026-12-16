import SFT.Physics.MolecularSpectroscopyEntryGrammar
open SFT.Physics.MolecularSpectroscopyEntryGrammar
namespace MolecularSpectroscopyEntryReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted target provenance trace extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted target provenance trace extension) := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk predecessor carrier ladder operation isotope order target provenance trace extension =>
    cases predecessor <;> cases carrier <;> cases ladder <;> cases operation <;> cases isotope <;> cases order
    · exact sourceDecisionMatchesCriteria0 target provenance trace extension
    · exact sourceDecisionMatchesCriteria1 target provenance trace extension
    · exact sourceDecisionMatchesCriteria2 target provenance trace extension
    · exact sourceDecisionMatchesCriteria3 target provenance trace extension
    · exact sourceDecisionMatchesCriteria4 target provenance trace extension
    · exact sourceDecisionMatchesCriteria5 target provenance trace extension
    · exact sourceDecisionMatchesCriteria6 target provenance trace extension
    · exact sourceDecisionMatchesCriteria7 target provenance trace extension
    · exact sourceDecisionMatchesCriteria8 target provenance trace extension
    · exact sourceDecisionMatchesCriteria9 target provenance trace extension
    · exact sourceDecisionMatchesCriteria10 target provenance trace extension
    · exact sourceDecisionMatchesCriteria11 target provenance trace extension
    · exact sourceDecisionMatchesCriteria12 target provenance trace extension
    · exact sourceDecisionMatchesCriteria13 target provenance trace extension
    · exact sourceDecisionMatchesCriteria14 target provenance trace extension
    · exact sourceDecisionMatchesCriteria15 target provenance trace extension
    · exact sourceDecisionMatchesCriteria16 target provenance trace extension
    · exact sourceDecisionMatchesCriteria17 target provenance trace extension
    · exact sourceDecisionMatchesCriteria18 target provenance trace extension
    · exact sourceDecisionMatchesCriteria19 target provenance trace extension
    · exact sourceDecisionMatchesCriteria20 target provenance trace extension
    · exact sourceDecisionMatchesCriteria21 target provenance trace extension
    · exact sourceDecisionMatchesCriteria22 target provenance trace extension
    · exact sourceDecisionMatchesCriteria23 target provenance trace extension
    · exact sourceDecisionMatchesCriteria24 target provenance trace extension
    · exact sourceDecisionMatchesCriteria25 target provenance trace extension
    · exact sourceDecisionMatchesCriteria26 target provenance trace extension
    · exact sourceDecisionMatchesCriteria27 target provenance trace extension
    · exact sourceDecisionMatchesCriteria28 target provenance trace extension
    · exact sourceDecisionMatchesCriteria29 target provenance trace extension
    · exact sourceDecisionMatchesCriteria30 target provenance trace extension
    · exact sourceDecisionMatchesCriteria31 target provenance trace extension
    · exact sourceDecisionMatchesCriteria32 target provenance trace extension
    · exact sourceDecisionMatchesCriteria33 target provenance trace extension
    · exact sourceDecisionMatchesCriteria34 target provenance trace extension
    · exact sourceDecisionMatchesCriteria35 target provenance trace extension
    · exact sourceDecisionMatchesCriteria36 target provenance trace extension
    · exact sourceDecisionMatchesCriteria37 target provenance trace extension
    · exact sourceDecisionMatchesCriteria38 target provenance trace extension
    · exact sourceDecisionMatchesCriteria39 target provenance trace extension
    · exact sourceDecisionMatchesCriteria40 target provenance trace extension
    · exact sourceDecisionMatchesCriteria41 target provenance trace extension
    · exact sourceDecisionMatchesCriteria42 target provenance trace extension
    · exact sourceDecisionMatchesCriteria43 target provenance trace extension
    · exact sourceDecisionMatchesCriteria44 target provenance trace extension
    · exact sourceDecisionMatchesCriteria45 target provenance trace extension
    · exact sourceDecisionMatchesCriteria46 target provenance trace extension
    · exact sourceDecisionMatchesCriteria47 target provenance trace extension
    · exact sourceDecisionMatchesCriteria48 target provenance trace extension
    · exact sourceDecisionMatchesCriteria49 target provenance trace extension
    · exact sourceDecisionMatchesCriteria50 target provenance trace extension
    · exact sourceDecisionMatchesCriteria51 target provenance trace extension
    · exact sourceDecisionMatchesCriteria52 target provenance trace extension
    · exact sourceDecisionMatchesCriteria53 target provenance trace extension
    · exact sourceDecisionMatchesCriteria54 target provenance trace extension
    · exact sourceDecisionMatchesCriteria55 target provenance trace extension
    · exact sourceDecisionMatchesCriteria56 target provenance trace extension
    · exact sourceDecisionMatchesCriteria57 target provenance trace extension
    · exact sourceDecisionMatchesCriteria58 target provenance trace extension
    · exact sourceDecisionMatchesCriteria59 target provenance trace extension
    · exact sourceDecisionMatchesCriteria60 target provenance trace extension
    · exact sourceDecisionMatchesCriteria61 target provenance trace extension
    · exact sourceDecisionMatchesCriteria62 target provenance trace extension
    · exact sourceDecisionMatchesCriteria63 target provenance trace extension
#print axioms MolecularSpectroscopyEntryReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (target : SFT.Physics.MolecularSpectroscopyEntryGrammar.Target) (provenance : SFT.Physics.MolecularSpectroscopyEntryGrammar.Provenance) (trace : SFT.Physics.MolecularSpectroscopyEntryGrammar.Trace) (extension : SFT.Physics.MolecularSpectroscopyEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted target provenance trace extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted target provenance trace extension) = survivor := by
  cases target <;> cases provenance <;> cases trace <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk predecessor carrier ladder operation isotope order target provenance trace extension =>
    cases predecessor <;> cases carrier <;> cases ladder <;> cases operation <;> cases isotope <;> cases order
    · exact uniqueCriteriaSurvivor0 target provenance trace extension
    · exact uniqueCriteriaSurvivor1 target provenance trace extension
    · exact uniqueCriteriaSurvivor2 target provenance trace extension
    · exact uniqueCriteriaSurvivor3 target provenance trace extension
    · exact uniqueCriteriaSurvivor4 target provenance trace extension
    · exact uniqueCriteriaSurvivor5 target provenance trace extension
    · exact uniqueCriteriaSurvivor6 target provenance trace extension
    · exact uniqueCriteriaSurvivor7 target provenance trace extension
    · exact uniqueCriteriaSurvivor8 target provenance trace extension
    · exact uniqueCriteriaSurvivor9 target provenance trace extension
    · exact uniqueCriteriaSurvivor10 target provenance trace extension
    · exact uniqueCriteriaSurvivor11 target provenance trace extension
    · exact uniqueCriteriaSurvivor12 target provenance trace extension
    · exact uniqueCriteriaSurvivor13 target provenance trace extension
    · exact uniqueCriteriaSurvivor14 target provenance trace extension
    · exact uniqueCriteriaSurvivor15 target provenance trace extension
    · exact uniqueCriteriaSurvivor16 target provenance trace extension
    · exact uniqueCriteriaSurvivor17 target provenance trace extension
    · exact uniqueCriteriaSurvivor18 target provenance trace extension
    · exact uniqueCriteriaSurvivor19 target provenance trace extension
    · exact uniqueCriteriaSurvivor20 target provenance trace extension
    · exact uniqueCriteriaSurvivor21 target provenance trace extension
    · exact uniqueCriteriaSurvivor22 target provenance trace extension
    · exact uniqueCriteriaSurvivor23 target provenance trace extension
    · exact uniqueCriteriaSurvivor24 target provenance trace extension
    · exact uniqueCriteriaSurvivor25 target provenance trace extension
    · exact uniqueCriteriaSurvivor26 target provenance trace extension
    · exact uniqueCriteriaSurvivor27 target provenance trace extension
    · exact uniqueCriteriaSurvivor28 target provenance trace extension
    · exact uniqueCriteriaSurvivor29 target provenance trace extension
    · exact uniqueCriteriaSurvivor30 target provenance trace extension
    · exact uniqueCriteriaSurvivor31 target provenance trace extension
    · exact uniqueCriteriaSurvivor32 target provenance trace extension
    · exact uniqueCriteriaSurvivor33 target provenance trace extension
    · exact uniqueCriteriaSurvivor34 target provenance trace extension
    · exact uniqueCriteriaSurvivor35 target provenance trace extension
    · exact uniqueCriteriaSurvivor36 target provenance trace extension
    · exact uniqueCriteriaSurvivor37 target provenance trace extension
    · exact uniqueCriteriaSurvivor38 target provenance trace extension
    · exact uniqueCriteriaSurvivor39 target provenance trace extension
    · exact uniqueCriteriaSurvivor40 target provenance trace extension
    · exact uniqueCriteriaSurvivor41 target provenance trace extension
    · exact uniqueCriteriaSurvivor42 target provenance trace extension
    · exact uniqueCriteriaSurvivor43 target provenance trace extension
    · exact uniqueCriteriaSurvivor44 target provenance trace extension
    · exact uniqueCriteriaSurvivor45 target provenance trace extension
    · exact uniqueCriteriaSurvivor46 target provenance trace extension
    · exact uniqueCriteriaSurvivor47 target provenance trace extension
    · exact uniqueCriteriaSurvivor48 target provenance trace extension
    · exact uniqueCriteriaSurvivor49 target provenance trace extension
    · exact uniqueCriteriaSurvivor50 target provenance trace extension
    · exact uniqueCriteriaSurvivor51 target provenance trace extension
    · exact uniqueCriteriaSurvivor52 target provenance trace extension
    · exact uniqueCriteriaSurvivor53 target provenance trace extension
    · exact uniqueCriteriaSurvivor54 target provenance trace extension
    · exact uniqueCriteriaSurvivor55 target provenance trace extension
    · exact uniqueCriteriaSurvivor56 target provenance trace extension
    · exact uniqueCriteriaSurvivor57 target provenance trace extension
    · exact uniqueCriteriaSurvivor58 target provenance trace extension
    · exact uniqueCriteriaSurvivor59 target provenance trace extension
    · exact uniqueCriteriaSurvivor60 target provenance trace extension
    · exact uniqueCriteriaSurvivor61 target provenance trace extension
    · exact uniqueCriteriaSurvivor62 target provenance trace extension
    · exact uniqueCriteriaSurvivor63 target provenance trace extension
#print axioms MolecularSpectroscopyEntryReplay.uniqueCriteriaSurvivor
end MolecularSpectroscopyEntryReplay
