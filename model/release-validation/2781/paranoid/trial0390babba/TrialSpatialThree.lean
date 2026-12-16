import SFT.Physics.SpatialThreeGrammar
open SFT.Physics.SpatialThreeGrammar
namespace SpatialThreeReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria64 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria65 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria66 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria67 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria68 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria69 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria70 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria71 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria72 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria73 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria74 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria75 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria76 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria77 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria78 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria79 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria80 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria81 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria82 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria83 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria84 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria85 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria86 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria87 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria88 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria89 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria90 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria91 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria92 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria93 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria94 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria95 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria96 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria97 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria98 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria99 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria100 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria101 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria102 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria103 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria104 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria105 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria106 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria107 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria108 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria109 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria110 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria111 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria112 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria113 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria114 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria115 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria116 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria117 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria118 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria119 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria120 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria121 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria122 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria123 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria124 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria125 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria126 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria127 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk carrier lower upper interval census value crosslock measurement extension =>
    cases carrier <;> cases lower <;> cases upper <;> cases interval <;> cases census <;> cases value
    · exact sourceDecisionMatchesCriteria0 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria1 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria2 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria3 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria4 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria5 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria6 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria7 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria8 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria9 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria10 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria11 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria12 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria13 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria14 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria15 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria16 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria17 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria18 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria19 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria20 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria21 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria22 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria23 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria24 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria25 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria26 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria27 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria28 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria29 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria30 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria31 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria32 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria33 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria34 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria35 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria36 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria37 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria38 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria39 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria40 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria41 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria42 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria43 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria44 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria45 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria46 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria47 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria48 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria49 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria50 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria51 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria52 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria53 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria54 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria55 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria56 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria57 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria58 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria59 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria60 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria61 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria62 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria63 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria64 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria65 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria66 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria67 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria68 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria69 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria70 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria71 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria72 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria73 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria74 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria75 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria76 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria77 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria78 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria79 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria80 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria81 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria82 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria83 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria84 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria85 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria86 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria87 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria88 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria89 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria90 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria91 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria92 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria93 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria94 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria95 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria96 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria97 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria98 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria99 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria100 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria101 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria102 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria103 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria104 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria105 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria106 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria107 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria108 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria109 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria110 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria111 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria112 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria113 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria114 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria115 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria116 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria117 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria118 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria119 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria120 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria121 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria122 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria123 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria124 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria125 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria126 crosslock measurement extension
    · exact sourceDecisionMatchesCriteria127 crosslock measurement extension
