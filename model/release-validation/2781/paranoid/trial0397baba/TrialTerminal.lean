import SFT.Physics.TerminalGrammar
open SFT.Physics.TerminalGrammar
namespace TerminalReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk base order support down up channel orientation target provenance extension =>
    cases base <;> cases order <;> cases support <;> cases down <;> cases up <;> cases channel
    · exact sourceDecisionMatchesCriteria0 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria1 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria2 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria3 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria4 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria5 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria6 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria7 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria8 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria9 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria10 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria11 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria12 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria13 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria14 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria15 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria16 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria17 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria18 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria19 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria20 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria21 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria22 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria23 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria24 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria25 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria26 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria27 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria28 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria29 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria30 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria31 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria32 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria33 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria34 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria35 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria36 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria37 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria38 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria39 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria40 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria41 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria42 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria43 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria44 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria45 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria46 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria47 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria48 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria49 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria50 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria51 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria52 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria53 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria54 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria55 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria56 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria57 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria58 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria59 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria60 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria61 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria62 orientation target provenance extension
    · exact sourceDecisionMatchesCriteria63 orientation target provenance extension
#print axioms TerminalReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (orientation : SFT.Physics.TerminalGrammar.Orientation) (target : SFT.Physics.TerminalGrammar.Target) (provenance : SFT.Physics.TerminalGrammar.Provenance) (extension : SFT.Physics.TerminalGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted orientation target provenance extension) = survivor := by
  cases orientation <;> cases target <;> cases provenance <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk base order support down up channel orientation target provenance extension =>
    cases base <;> cases order <;> cases support <;> cases down <;> cases up <;> cases channel
    · exact uniqueCriteriaSurvivor0 orientation target provenance extension
    · exact uniqueCriteriaSurvivor1 orientation target provenance extension
    · exact uniqueCriteriaSurvivor2 orientation target provenance extension
    · exact uniqueCriteriaSurvivor3 orientation target provenance extension
    · exact uniqueCriteriaSurvivor4 orientation target provenance extension
    · exact uniqueCriteriaSurvivor5 orientation target provenance extension
    · exact uniqueCriteriaSurvivor6 orientation target provenance extension
    · exact uniqueCriteriaSurvivor7 orientation target provenance extension
    · exact uniqueCriteriaSurvivor8 orientation target provenance extension
    · exact uniqueCriteriaSurvivor9 orientation target provenance extension
    · exact uniqueCriteriaSurvivor10 orientation target provenance extension
    · exact uniqueCriteriaSurvivor11 orientation target provenance extension
    · exact uniqueCriteriaSurvivor12 orientation target provenance extension
    · exact uniqueCriteriaSurvivor13 orientation target provenance extension
    · exact uniqueCriteriaSurvivor14 orientation target provenance extension
    · exact uniqueCriteriaSurvivor15 orientation target provenance extension
    · exact uniqueCriteriaSurvivor16 orientation target provenance extension
    · exact uniqueCriteriaSurvivor17 orientation target provenance extension
    · exact uniqueCriteriaSurvivor18 orientation target provenance extension
    · exact uniqueCriteriaSurvivor19 orientation target provenance extension
    · exact uniqueCriteriaSurvivor20 orientation target provenance extension
    · exact uniqueCriteriaSurvivor21 orientation target provenance extension
    · exact uniqueCriteriaSurvivor22 orientation target provenance extension
    · exact uniqueCriteriaSurvivor23 orientation target provenance extension
    · exact uniqueCriteriaSurvivor24 orientation target provenance extension
    · exact uniqueCriteriaSurvivor25 orientation target provenance extension
    · exact uniqueCriteriaSurvivor26 orientation target provenance extension
    · exact uniqueCriteriaSurvivor27 orientation target provenance extension
    · exact uniqueCriteriaSurvivor28 orientation target provenance extension
    · exact uniqueCriteriaSurvivor29 orientation target provenance extension
    · exact uniqueCriteriaSurvivor30 orientation target provenance extension
    · exact uniqueCriteriaSurvivor31 orientation target provenance extension
    · exact uniqueCriteriaSurvivor32 orientation target provenance extension
    · exact uniqueCriteriaSurvivor33 orientation target provenance extension
    · exact uniqueCriteriaSurvivor34 orientation target provenance extension
    · exact uniqueCriteriaSurvivor35 orientation target provenance extension
    · exact uniqueCriteriaSurvivor36 orientation target provenance extension
    · exact uniqueCriteriaSurvivor37 orientation target provenance extension
    · exact uniqueCriteriaSurvivor38 orientation target provenance extension
    · exact uniqueCriteriaSurvivor39 orientation target provenance extension
    · exact uniqueCriteriaSurvivor40 orientation target provenance extension
    · exact uniqueCriteriaSurvivor41 orientation target provenance extension
    · exact uniqueCriteriaSurvivor42 orientation target provenance extension
    · exact uniqueCriteriaSurvivor43 orientation target provenance extension
    · exact uniqueCriteriaSurvivor44 orientation target provenance extension
    · exact uniqueCriteriaSurvivor45 orientation target provenance extension
    · exact uniqueCriteriaSurvivor46 orientation target provenance extension
    · exact uniqueCriteriaSurvivor47 orientation target provenance extension
    · exact uniqueCriteriaSurvivor48 orientation target provenance extension
    · exact uniqueCriteriaSurvivor49 orientation target provenance extension
    · exact uniqueCriteriaSurvivor50 orientation target provenance extension
    · exact uniqueCriteriaSurvivor51 orientation target provenance extension
    · exact uniqueCriteriaSurvivor52 orientation target provenance extension
    · exact uniqueCriteriaSurvivor53 orientation target provenance extension
    · exact uniqueCriteriaSurvivor54 orientation target provenance extension
    · exact uniqueCriteriaSurvivor55 orientation target provenance extension
    · exact uniqueCriteriaSurvivor56 orientation target provenance extension
    · exact uniqueCriteriaSurvivor57 orientation target provenance extension
    · exact uniqueCriteriaSurvivor58 orientation target provenance extension
    · exact uniqueCriteriaSurvivor59 orientation target provenance extension
    · exact uniqueCriteriaSurvivor60 orientation target provenance extension
    · exact uniqueCriteriaSurvivor61 orientation target provenance extension
    · exact uniqueCriteriaSurvivor62 orientation target provenance extension
    · exact uniqueCriteriaSurvivor63 orientation target provenance extension
#print axioms TerminalReplay.uniqueCriteriaSurvivor
end TerminalReplay
