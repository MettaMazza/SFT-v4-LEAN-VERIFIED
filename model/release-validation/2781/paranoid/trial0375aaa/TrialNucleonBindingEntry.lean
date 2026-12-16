import SFT.Physics.NucleonBindingEntryGrammar
open SFT.Physics.NucleonBindingEntryGrammar
namespace NucleonBindingEntryReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria64 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria65 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria66 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria67 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria68 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria69 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria70 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria71 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria72 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria73 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria74 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria75 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria76 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria77 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria78 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria79 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria80 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria81 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria82 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria83 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria84 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria85 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria86 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria87 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria88 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria89 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria90 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria91 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria92 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria93 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria94 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria95 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria96 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria97 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria98 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria99 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria100 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria101 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria102 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria103 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria104 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria105 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria106 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria107 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria108 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria109 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria110 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria111 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria112 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria113 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria114 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria115 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria116 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria117 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria118 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria119 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria120 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria121 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria122 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria123 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria124 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria125 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria126 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria127 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria128 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria129 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria130 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria131 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria132 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria133 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria134 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria135 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria136 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria137 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria138 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria139 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria140 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria141 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria142 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria143 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria144 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria145 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria146 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria147 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria148 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria149 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria150 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria151 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria152 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria153 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria154 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria155 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria156 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria157 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria158 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria159 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria160 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria161 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria162 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria163 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria164 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria165 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria166 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria167 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria168 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria169 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria170 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria171 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria172 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria173 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria174 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria175 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria176 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria177 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria178 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria179 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria180 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria181 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria182 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria183 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria184 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria185 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria186 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria187 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria188 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria189 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria190 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria191 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria192 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria193 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria194 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria195 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria196 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria197 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria198 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria199 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria200 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria201 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria202 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria203 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria204 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria205 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria206 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria207 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria208 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria209 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria210 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria211 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria212 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria213 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria214 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria215 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria216 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria217 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria218 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria219 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria220 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria221 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria222 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria223 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria224 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria225 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria226 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria227 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria228 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria229 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria230 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria231 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria232 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria233 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria234 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria235 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria236 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria237 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria238 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria239 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria240 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria241 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria242 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria243 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria244 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria245 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria246 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria247 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria248 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria249 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria250 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria251 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria252 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria253 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria254 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria255 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk predecessor colour composition depth ledger binding flavour electromagnetic ordering target provenance extension =>
    cases predecessor <;> cases colour <;> cases composition <;> cases depth <;> cases ledger <;> cases binding <;> cases flavour <;> cases electromagnetic
    · exact sourceDecisionMatchesCriteria0 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria1 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria2 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria3 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria4 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria5 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria6 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria7 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria8 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria9 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria10 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria11 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria12 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria13 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria14 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria15 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria16 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria17 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria18 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria19 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria20 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria21 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria22 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria23 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria24 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria25 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria26 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria27 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria28 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria29 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria30 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria31 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria32 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria33 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria34 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria35 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria36 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria37 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria38 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria39 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria40 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria41 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria42 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria43 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria44 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria45 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria46 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria47 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria48 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria49 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria50 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria51 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria52 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria53 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria54 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria55 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria56 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria57 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria58 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria59 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria60 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria61 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria62 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria63 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria64 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria65 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria66 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria67 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria68 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria69 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria70 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria71 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria72 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria73 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria74 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria75 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria76 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria77 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria78 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria79 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria80 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria81 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria82 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria83 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria84 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria85 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria86 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria87 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria88 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria89 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria90 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria91 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria92 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria93 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria94 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria95 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria96 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria97 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria98 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria99 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria100 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria101 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria102 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria103 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria104 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria105 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria106 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria107 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria108 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria109 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria110 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria111 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria112 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria113 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria114 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria115 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria116 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria117 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria118 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria119 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria120 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria121 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria122 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria123 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria124 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria125 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria126 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria127 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria128 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria129 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria130 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria131 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria132 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria133 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria134 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria135 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria136 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria137 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria138 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria139 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria140 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria141 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria142 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria143 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria144 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria145 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria146 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria147 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria148 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria149 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria150 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria151 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria152 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria153 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria154 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria155 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria156 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria157 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria158 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria159 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria160 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria161 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria162 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria163 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria164 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria165 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria166 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria167 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria168 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria169 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria170 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria171 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria172 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria173 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria174 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria175 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria176 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria177 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria178 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria179 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria180 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria181 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria182 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria183 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria184 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria185 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria186 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria187 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria188 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria189 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria190 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria191 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria192 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria193 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria194 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria195 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria196 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria197 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria198 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria199 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria200 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria201 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria202 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria203 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria204 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria205 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria206 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria207 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria208 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria209 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria210 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria211 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria212 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria213 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria214 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria215 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria216 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria217 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria218 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria219 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria220 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria221 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria222 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria223 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria224 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria225 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria226 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria227 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria228 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria229 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria230 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria231 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria232 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria233 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria234 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria235 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria236 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria237 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria238 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria239 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria240 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria241 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria242 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria243 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria244 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria245 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria246 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria247 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria248 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria249 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria250 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria251 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria252 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria253 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria254 ordering target provenance extension
    · exact sourceDecisionMatchesCriteria255 ordering target provenance extension
