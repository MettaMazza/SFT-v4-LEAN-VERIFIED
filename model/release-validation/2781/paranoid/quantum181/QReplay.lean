import SFT.InformationScience.QuantumGrammar
open SFT.InformationScience.QuantumGrammar
namespace QuantumReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted observation record generality addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted observation record generality addition) := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk unit support basis provenance superposition composition observation record generality addition =>
    cases unit <;> cases support <;> cases basis <;> cases provenance <;> cases superposition <;> cases composition
    · exact sourceDecisionMatchesCriteria0 observation record generality addition
    · exact sourceDecisionMatchesCriteria1 observation record generality addition
    · exact sourceDecisionMatchesCriteria2 observation record generality addition
    · exact sourceDecisionMatchesCriteria3 observation record generality addition
    · exact sourceDecisionMatchesCriteria4 observation record generality addition
    · exact sourceDecisionMatchesCriteria5 observation record generality addition
    · exact sourceDecisionMatchesCriteria6 observation record generality addition
    · exact sourceDecisionMatchesCriteria7 observation record generality addition
    · exact sourceDecisionMatchesCriteria8 observation record generality addition
    · exact sourceDecisionMatchesCriteria9 observation record generality addition
    · exact sourceDecisionMatchesCriteria10 observation record generality addition
    · exact sourceDecisionMatchesCriteria11 observation record generality addition
    · exact sourceDecisionMatchesCriteria12 observation record generality addition
    · exact sourceDecisionMatchesCriteria13 observation record generality addition
    · exact sourceDecisionMatchesCriteria14 observation record generality addition
    · exact sourceDecisionMatchesCriteria15 observation record generality addition
    · exact sourceDecisionMatchesCriteria16 observation record generality addition
    · exact sourceDecisionMatchesCriteria17 observation record generality addition
    · exact sourceDecisionMatchesCriteria18 observation record generality addition
    · exact sourceDecisionMatchesCriteria19 observation record generality addition
    · exact sourceDecisionMatchesCriteria20 observation record generality addition
    · exact sourceDecisionMatchesCriteria21 observation record generality addition
    · exact sourceDecisionMatchesCriteria22 observation record generality addition
    · exact sourceDecisionMatchesCriteria23 observation record generality addition
    · exact sourceDecisionMatchesCriteria24 observation record generality addition
    · exact sourceDecisionMatchesCriteria25 observation record generality addition
    · exact sourceDecisionMatchesCriteria26 observation record generality addition
    · exact sourceDecisionMatchesCriteria27 observation record generality addition
    · exact sourceDecisionMatchesCriteria28 observation record generality addition
    · exact sourceDecisionMatchesCriteria29 observation record generality addition
    · exact sourceDecisionMatchesCriteria30 observation record generality addition
    · exact sourceDecisionMatchesCriteria31 observation record generality addition
    · exact sourceDecisionMatchesCriteria32 observation record generality addition
    · exact sourceDecisionMatchesCriteria33 observation record generality addition
    · exact sourceDecisionMatchesCriteria34 observation record generality addition
    · exact sourceDecisionMatchesCriteria35 observation record generality addition
    · exact sourceDecisionMatchesCriteria36 observation record generality addition
    · exact sourceDecisionMatchesCriteria37 observation record generality addition
    · exact sourceDecisionMatchesCriteria38 observation record generality addition
    · exact sourceDecisionMatchesCriteria39 observation record generality addition
    · exact sourceDecisionMatchesCriteria40 observation record generality addition
    · exact sourceDecisionMatchesCriteria41 observation record generality addition
    · exact sourceDecisionMatchesCriteria42 observation record generality addition
    · exact sourceDecisionMatchesCriteria43 observation record generality addition
    · exact sourceDecisionMatchesCriteria44 observation record generality addition
    · exact sourceDecisionMatchesCriteria45 observation record generality addition
    · exact sourceDecisionMatchesCriteria46 observation record generality addition
    · exact sourceDecisionMatchesCriteria47 observation record generality addition
    · exact sourceDecisionMatchesCriteria48 observation record generality addition
    · exact sourceDecisionMatchesCriteria49 observation record generality addition
    · exact sourceDecisionMatchesCriteria50 observation record generality addition
    · exact sourceDecisionMatchesCriteria51 observation record generality addition
    · exact sourceDecisionMatchesCriteria52 observation record generality addition
    · exact sourceDecisionMatchesCriteria53 observation record generality addition
    · exact sourceDecisionMatchesCriteria54 observation record generality addition
    · exact sourceDecisionMatchesCriteria55 observation record generality addition
    · exact sourceDecisionMatchesCriteria56 observation record generality addition
    · exact sourceDecisionMatchesCriteria57 observation record generality addition
    · exact sourceDecisionMatchesCriteria58 observation record generality addition
    · exact sourceDecisionMatchesCriteria59 observation record generality addition
    · exact sourceDecisionMatchesCriteria60 observation record generality addition
    · exact sourceDecisionMatchesCriteria61 observation record generality addition
    · exact sourceDecisionMatchesCriteria62 observation record generality addition
    · exact sourceDecisionMatchesCriteria63 observation record generality addition
