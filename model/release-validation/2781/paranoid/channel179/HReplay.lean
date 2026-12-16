import SFT.InformationScience.ChannelGrammar
open SFT.InformationScience.ChannelGrammar
namespace ChannelReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk inputs outputs relation totality confusability codes capacity composition generality addition =>
    cases inputs <;> cases outputs <;> cases relation <;> cases totality <;> cases confusability <;> cases codes
    · exact sourceDecisionMatchesCriteria0 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria1 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria2 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria3 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria4 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria5 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria6 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria7 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria8 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria9 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria10 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria11 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria12 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria13 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria14 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria15 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria16 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria17 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria18 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria19 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria20 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria21 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria22 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria23 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria24 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria25 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria26 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria27 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria28 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria29 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria30 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria31 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria32 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria33 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria34 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria35 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria36 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria37 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria38 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria39 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria40 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria41 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria42 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria43 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria44 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria45 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria46 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria47 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria48 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria49 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria50 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria51 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria52 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria53 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria54 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria55 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria56 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria57 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria58 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria59 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria60 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria61 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria62 capacity composition generality addition
    · exact sourceDecisionMatchesCriteria63 capacity composition generality addition
#print axioms ChannelReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (capacity : SFT.InformationScience.ChannelGrammar.Capacity) (composition : SFT.InformationScience.ChannelGrammar.Composition) (generality : SFT.InformationScience.ChannelGrammar.Generality) (addition : SFT.InformationScience.ChannelGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted capacity composition generality addition) = survivor := by
  cases capacity <;> cases composition <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk inputs outputs relation totality confusability codes capacity composition generality addition =>
    cases inputs <;> cases outputs <;> cases relation <;> cases totality <;> cases confusability <;> cases codes
    · exact uniqueCriteriaSurvivor0 capacity composition generality addition
    · exact uniqueCriteriaSurvivor1 capacity composition generality addition
    · exact uniqueCriteriaSurvivor2 capacity composition generality addition
    · exact uniqueCriteriaSurvivor3 capacity composition generality addition
    · exact uniqueCriteriaSurvivor4 capacity composition generality addition
    · exact uniqueCriteriaSurvivor5 capacity composition generality addition
    · exact uniqueCriteriaSurvivor6 capacity composition generality addition
    · exact uniqueCriteriaSurvivor7 capacity composition generality addition
    · exact uniqueCriteriaSurvivor8 capacity composition generality addition
    · exact uniqueCriteriaSurvivor9 capacity composition generality addition
    · exact uniqueCriteriaSurvivor10 capacity composition generality addition
    · exact uniqueCriteriaSurvivor11 capacity composition generality addition
    · exact uniqueCriteriaSurvivor12 capacity composition generality addition
    · exact uniqueCriteriaSurvivor13 capacity composition generality addition
    · exact uniqueCriteriaSurvivor14 capacity composition generality addition
    · exact uniqueCriteriaSurvivor15 capacity composition generality addition
    · exact uniqueCriteriaSurvivor16 capacity composition generality addition
    · exact uniqueCriteriaSurvivor17 capacity composition generality addition
    · exact uniqueCriteriaSurvivor18 capacity composition generality addition
    · exact uniqueCriteriaSurvivor19 capacity composition generality addition
    · exact uniqueCriteriaSurvivor20 capacity composition generality addition
    · exact uniqueCriteriaSurvivor21 capacity composition generality addition
    · exact uniqueCriteriaSurvivor22 capacity composition generality addition
    · exact uniqueCriteriaSurvivor23 capacity composition generality addition
    · exact uniqueCriteriaSurvivor24 capacity composition generality addition
    · exact uniqueCriteriaSurvivor25 capacity composition generality addition
    · exact uniqueCriteriaSurvivor26 capacity composition generality addition
    · exact uniqueCriteriaSurvivor27 capacity composition generality addition
    · exact uniqueCriteriaSurvivor28 capacity composition generality addition
    · exact uniqueCriteriaSurvivor29 capacity composition generality addition
    · exact uniqueCriteriaSurvivor30 capacity composition generality addition
    · exact uniqueCriteriaSurvivor31 capacity composition generality addition
    · exact uniqueCriteriaSurvivor32 capacity composition generality addition
    · exact uniqueCriteriaSurvivor33 capacity composition generality addition
    · exact uniqueCriteriaSurvivor34 capacity composition generality addition
    · exact uniqueCriteriaSurvivor35 capacity composition generality addition
    · exact uniqueCriteriaSurvivor36 capacity composition generality addition
    · exact uniqueCriteriaSurvivor37 capacity composition generality addition
    · exact uniqueCriteriaSurvivor38 capacity composition generality addition
    · exact uniqueCriteriaSurvivor39 capacity composition generality addition
    · exact uniqueCriteriaSurvivor40 capacity composition generality addition
    · exact uniqueCriteriaSurvivor41 capacity composition generality addition
    · exact uniqueCriteriaSurvivor42 capacity composition generality addition
    · exact uniqueCriteriaSurvivor43 capacity composition generality addition
    · exact uniqueCriteriaSurvivor44 capacity composition generality addition
    · exact uniqueCriteriaSurvivor45 capacity composition generality addition
    · exact uniqueCriteriaSurvivor46 capacity composition generality addition
    · exact uniqueCriteriaSurvivor47 capacity composition generality addition
    · exact uniqueCriteriaSurvivor48 capacity composition generality addition
    · exact uniqueCriteriaSurvivor49 capacity composition generality addition
    · exact uniqueCriteriaSurvivor50 capacity composition generality addition
    · exact uniqueCriteriaSurvivor51 capacity composition generality addition
    · exact uniqueCriteriaSurvivor52 capacity composition generality addition
    · exact uniqueCriteriaSurvivor53 capacity composition generality addition
    · exact uniqueCriteriaSurvivor54 capacity composition generality addition
    · exact uniqueCriteriaSurvivor55 capacity composition generality addition
    · exact uniqueCriteriaSurvivor56 capacity composition generality addition
    · exact uniqueCriteriaSurvivor57 capacity composition generality addition
    · exact uniqueCriteriaSurvivor58 capacity composition generality addition
    · exact uniqueCriteriaSurvivor59 capacity composition generality addition
    · exact uniqueCriteriaSurvivor60 capacity composition generality addition
    · exact uniqueCriteriaSurvivor61 capacity composition generality addition
    · exact uniqueCriteriaSurvivor62 capacity composition generality addition
    · exact uniqueCriteriaSurvivor63 capacity composition generality addition
#print axioms ChannelReplay.uniqueCriteriaSurvivor
end ChannelReplay