#print axioms NucleonBindingEntryReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor64 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor65 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor66 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor67 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor68 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor69 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor70 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor71 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor72 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor73 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor74 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor75 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor76 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor77 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor78 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor79 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor80 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor81 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor82 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor83 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor84 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor85 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor86 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor87 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor88 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor89 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor90 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor91 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor92 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor93 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor94 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor95 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor96 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor97 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor98 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor99 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor100 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor101 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor102 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor103 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor104 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor105 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor106 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor107 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor108 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor109 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor110 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor111 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor112 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor113 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor114 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor115 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor116 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor117 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor118 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor119 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor120 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor121 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor122 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor123 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor124 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor125 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor126 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor127 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor128 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor129 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor130 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor131 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor132 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor133 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor134 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor135 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor136 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor137 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor138 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor139 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor140 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor141 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor142 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor143 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor144 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor145 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor146 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor147 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor148 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor149 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor150 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor151 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor152 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor153 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor154 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor155 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor156 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor157 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor158 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor159 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor160 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor161 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor162 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor163 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor164 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor165 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor166 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor167 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor168 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor169 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor170 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor171 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor172 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor173 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor174 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor175 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor176 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor177 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor178 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor179 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor180 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor181 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor182 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor183 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor184 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor185 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor186 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor187 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor188 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor189 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor190 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor191 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor192 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor193 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor194 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor195 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor196 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor197 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor198 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor199 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor200 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor201 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor202 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor203 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor204 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor205 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor206 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor207 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor208 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor209 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor210 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor211 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor212 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor213 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor214 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor215 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor216 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor217 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor218 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor219 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor220 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor221 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor222 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor223 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor224 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor225 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor226 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor227 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor228 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor229 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor230 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor231 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor232 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor233 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor234 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor235 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor236 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor237 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor238 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor239 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor240 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor241 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor242 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor243 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor244 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor245 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor246 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor247 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor248 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor249 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor250 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor251 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor252 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor253 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .rejected .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor254 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .rejected ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor255 (ordering : SFT.Physics.NucleonBindingEntryGrammar.Ordering) (target : SFT.Physics.NucleonBindingEntryGrammar.Target) (provenance : SFT.Physics.NucleonBindingEntryGrammar.Provenance) (extension : SFT.Physics.NucleonBindingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted .admitted .admitted ordering target provenance extension) = survivor := by
  cases ordering <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk predecessor colour composition depth ledger binding flavour electromagnetic ordering target provenance extension =>
    cases predecessor <;> cases colour <;> cases composition <;> cases depth <;> cases ledger <;> cases binding <;> cases flavour <;> cases electromagnetic
    · exact uniqueCriteriaSurvivor0 ordering target provenance extension
    · exact uniqueCriteriaSurvivor1 ordering target provenance extension
    · exact uniqueCriteriaSurvivor2 ordering target provenance extension
    · exact uniqueCriteriaSurvivor3 ordering target provenance extension
    · exact uniqueCriteriaSurvivor4 ordering target provenance extension
    · exact uniqueCriteriaSurvivor5 ordering target provenance extension
    · exact uniqueCriteriaSurvivor6 ordering target provenance extension
    · exact uniqueCriteriaSurvivor7 ordering target provenance extension
    · exact uniqueCriteriaSurvivor8 ordering target provenance extension
    · exact uniqueCriteriaSurvivor9 ordering target provenance extension
    · exact uniqueCriteriaSurvivor10 ordering target provenance extension
    · exact uniqueCriteriaSurvivor11 ordering target provenance extension
    · exact uniqueCriteriaSurvivor12 ordering target provenance extension
    · exact uniqueCriteriaSurvivor13 ordering target provenance extension
    · exact uniqueCriteriaSurvivor14 ordering target provenance extension
    · exact uniqueCriteriaSurvivor15 ordering target provenance extension
    · exact uniqueCriteriaSurvivor16 ordering target provenance extension
    · exact uniqueCriteriaSurvivor17 ordering target provenance extension
    · exact uniqueCriteriaSurvivor18 ordering target provenance extension
    · exact uniqueCriteriaSurvivor19 ordering target provenance extension
    · exact uniqueCriteriaSurvivor20 ordering target provenance extension
    · exact uniqueCriteriaSurvivor21 ordering target provenance extension
    · exact uniqueCriteriaSurvivor22 ordering target provenance extension
    · exact uniqueCriteriaSurvivor23 ordering target provenance extension
    · exact uniqueCriteriaSurvivor24 ordering target provenance extension
    · exact uniqueCriteriaSurvivor25 ordering target provenance extension
    · exact uniqueCriteriaSurvivor26 ordering target provenance extension
    · exact uniqueCriteriaSurvivor27 ordering target provenance extension
    · exact uniqueCriteriaSurvivor28 ordering target provenance extension
    · exact uniqueCriteriaSurvivor29 ordering target provenance extension
    · exact uniqueCriteriaSurvivor30 ordering target provenance extension
    · exact uniqueCriteriaSurvivor31 ordering target provenance extension
    · exact uniqueCriteriaSurvivor32 ordering target provenance extension
    · exact uniqueCriteriaSurvivor33 ordering target provenance extension
    · exact uniqueCriteriaSurvivor34 ordering target provenance extension
    · exact uniqueCriteriaSurvivor35 ordering target provenance extension
    · exact uniqueCriteriaSurvivor36 ordering target provenance extension
    · exact uniqueCriteriaSurvivor37 ordering target provenance extension
    · exact uniqueCriteriaSurvivor38 ordering target provenance extension
    · exact uniqueCriteriaSurvivor39 ordering target provenance extension
    · exact uniqueCriteriaSurvivor40 ordering target provenance extension
    · exact uniqueCriteriaSurvivor41 ordering target provenance extension
    · exact uniqueCriteriaSurvivor42 ordering target provenance extension
    · exact uniqueCriteriaSurvivor43 ordering target provenance extension
    · exact uniqueCriteriaSurvivor44 ordering target provenance extension
    · exact uniqueCriteriaSurvivor45 ordering target provenance extension
    · exact uniqueCriteriaSurvivor46 ordering target provenance extension
    · exact uniqueCriteriaSurvivor47 ordering target provenance extension
    · exact uniqueCriteriaSurvivor48 ordering target provenance extension
    · exact uniqueCriteriaSurvivor49 ordering target provenance extension
    · exact uniqueCriteriaSurvivor50 ordering target provenance extension
    · exact uniqueCriteriaSurvivor51 ordering target provenance extension
    · exact uniqueCriteriaSurvivor52 ordering target provenance extension
    · exact uniqueCriteriaSurvivor53 ordering target provenance extension
    · exact uniqueCriteriaSurvivor54 ordering target provenance extension
    · exact uniqueCriteriaSurvivor55 ordering target provenance extension
    · exact uniqueCriteriaSurvivor56 ordering target provenance extension
    · exact uniqueCriteriaSurvivor57 ordering target provenance extension
    · exact uniqueCriteriaSurvivor58 ordering target provenance extension
    · exact uniqueCriteriaSurvivor59 ordering target provenance extension
    · exact uniqueCriteriaSurvivor60 ordering target provenance extension
    · exact uniqueCriteriaSurvivor61 ordering target provenance extension
    · exact uniqueCriteriaSurvivor62 ordering target provenance extension
    · exact uniqueCriteriaSurvivor63 ordering target provenance extension
    · exact uniqueCriteriaSurvivor64 ordering target provenance extension
    · exact uniqueCriteriaSurvivor65 ordering target provenance extension
    · exact uniqueCriteriaSurvivor66 ordering target provenance extension
    · exact uniqueCriteriaSurvivor67 ordering target provenance extension
    · exact uniqueCriteriaSurvivor68 ordering target provenance extension
    · exact uniqueCriteriaSurvivor69 ordering target provenance extension
    · exact uniqueCriteriaSurvivor70 ordering target provenance extension
    · exact uniqueCriteriaSurvivor71 ordering target provenance extension
    · exact uniqueCriteriaSurvivor72 ordering target provenance extension
    · exact uniqueCriteriaSurvivor73 ordering target provenance extension
    · exact uniqueCriteriaSurvivor74 ordering target provenance extension
    · exact uniqueCriteriaSurvivor75 ordering target provenance extension
    · exact uniqueCriteriaSurvivor76 ordering target provenance extension
    · exact uniqueCriteriaSurvivor77 ordering target provenance extension
    · exact uniqueCriteriaSurvivor78 ordering target provenance extension
    · exact uniqueCriteriaSurvivor79 ordering target provenance extension
    · exact uniqueCriteriaSurvivor80 ordering target provenance extension
    · exact uniqueCriteriaSurvivor81 ordering target provenance extension
    · exact uniqueCriteriaSurvivor82 ordering target provenance extension
    · exact uniqueCriteriaSurvivor83 ordering target provenance extension
    · exact uniqueCriteriaSurvivor84 ordering target provenance extension
    · exact uniqueCriteriaSurvivor85 ordering target provenance extension
    · exact uniqueCriteriaSurvivor86 ordering target provenance extension
    · exact uniqueCriteriaSurvivor87 ordering target provenance extension
    · exact uniqueCriteriaSurvivor88 ordering target provenance extension
    · exact uniqueCriteriaSurvivor89 ordering target provenance extension
    · exact uniqueCriteriaSurvivor90 ordering target provenance extension
    · exact uniqueCriteriaSurvivor91 ordering target provenance extension
    · exact uniqueCriteriaSurvivor92 ordering target provenance extension
    · exact uniqueCriteriaSurvivor93 ordering target provenance extension
    · exact uniqueCriteriaSurvivor94 ordering target provenance extension
    · exact uniqueCriteriaSurvivor95 ordering target provenance extension
    · exact uniqueCriteriaSurvivor96 ordering target provenance extension
    · exact uniqueCriteriaSurvivor97 ordering target provenance extension
    · exact uniqueCriteriaSurvivor98 ordering target provenance extension
    · exact uniqueCriteriaSurvivor99 ordering target provenance extension
    · exact uniqueCriteriaSurvivor100 ordering target provenance extension
    · exact uniqueCriteriaSurvivor101 ordering target provenance extension
    · exact uniqueCriteriaSurvivor102 ordering target provenance extension
    · exact uniqueCriteriaSurvivor103 ordering target provenance extension
    · exact uniqueCriteriaSurvivor104 ordering target provenance extension
    · exact uniqueCriteriaSurvivor105 ordering target provenance extension
    · exact uniqueCriteriaSurvivor106 ordering target provenance extension
    · exact uniqueCriteriaSurvivor107 ordering target provenance extension
    · exact uniqueCriteriaSurvivor108 ordering target provenance extension
    · exact uniqueCriteriaSurvivor109 ordering target provenance extension
    · exact uniqueCriteriaSurvivor110 ordering target provenance extension
    · exact uniqueCriteriaSurvivor111 ordering target provenance extension
    · exact uniqueCriteriaSurvivor112 ordering target provenance extension
    · exact uniqueCriteriaSurvivor113 ordering target provenance extension
    · exact uniqueCriteriaSurvivor114 ordering target provenance extension
    · exact uniqueCriteriaSurvivor115 ordering target provenance extension
    · exact uniqueCriteriaSurvivor116 ordering target provenance extension
    · exact uniqueCriteriaSurvivor117 ordering target provenance extension
    · exact uniqueCriteriaSurvivor118 ordering target provenance extension
    · exact uniqueCriteriaSurvivor119 ordering target provenance extension
    · exact uniqueCriteriaSurvivor120 ordering target provenance extension
    · exact uniqueCriteriaSurvivor121 ordering target provenance extension
    · exact uniqueCriteriaSurvivor122 ordering target provenance extension
    · exact uniqueCriteriaSurvivor123 ordering target provenance extension
    · exact uniqueCriteriaSurvivor124 ordering target provenance extension
    · exact uniqueCriteriaSurvivor125 ordering target provenance extension
    · exact uniqueCriteriaSurvivor126 ordering target provenance extension
    · exact uniqueCriteriaSurvivor127 ordering target provenance extension
    · exact uniqueCriteriaSurvivor128 ordering target provenance extension
    · exact uniqueCriteriaSurvivor129 ordering target provenance extension
    · exact uniqueCriteriaSurvivor130 ordering target provenance extension
    · exact uniqueCriteriaSurvivor131 ordering target provenance extension
    · exact uniqueCriteriaSurvivor132 ordering target provenance extension
    · exact uniqueCriteriaSurvivor133 ordering target provenance extension
    · exact uniqueCriteriaSurvivor134 ordering target provenance extension
    · exact uniqueCriteriaSurvivor135 ordering target provenance extension
    · exact uniqueCriteriaSurvivor136 ordering target provenance extension
    · exact uniqueCriteriaSurvivor137 ordering target provenance extension
    · exact uniqueCriteriaSurvivor138 ordering target provenance extension
    · exact uniqueCriteriaSurvivor139 ordering target provenance extension
    · exact uniqueCriteriaSurvivor140 ordering target provenance extension
    · exact uniqueCriteriaSurvivor141 ordering target provenance extension
    · exact uniqueCriteriaSurvivor142 ordering target provenance extension
    · exact uniqueCriteriaSurvivor143 ordering target provenance extension
    · exact uniqueCriteriaSurvivor144 ordering target provenance extension
    · exact uniqueCriteriaSurvivor145 ordering target provenance extension
    · exact uniqueCriteriaSurvivor146 ordering target provenance extension
    · exact uniqueCriteriaSurvivor147 ordering target provenance extension
    · exact uniqueCriteriaSurvivor148 ordering target provenance extension
    · exact uniqueCriteriaSurvivor149 ordering target provenance extension
    · exact uniqueCriteriaSurvivor150 ordering target provenance extension
    · exact uniqueCriteriaSurvivor151 ordering target provenance extension
    · exact uniqueCriteriaSurvivor152 ordering target provenance extension
    · exact uniqueCriteriaSurvivor153 ordering target provenance extension
    · exact uniqueCriteriaSurvivor154 ordering target provenance extension
    · exact uniqueCriteriaSurvivor155 ordering target provenance extension
    · exact uniqueCriteriaSurvivor156 ordering target provenance extension
    · exact uniqueCriteriaSurvivor157 ordering target provenance extension
    · exact uniqueCriteriaSurvivor158 ordering target provenance extension
    · exact uniqueCriteriaSurvivor159 ordering target provenance extension
    · exact uniqueCriteriaSurvivor160 ordering target provenance extension
    · exact uniqueCriteriaSurvivor161 ordering target provenance extension
    · exact uniqueCriteriaSurvivor162 ordering target provenance extension
    · exact uniqueCriteriaSurvivor163 ordering target provenance extension
    · exact uniqueCriteriaSurvivor164 ordering target provenance extension
    · exact uniqueCriteriaSurvivor165 ordering target provenance extension
    · exact uniqueCriteriaSurvivor166 ordering target provenance extension
    · exact uniqueCriteriaSurvivor167 ordering target provenance extension
    · exact uniqueCriteriaSurvivor168 ordering target provenance extension
    · exact uniqueCriteriaSurvivor169 ordering target provenance extension
    · exact uniqueCriteriaSurvivor170 ordering target provenance extension
    · exact uniqueCriteriaSurvivor171 ordering target provenance extension
    · exact uniqueCriteriaSurvivor172 ordering target provenance extension
    · exact uniqueCriteriaSurvivor173 ordering target provenance extension
    · exact uniqueCriteriaSurvivor174 ordering target provenance extension
    · exact uniqueCriteriaSurvivor175 ordering target provenance extension
    · exact uniqueCriteriaSurvivor176 ordering target provenance extension
    · exact uniqueCriteriaSurvivor177 ordering target provenance extension
    · exact uniqueCriteriaSurvivor178 ordering target provenance extension
    · exact uniqueCriteriaSurvivor179 ordering target provenance extension
    · exact uniqueCriteriaSurvivor180 ordering target provenance extension
    · exact uniqueCriteriaSurvivor181 ordering target provenance extension
    · exact uniqueCriteriaSurvivor182 ordering target provenance extension
    · exact uniqueCriteriaSurvivor183 ordering target provenance extension
    · exact uniqueCriteriaSurvivor184 ordering target provenance extension
    · exact uniqueCriteriaSurvivor185 ordering target provenance extension
    · exact uniqueCriteriaSurvivor186 ordering target provenance extension
    · exact uniqueCriteriaSurvivor187 ordering target provenance extension
    · exact uniqueCriteriaSurvivor188 ordering target provenance extension
    · exact uniqueCriteriaSurvivor189 ordering target provenance extension
    · exact uniqueCriteriaSurvivor190 ordering target provenance extension
    · exact uniqueCriteriaSurvivor191 ordering target provenance extension
    · exact uniqueCriteriaSurvivor192 ordering target provenance extension
    · exact uniqueCriteriaSurvivor193 ordering target provenance extension
    · exact uniqueCriteriaSurvivor194 ordering target provenance extension
    · exact uniqueCriteriaSurvivor195 ordering target provenance extension
    · exact uniqueCriteriaSurvivor196 ordering target provenance extension
    · exact uniqueCriteriaSurvivor197 ordering target provenance extension
    · exact uniqueCriteriaSurvivor198 ordering target provenance extension
    · exact uniqueCriteriaSurvivor199 ordering target provenance extension
    · exact uniqueCriteriaSurvivor200 ordering target provenance extension
    · exact uniqueCriteriaSurvivor201 ordering target provenance extension
    · exact uniqueCriteriaSurvivor202 ordering target provenance extension
    · exact uniqueCriteriaSurvivor203 ordering target provenance extension
    · exact uniqueCriteriaSurvivor204 ordering target provenance extension
    · exact uniqueCriteriaSurvivor205 ordering target provenance extension
    · exact uniqueCriteriaSurvivor206 ordering target provenance extension
    · exact uniqueCriteriaSurvivor207 ordering target provenance extension
    · exact uniqueCriteriaSurvivor208 ordering target provenance extension
    · exact uniqueCriteriaSurvivor209 ordering target provenance extension
    · exact uniqueCriteriaSurvivor210 ordering target provenance extension
    · exact uniqueCriteriaSurvivor211 ordering target provenance extension
    · exact uniqueCriteriaSurvivor212 ordering target provenance extension
    · exact uniqueCriteriaSurvivor213 ordering target provenance extension
    · exact uniqueCriteriaSurvivor214 ordering target provenance extension
    · exact uniqueCriteriaSurvivor215 ordering target provenance extension
    · exact uniqueCriteriaSurvivor216 ordering target provenance extension
    · exact uniqueCriteriaSurvivor217 ordering target provenance extension
    · exact uniqueCriteriaSurvivor218 ordering target provenance extension
    · exact uniqueCriteriaSurvivor219 ordering target provenance extension
    · exact uniqueCriteriaSurvivor220 ordering target provenance extension
    · exact uniqueCriteriaSurvivor221 ordering target provenance extension
    · exact uniqueCriteriaSurvivor222 ordering target provenance extension
    · exact uniqueCriteriaSurvivor223 ordering target provenance extension
    · exact uniqueCriteriaSurvivor224 ordering target provenance extension
    · exact uniqueCriteriaSurvivor225 ordering target provenance extension
    · exact uniqueCriteriaSurvivor226 ordering target provenance extension
    · exact uniqueCriteriaSurvivor227 ordering target provenance extension
    · exact uniqueCriteriaSurvivor228 ordering target provenance extension
    · exact uniqueCriteriaSurvivor229 ordering target provenance extension
    · exact uniqueCriteriaSurvivor230 ordering target provenance extension
    · exact uniqueCriteriaSurvivor231 ordering target provenance extension
    · exact uniqueCriteriaSurvivor232 ordering target provenance extension
    · exact uniqueCriteriaSurvivor233 ordering target provenance extension
    · exact uniqueCriteriaSurvivor234 ordering target provenance extension
    · exact uniqueCriteriaSurvivor235 ordering target provenance extension
    · exact uniqueCriteriaSurvivor236 ordering target provenance extension
    · exact uniqueCriteriaSurvivor237 ordering target provenance extension
    · exact uniqueCriteriaSurvivor238 ordering target provenance extension
    · exact uniqueCriteriaSurvivor239 ordering target provenance extension
    · exact uniqueCriteriaSurvivor240 ordering target provenance extension
    · exact uniqueCriteriaSurvivor241 ordering target provenance extension
    · exact uniqueCriteriaSurvivor242 ordering target provenance extension
    · exact uniqueCriteriaSurvivor243 ordering target provenance extension
    · exact uniqueCriteriaSurvivor244 ordering target provenance extension
    · exact uniqueCriteriaSurvivor245 ordering target provenance extension
    · exact uniqueCriteriaSurvivor246 ordering target provenance extension
    · exact uniqueCriteriaSurvivor247 ordering target provenance extension
    · exact uniqueCriteriaSurvivor248 ordering target provenance extension
    · exact uniqueCriteriaSurvivor249 ordering target provenance extension
    · exact uniqueCriteriaSurvivor250 ordering target provenance extension
    · exact uniqueCriteriaSurvivor251 ordering target provenance extension
    · exact uniqueCriteriaSurvivor252 ordering target provenance extension
    · exact uniqueCriteriaSurvivor253 ordering target provenance extension
    · exact uniqueCriteriaSurvivor254 ordering target provenance extension
    · exact uniqueCriteriaSurvivor255 ordering target provenance extension
#print axioms NucleonBindingEntryReplay.uniqueCriteriaSurvivor
end NucleonBindingEntryReplay