#print axioms SpatialThreeReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor64 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor65 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor66 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor67 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor68 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor69 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor70 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor71 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor72 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor73 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor74 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor75 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor76 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor77 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor78 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor79 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor80 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor81 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor82 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor83 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor84 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor85 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor86 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor87 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor88 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor89 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor90 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor91 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor92 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor93 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor94 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor95 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor96 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor97 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor98 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor99 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor100 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor101 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor102 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor103 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor104 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor105 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor106 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor107 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor108 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor109 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor110 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor111 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor112 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor113 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor114 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor115 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor116 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor117 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor118 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor119 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor120 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor121 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor122 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor123 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor124 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected0 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor125 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor126 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected2 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor127 (crosslock : SFT.Physics.SpatialThreeGrammar.Crosslock) (measurement : SFT.Physics.SpatialThreeGrammar.Measurement) (extension : SFT.Physics.SpatialThreeGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected3 crosslock measurement extension) = survivor := by
  cases crosslock <;> cases measurement <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk carrier lower upper interval census value crosslock measurement extension =>
    cases carrier <;> cases lower <;> cases upper <;> cases interval <;> cases census <;> cases value
    · exact uniqueCriteriaSurvivor0 crosslock measurement extension
    · exact uniqueCriteriaSurvivor1 crosslock measurement extension
    · exact uniqueCriteriaSurvivor2 crosslock measurement extension
    · exact uniqueCriteriaSurvivor3 crosslock measurement extension
    · exact uniqueCriteriaSurvivor4 crosslock measurement extension
    · exact uniqueCriteriaSurvivor5 crosslock measurement extension
    · exact uniqueCriteriaSurvivor6 crosslock measurement extension
    · exact uniqueCriteriaSurvivor7 crosslock measurement extension
    · exact uniqueCriteriaSurvivor8 crosslock measurement extension
    · exact uniqueCriteriaSurvivor9 crosslock measurement extension
    · exact uniqueCriteriaSurvivor10 crosslock measurement extension
    · exact uniqueCriteriaSurvivor11 crosslock measurement extension
    · exact uniqueCriteriaSurvivor12 crosslock measurement extension
    · exact uniqueCriteriaSurvivor13 crosslock measurement extension
    · exact uniqueCriteriaSurvivor14 crosslock measurement extension
    · exact uniqueCriteriaSurvivor15 crosslock measurement extension
    · exact uniqueCriteriaSurvivor16 crosslock measurement extension
    · exact uniqueCriteriaSurvivor17 crosslock measurement extension
    · exact uniqueCriteriaSurvivor18 crosslock measurement extension
    · exact uniqueCriteriaSurvivor19 crosslock measurement extension
    · exact uniqueCriteriaSurvivor20 crosslock measurement extension
    · exact uniqueCriteriaSurvivor21 crosslock measurement extension
    · exact uniqueCriteriaSurvivor22 crosslock measurement extension
    · exact uniqueCriteriaSurvivor23 crosslock measurement extension
    · exact uniqueCriteriaSurvivor24 crosslock measurement extension
    · exact uniqueCriteriaSurvivor25 crosslock measurement extension
    · exact uniqueCriteriaSurvivor26 crosslock measurement extension
    · exact uniqueCriteriaSurvivor27 crosslock measurement extension
    · exact uniqueCriteriaSurvivor28 crosslock measurement extension
    · exact uniqueCriteriaSurvivor29 crosslock measurement extension
    · exact uniqueCriteriaSurvivor30 crosslock measurement extension
    · exact uniqueCriteriaSurvivor31 crosslock measurement extension
    · exact uniqueCriteriaSurvivor32 crosslock measurement extension
    · exact uniqueCriteriaSurvivor33 crosslock measurement extension
    · exact uniqueCriteriaSurvivor34 crosslock measurement extension
    · exact uniqueCriteriaSurvivor35 crosslock measurement extension
    · exact uniqueCriteriaSurvivor36 crosslock measurement extension
    · exact uniqueCriteriaSurvivor37 crosslock measurement extension
    · exact uniqueCriteriaSurvivor38 crosslock measurement extension
    · exact uniqueCriteriaSurvivor39 crosslock measurement extension
    · exact uniqueCriteriaSurvivor40 crosslock measurement extension
    · exact uniqueCriteriaSurvivor41 crosslock measurement extension
    · exact uniqueCriteriaSurvivor42 crosslock measurement extension
    · exact uniqueCriteriaSurvivor43 crosslock measurement extension
    · exact uniqueCriteriaSurvivor44 crosslock measurement extension
    · exact uniqueCriteriaSurvivor45 crosslock measurement extension
    · exact uniqueCriteriaSurvivor46 crosslock measurement extension
    · exact uniqueCriteriaSurvivor47 crosslock measurement extension
    · exact uniqueCriteriaSurvivor48 crosslock measurement extension
    · exact uniqueCriteriaSurvivor49 crosslock measurement extension
    · exact uniqueCriteriaSurvivor50 crosslock measurement extension
    · exact uniqueCriteriaSurvivor51 crosslock measurement extension
    · exact uniqueCriteriaSurvivor52 crosslock measurement extension
    · exact uniqueCriteriaSurvivor53 crosslock measurement extension
    · exact uniqueCriteriaSurvivor54 crosslock measurement extension
    · exact uniqueCriteriaSurvivor55 crosslock measurement extension
    · exact uniqueCriteriaSurvivor56 crosslock measurement extension
    · exact uniqueCriteriaSurvivor57 crosslock measurement extension
    · exact uniqueCriteriaSurvivor58 crosslock measurement extension
    · exact uniqueCriteriaSurvivor59 crosslock measurement extension
    · exact uniqueCriteriaSurvivor60 crosslock measurement extension
    · exact uniqueCriteriaSurvivor61 crosslock measurement extension
    · exact uniqueCriteriaSurvivor62 crosslock measurement extension
    · exact uniqueCriteriaSurvivor63 crosslock measurement extension
    · exact uniqueCriteriaSurvivor64 crosslock measurement extension
    · exact uniqueCriteriaSurvivor65 crosslock measurement extension
    · exact uniqueCriteriaSurvivor66 crosslock measurement extension
    · exact uniqueCriteriaSurvivor67 crosslock measurement extension
    · exact uniqueCriteriaSurvivor68 crosslock measurement extension
    · exact uniqueCriteriaSurvivor69 crosslock measurement extension
    · exact uniqueCriteriaSurvivor70 crosslock measurement extension
    · exact uniqueCriteriaSurvivor71 crosslock measurement extension
    · exact uniqueCriteriaSurvivor72 crosslock measurement extension
    · exact uniqueCriteriaSurvivor73 crosslock measurement extension
    · exact uniqueCriteriaSurvivor74 crosslock measurement extension
    · exact uniqueCriteriaSurvivor75 crosslock measurement extension
    · exact uniqueCriteriaSurvivor76 crosslock measurement extension
    · exact uniqueCriteriaSurvivor77 crosslock measurement extension
    · exact uniqueCriteriaSurvivor78 crosslock measurement extension
    · exact uniqueCriteriaSurvivor79 crosslock measurement extension
    · exact uniqueCriteriaSurvivor80 crosslock measurement extension
    · exact uniqueCriteriaSurvivor81 crosslock measurement extension
    · exact uniqueCriteriaSurvivor82 crosslock measurement extension
    · exact uniqueCriteriaSurvivor83 crosslock measurement extension
    · exact uniqueCriteriaSurvivor84 crosslock measurement extension
    · exact uniqueCriteriaSurvivor85 crosslock measurement extension
    · exact uniqueCriteriaSurvivor86 crosslock measurement extension
    · exact uniqueCriteriaSurvivor87 crosslock measurement extension
    · exact uniqueCriteriaSurvivor88 crosslock measurement extension
    · exact uniqueCriteriaSurvivor89 crosslock measurement extension
    · exact uniqueCriteriaSurvivor90 crosslock measurement extension
    · exact uniqueCriteriaSurvivor91 crosslock measurement extension
    · exact uniqueCriteriaSurvivor92 crosslock measurement extension
    · exact uniqueCriteriaSurvivor93 crosslock measurement extension
    · exact uniqueCriteriaSurvivor94 crosslock measurement extension
    · exact uniqueCriteriaSurvivor95 crosslock measurement extension
    · exact uniqueCriteriaSurvivor96 crosslock measurement extension
    · exact uniqueCriteriaSurvivor97 crosslock measurement extension
    · exact uniqueCriteriaSurvivor98 crosslock measurement extension
    · exact uniqueCriteriaSurvivor99 crosslock measurement extension
    · exact uniqueCriteriaSurvivor100 crosslock measurement extension
    · exact uniqueCriteriaSurvivor101 crosslock measurement extension
    · exact uniqueCriteriaSurvivor102 crosslock measurement extension
    · exact uniqueCriteriaSurvivor103 crosslock measurement extension
    · exact uniqueCriteriaSurvivor104 crosslock measurement extension
    · exact uniqueCriteriaSurvivor105 crosslock measurement extension
    · exact uniqueCriteriaSurvivor106 crosslock measurement extension
    · exact uniqueCriteriaSurvivor107 crosslock measurement extension
    · exact uniqueCriteriaSurvivor108 crosslock measurement extension
    · exact uniqueCriteriaSurvivor109 crosslock measurement extension
    · exact uniqueCriteriaSurvivor110 crosslock measurement extension
    · exact uniqueCriteriaSurvivor111 crosslock measurement extension
    · exact uniqueCriteriaSurvivor112 crosslock measurement extension
    · exact uniqueCriteriaSurvivor113 crosslock measurement extension
    · exact uniqueCriteriaSurvivor114 crosslock measurement extension
    · exact uniqueCriteriaSurvivor115 crosslock measurement extension
    · exact uniqueCriteriaSurvivor116 crosslock measurement extension
    · exact uniqueCriteriaSurvivor117 crosslock measurement extension
    · exact uniqueCriteriaSurvivor118 crosslock measurement extension
    · exact uniqueCriteriaSurvivor119 crosslock measurement extension
    · exact uniqueCriteriaSurvivor120 crosslock measurement extension
    · exact uniqueCriteriaSurvivor121 crosslock measurement extension
    · exact uniqueCriteriaSurvivor122 crosslock measurement extension
    · exact uniqueCriteriaSurvivor123 crosslock measurement extension
    · exact uniqueCriteriaSurvivor124 crosslock measurement extension
    · exact uniqueCriteriaSurvivor125 crosslock measurement extension
    · exact uniqueCriteriaSurvivor126 crosslock measurement extension
    · exact uniqueCriteriaSurvivor127 crosslock measurement extension
#print axioms SpatialThreeReplay.uniqueCriteriaSurvivor
end SpatialThreeReplay