#print axioms QuantumReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (observation : SFT.InformationScience.QuantumGrammar.Observation) (record : SFT.InformationScience.QuantumGrammar.Record) (generality : SFT.InformationScience.QuantumGrammar.Generality) (addition : SFT.InformationScience.QuantumGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted observation record generality addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted observation record generality addition) = survivor := by
  cases observation <;> cases record <;> cases generality <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk unit support basis provenance superposition composition observation record generality addition =>
    cases unit <;> cases support <;> cases basis <;> cases provenance <;> cases superposition <;> cases composition
    · exact uniqueCriteriaSurvivor0 observation record generality addition
    · exact uniqueCriteriaSurvivor1 observation record generality addition
    · exact uniqueCriteriaSurvivor2 observation record generality addition
    · exact uniqueCriteriaSurvivor3 observation record generality addition
    · exact uniqueCriteriaSurvivor4 observation record generality addition
    · exact uniqueCriteriaSurvivor5 observation record generality addition
    · exact uniqueCriteriaSurvivor6 observation record generality addition
    · exact uniqueCriteriaSurvivor7 observation record generality addition
    · exact uniqueCriteriaSurvivor8 observation record generality addition
    · exact uniqueCriteriaSurvivor9 observation record generality addition
    · exact uniqueCriteriaSurvivor10 observation record generality addition
    · exact uniqueCriteriaSurvivor11 observation record generality addition
    · exact uniqueCriteriaSurvivor12 observation record generality addition
    · exact uniqueCriteriaSurvivor13 observation record generality addition
    · exact uniqueCriteriaSurvivor14 observation record generality addition
    · exact uniqueCriteriaSurvivor15 observation record generality addition
    · exact uniqueCriteriaSurvivor16 observation record generality addition
    · exact uniqueCriteriaSurvivor17 observation record generality addition
    · exact uniqueCriteriaSurvivor18 observation record generality addition
    · exact uniqueCriteriaSurvivor19 observation record generality addition
    · exact uniqueCriteriaSurvivor20 observation record generality addition
    · exact uniqueCriteriaSurvivor21 observation record generality addition
    · exact uniqueCriteriaSurvivor22 observation record generality addition
    · exact uniqueCriteriaSurvivor23 observation record generality addition
    · exact uniqueCriteriaSurvivor24 observation record generality addition
    · exact uniqueCriteriaSurvivor25 observation record generality addition
    · exact uniqueCriteriaSurvivor26 observation record generality addition
    · exact uniqueCriteriaSurvivor27 observation record generality addition
    · exact uniqueCriteriaSurvivor28 observation record generality addition
    · exact uniqueCriteriaSurvivor29 observation record generality addition
    · exact uniqueCriteriaSurvivor30 observation record generality addition
    · exact uniqueCriteriaSurvivor31 observation record generality addition
    · exact uniqueCriteriaSurvivor32 observation record generality addition
    · exact uniqueCriteriaSurvivor33 observation record generality addition
    · exact uniqueCriteriaSurvivor34 observation record generality addition
    · exact uniqueCriteriaSurvivor35 observation record generality addition
    · exact uniqueCriteriaSurvivor36 observation record generality addition
    · exact uniqueCriteriaSurvivor37 observation record generality addition
    · exact uniqueCriteriaSurvivor38 observation record generality addition
    · exact uniqueCriteriaSurvivor39 observation record generality addition
    · exact uniqueCriteriaSurvivor40 observation record generality addition
    · exact uniqueCriteriaSurvivor41 observation record generality addition
    · exact uniqueCriteriaSurvivor42 observation record generality addition
    · exact uniqueCriteriaSurvivor43 observation record generality addition
    · exact uniqueCriteriaSurvivor44 observation record generality addition
    · exact uniqueCriteriaSurvivor45 observation record generality addition
    · exact uniqueCriteriaSurvivor46 observation record generality addition
    · exact uniqueCriteriaSurvivor47 observation record generality addition
    · exact uniqueCriteriaSurvivor48 observation record generality addition
    · exact uniqueCriteriaSurvivor49 observation record generality addition
    · exact uniqueCriteriaSurvivor50 observation record generality addition
    · exact uniqueCriteriaSurvivor51 observation record generality addition
    · exact uniqueCriteriaSurvivor52 observation record generality addition
    · exact uniqueCriteriaSurvivor53 observation record generality addition
    · exact uniqueCriteriaSurvivor54 observation record generality addition
    · exact uniqueCriteriaSurvivor55 observation record generality addition
    · exact uniqueCriteriaSurvivor56 observation record generality addition
    · exact uniqueCriteriaSurvivor57 observation record generality addition
    · exact uniqueCriteriaSurvivor58 observation record generality addition
    · exact uniqueCriteriaSurvivor59 observation record generality addition
    · exact uniqueCriteriaSurvivor60 observation record generality addition
    · exact uniqueCriteriaSurvivor61 observation record generality addition
    · exact uniqueCriteriaSurvivor62 observation record generality addition
    · exact uniqueCriteriaSurvivor63 observation record generality addition
#print axioms QuantumReplay.uniqueCriteriaSurvivor
end QuantumReplay
