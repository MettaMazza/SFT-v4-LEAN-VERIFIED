import SFT.Physics.DarkBaryonGrammar
open SFT.Physics.DarkBaryonGrammar
namespace DarkBaryonReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk carrier volume cover partition leading orbit deepening target provenance extension =>
    cases carrier <;> cases volume <;> cases cover <;> cases partition <;> cases leading <;> cases orbit
    · exact sourceDecisionMatchesCriteria0 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria1 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria2 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria3 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria4 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria5 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria6 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria7 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria8 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria9 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria10 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria11 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria12 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria13 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria14 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria15 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria16 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria17 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria18 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria19 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria20 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria21 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria22 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria23 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria24 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria25 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria26 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria27 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria28 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria29 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria30 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria31 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria32 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria33 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria34 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria35 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria36 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria37 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria38 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria39 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria40 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria41 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria42 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria43 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria44 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria45 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria46 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria47 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria48 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria49 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria50 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria51 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria52 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria53 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria54 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria55 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria56 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria57 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria58 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria59 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria60 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria61 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria62 deepening target provenance extension
    · exact sourceDecisionMatchesCriteria63 deepening target provenance extension
#print axioms DarkBaryonReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (deepening : SFT.Physics.DarkBaryonGrammar.Deepening) (target : SFT.Physics.DarkBaryonGrammar.Target) (provenance : SFT.Physics.DarkBaryonGrammar.Provenance) (extension : SFT.Physics.DarkBaryonGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted deepening target provenance extension) = survivor := by
  cases deepening <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk carrier volume cover partition leading orbit deepening target provenance extension =>
    cases carrier <;> cases volume <;> cases cover <;> cases partition <;> cases leading <;> cases orbit
    · exact uniqueCriteriaSurvivor0 deepening target provenance extension
    · exact uniqueCriteriaSurvivor1 deepening target provenance extension
    · exact uniqueCriteriaSurvivor2 deepening target provenance extension
    · exact uniqueCriteriaSurvivor3 deepening target provenance extension
    · exact uniqueCriteriaSurvivor4 deepening target provenance extension
    · exact uniqueCriteriaSurvivor5 deepening target provenance extension
    · exact uniqueCriteriaSurvivor6 deepening target provenance extension
    · exact uniqueCriteriaSurvivor7 deepening target provenance extension
    · exact uniqueCriteriaSurvivor8 deepening target provenance extension
    · exact uniqueCriteriaSurvivor9 deepening target provenance extension
    · exact uniqueCriteriaSurvivor10 deepening target provenance extension
    · exact uniqueCriteriaSurvivor11 deepening target provenance extension
    · exact uniqueCriteriaSurvivor12 deepening target provenance extension
    · exact uniqueCriteriaSurvivor13 deepening target provenance extension
    · exact uniqueCriteriaSurvivor14 deepening target provenance extension
    · exact uniqueCriteriaSurvivor15 deepening target provenance extension
    · exact uniqueCriteriaSurvivor16 deepening target provenance extension
    · exact uniqueCriteriaSurvivor17 deepening target provenance extension
    · exact uniqueCriteriaSurvivor18 deepening target provenance extension
    · exact uniqueCriteriaSurvivor19 deepening target provenance extension
    · exact uniqueCriteriaSurvivor20 deepening target provenance extension
    · exact uniqueCriteriaSurvivor21 deepening target provenance extension
    · exact uniqueCriteriaSurvivor22 deepening target provenance extension
    · exact uniqueCriteriaSurvivor23 deepening target provenance extension
    · exact uniqueCriteriaSurvivor24 deepening target provenance extension
    · exact uniqueCriteriaSurvivor25 deepening target provenance extension
    · exact uniqueCriteriaSurvivor26 deepening target provenance extension
    · exact uniqueCriteriaSurvivor27 deepening target provenance extension
    · exact uniqueCriteriaSurvivor28 deepening target provenance extension
    · exact uniqueCriteriaSurvivor29 deepening target provenance extension
    · exact uniqueCriteriaSurvivor30 deepening target provenance extension
    · exact uniqueCriteriaSurvivor31 deepening target provenance extension
    · exact uniqueCriteriaSurvivor32 deepening target provenance extension
    · exact uniqueCriteriaSurvivor33 deepening target provenance extension
    · exact uniqueCriteriaSurvivor34 deepening target provenance extension
    · exact uniqueCriteriaSurvivor35 deepening target provenance extension
    · exact uniqueCriteriaSurvivor36 deepening target provenance extension
    · exact uniqueCriteriaSurvivor37 deepening target provenance extension
    · exact uniqueCriteriaSurvivor38 deepening target provenance extension
    · exact uniqueCriteriaSurvivor39 deepening target provenance extension
    · exact uniqueCriteriaSurvivor40 deepening target provenance extension
    · exact uniqueCriteriaSurvivor41 deepening target provenance extension
    · exact uniqueCriteriaSurvivor42 deepening target provenance extension
    · exact uniqueCriteriaSurvivor43 deepening target provenance extension
    · exact uniqueCriteriaSurvivor44 deepening target provenance extension
    · exact uniqueCriteriaSurvivor45 deepening target provenance extension
    · exact uniqueCriteriaSurvivor46 deepening target provenance extension
    · exact uniqueCriteriaSurvivor47 deepening target provenance extension
    · exact uniqueCriteriaSurvivor48 deepening target provenance extension
    · exact uniqueCriteriaSurvivor49 deepening target provenance extension
    · exact uniqueCriteriaSurvivor50 deepening target provenance extension
    · exact uniqueCriteriaSurvivor51 deepening target provenance extension
    · exact uniqueCriteriaSurvivor52 deepening target provenance extension
    · exact uniqueCriteriaSurvivor53 deepening target provenance extension
    · exact uniqueCriteriaSurvivor54 deepening target provenance extension
    · exact uniqueCriteriaSurvivor55 deepening target provenance extension
    · exact uniqueCriteriaSurvivor56 deepening target provenance extension
    · exact uniqueCriteriaSurvivor57 deepening target provenance extension
    · exact uniqueCriteriaSurvivor58 deepening target provenance extension
    · exact uniqueCriteriaSurvivor59 deepening target provenance extension
    · exact uniqueCriteriaSurvivor60 deepening target provenance extension
    · exact uniqueCriteriaSurvivor61 deepening target provenance extension
    · exact uniqueCriteriaSurvivor62 deepening target provenance extension
    · exact uniqueCriteriaSurvivor63 deepening target provenance extension
#print axioms DarkBaryonReplay.uniqueCriteriaSurvivor
end DarkBaryonReplay
