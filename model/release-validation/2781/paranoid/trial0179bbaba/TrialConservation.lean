import SFT.InformationScience.ConservationGrammar
open SFT.InformationScience.ConservationGrammar
namespace ConservationReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk support map provenance accounting loss reversal composition conservation generality addition =>
    cases support <;> cases map <;> cases provenance <;> cases accounting <;> cases loss <;> cases reversal
    · exact sourceDecisionMatchesCriteria0 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria1 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria2 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria3 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria4 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria5 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria6 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria7 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria8 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria9 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria10 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria11 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria12 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria13 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria14 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria15 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria16 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria17 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria18 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria19 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria20 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria21 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria22 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria23 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria24 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria25 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria26 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria27 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria28 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria29 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria30 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria31 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria32 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria33 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria34 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria35 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria36 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria37 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria38 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria39 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria40 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria41 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria42 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria43 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria44 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria45 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria46 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria47 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria48 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria49 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria50 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria51 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria52 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria53 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria54 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria55 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria56 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria57 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria58 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria59 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria60 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria61 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria62 composition conservation generality addition
    · exact sourceDecisionMatchesCriteria63 composition conservation generality addition
#print axioms ConservationReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (composition : SFT.InformationScience.ConservationGrammar.Composition) (conservation : SFT.InformationScience.ConservationGrammar.Conservation) (generality : SFT.InformationScience.ConservationGrammar.Generality) (addition : SFT.InformationScience.ConservationGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted composition conservation generality addition) = survivor := by
  cases composition <;> cases conservation <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk support map provenance accounting loss reversal composition conservation generality addition =>
    cases support <;> cases map <;> cases provenance <;> cases accounting <;> cases loss <;> cases reversal
    · exact uniqueCriteriaSurvivor0 composition conservation generality addition
    · exact uniqueCriteriaSurvivor1 composition conservation generality addition
    · exact uniqueCriteriaSurvivor2 composition conservation generality addition
    · exact uniqueCriteriaSurvivor3 composition conservation generality addition
    · exact uniqueCriteriaSurvivor4 composition conservation generality addition
    · exact uniqueCriteriaSurvivor5 composition conservation generality addition
    · exact uniqueCriteriaSurvivor6 composition conservation generality addition
    · exact uniqueCriteriaSurvivor7 composition conservation generality addition
    · exact uniqueCriteriaSurvivor8 composition conservation generality addition
    · exact uniqueCriteriaSurvivor9 composition conservation generality addition
    · exact uniqueCriteriaSurvivor10 composition conservation generality addition
    · exact uniqueCriteriaSurvivor11 composition conservation generality addition
    · exact uniqueCriteriaSurvivor12 composition conservation generality addition
    · exact uniqueCriteriaSurvivor13 composition conservation generality addition
    · exact uniqueCriteriaSurvivor14 composition conservation generality addition
    · exact uniqueCriteriaSurvivor15 composition conservation generality addition
    · exact uniqueCriteriaSurvivor16 composition conservation generality addition
    · exact uniqueCriteriaSurvivor17 composition conservation generality addition
    · exact uniqueCriteriaSurvivor18 composition conservation generality addition
    · exact uniqueCriteriaSurvivor19 composition conservation generality addition
    · exact uniqueCriteriaSurvivor20 composition conservation generality addition
    · exact uniqueCriteriaSurvivor21 composition conservation generality addition
    · exact uniqueCriteriaSurvivor22 composition conservation generality addition
    · exact uniqueCriteriaSurvivor23 composition conservation generality addition
    · exact uniqueCriteriaSurvivor24 composition conservation generality addition
    · exact uniqueCriteriaSurvivor25 composition conservation generality addition
    · exact uniqueCriteriaSurvivor26 composition conservation generality addition
    · exact uniqueCriteriaSurvivor27 composition conservation generality addition
    · exact uniqueCriteriaSurvivor28 composition conservation generality addition
    · exact uniqueCriteriaSurvivor29 composition conservation generality addition
    · exact uniqueCriteriaSurvivor30 composition conservation generality addition
    · exact uniqueCriteriaSurvivor31 composition conservation generality addition
    · exact uniqueCriteriaSurvivor32 composition conservation generality addition
    · exact uniqueCriteriaSurvivor33 composition conservation generality addition
    · exact uniqueCriteriaSurvivor34 composition conservation generality addition
    · exact uniqueCriteriaSurvivor35 composition conservation generality addition
    · exact uniqueCriteriaSurvivor36 composition conservation generality addition
    · exact uniqueCriteriaSurvivor37 composition conservation generality addition
    · exact uniqueCriteriaSurvivor38 composition conservation generality addition
    · exact uniqueCriteriaSurvivor39 composition conservation generality addition
    · exact uniqueCriteriaSurvivor40 composition conservation generality addition
    · exact uniqueCriteriaSurvivor41 composition conservation generality addition
    · exact uniqueCriteriaSurvivor42 composition conservation generality addition
    · exact uniqueCriteriaSurvivor43 composition conservation generality addition
    · exact uniqueCriteriaSurvivor44 composition conservation generality addition
    · exact uniqueCriteriaSurvivor45 composition conservation generality addition
    · exact uniqueCriteriaSurvivor46 composition conservation generality addition
    · exact uniqueCriteriaSurvivor47 composition conservation generality addition
    · exact uniqueCriteriaSurvivor48 composition conservation generality addition
    · exact uniqueCriteriaSurvivor49 composition conservation generality addition
    · exact uniqueCriteriaSurvivor50 composition conservation generality addition
    · exact uniqueCriteriaSurvivor51 composition conservation generality addition
    · exact uniqueCriteriaSurvivor52 composition conservation generality addition
    · exact uniqueCriteriaSurvivor53 composition conservation generality addition
    · exact uniqueCriteriaSurvivor54 composition conservation generality addition
    · exact uniqueCriteriaSurvivor55 composition conservation generality addition
    · exact uniqueCriteriaSurvivor56 composition conservation generality addition
    · exact uniqueCriteriaSurvivor57 composition conservation generality addition
    · exact uniqueCriteriaSurvivor58 composition conservation generality addition
    · exact uniqueCriteriaSurvivor59 composition conservation generality addition
    · exact uniqueCriteriaSurvivor60 composition conservation generality addition
    · exact uniqueCriteriaSurvivor61 composition conservation generality addition
    · exact uniqueCriteriaSurvivor62 composition conservation generality addition
    · exact uniqueCriteriaSurvivor63 composition conservation generality addition
#print axioms ConservationReplay.uniqueCriteriaSurvivor
end ConservationReplay
