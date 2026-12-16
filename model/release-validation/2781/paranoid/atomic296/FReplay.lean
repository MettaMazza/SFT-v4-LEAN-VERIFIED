import SFT.Physics.AtomicFieldSplittingEntryGrammar
open SFT.Physics.AtomicFieldSplittingEntryGrammar
namespace AtomicReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk predecessor multiplicity direction magnetic spacing electricDegenerate electricNondegenerate order target extension =>
    cases predecessor <;> cases multiplicity <;> cases direction <;> cases magnetic <;> cases spacing <;> cases electricDegenerate
    · exact sourceDecisionMatchesCriteria0 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria1 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria2 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria3 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria4 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria5 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria6 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria7 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria8 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria9 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria10 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria11 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria12 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria13 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria14 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria15 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria16 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria17 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria18 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria19 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria20 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria21 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria22 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria23 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria24 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria25 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria26 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria27 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria28 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria29 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria30 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria31 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria32 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria33 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria34 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria35 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria36 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria37 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria38 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria39 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria40 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria41 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria42 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria43 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria44 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria45 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria46 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria47 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria48 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria49 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria50 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria51 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria52 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria53 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria54 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria55 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria56 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria57 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria58 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria59 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria60 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria61 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria62 electricNondegenerate order target extension
    · exact sourceDecisionMatchesCriteria63 electricNondegenerate order target extension
#print axioms AtomicReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (electricNondegenerate : SFT.Physics.AtomicFieldSplittingEntryGrammar.ElectricNondegenerate) (order : SFT.Physics.AtomicFieldSplittingEntryGrammar.Order) (target : SFT.Physics.AtomicFieldSplittingEntryGrammar.Target) (extension : SFT.Physics.AtomicFieldSplittingEntryGrammar.Extension) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted electricNondegenerate order target extension) = survivor := by
  cases electricNondegenerate <;> cases order <;> cases target <;> cases extension
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk predecessor multiplicity direction magnetic spacing electricDegenerate electricNondegenerate order target extension =>
    cases predecessor <;> cases multiplicity <;> cases direction <;> cases magnetic <;> cases spacing <;> cases electricDegenerate
    · exact uniqueCriteriaSurvivor0 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor1 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor2 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor3 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor4 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor5 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor6 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor7 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor8 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor9 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor10 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor11 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor12 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor13 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor14 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor15 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor16 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor17 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor18 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor19 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor20 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor21 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor22 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor23 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor24 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor25 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor26 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor27 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor28 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor29 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor30 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor31 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor32 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor33 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor34 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor35 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor36 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor37 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor38 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor39 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor40 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor41 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor42 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor43 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor44 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor45 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor46 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor47 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor48 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor49 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor50 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor51 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor52 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor53 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor54 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor55 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor56 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor57 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor58 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor59 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor60 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor61 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor62 electricNondegenerate order target extension
    · exact uniqueCriteriaSurvivor63 electricNondegenerate order target extension
#print axioms AtomicReplay.uniqueCriteriaSurvivor
end AtomicReplay
