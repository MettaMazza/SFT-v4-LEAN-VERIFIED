import SFT.Mathematics.DynamicsGrammar
open SFT.Mathematics.DynamicsGrammar
namespace DynamicsReplay
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem sourceDecisionMatchesCriteria0 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria1 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria2 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria3 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria4 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria5 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria6 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria7 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria8 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria9 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria10 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria11 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria12 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria13 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria14 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria15 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria16 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria17 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria18 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria19 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria20 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria21 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria22 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria23 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria24 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria25 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria26 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria27 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria28 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria29 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria30 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria31 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria32 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria33 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria34 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria35 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria36 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria37 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria38 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria39 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria40 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria41 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria42 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria43 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria44 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria45 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria46 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria47 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria48 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria49 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria50 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria51 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria52 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria53 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria54 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria55 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria56 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria57 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria58 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria59 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria60 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria61 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria62 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria63 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : survives (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) = criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals rfl
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk states transitions trajectory time fixed returns basin reversibility stability addition =>
    cases states <;> cases transitions <;> cases trajectory <;> cases time <;> cases fixed <;> cases returns
    · exact sourceDecisionMatchesCriteria0 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria1 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria2 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria3 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria4 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria5 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria6 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria7 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria8 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria9 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria10 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria11 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria12 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria13 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria14 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria15 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria16 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria17 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria18 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria19 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria20 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria21 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria22 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria23 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria24 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria25 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria26 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria27 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria28 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria29 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria30 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria31 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria32 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria33 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria34 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria35 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria36 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria37 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria38 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria39 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria40 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria41 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria42 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria43 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria44 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria45 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria46 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria47 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria48 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria49 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria50 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria51 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria52 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria53 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria54 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria55 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria56 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria57 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria58 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria59 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria60 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria61 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria62 basin reversibility stability addition
    · exact sourceDecisionMatchesCriteria63 basin reversibility stability addition
#print axioms DynamicsReplay.sourceDecisionMatchesCriteria
theorem uniqueCriteriaSurvivor0 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor1 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor2 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor3 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor4 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor5 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor6 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor7 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor8 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor9 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor10 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor11 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor12 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor13 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor14 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor15 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor16 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor17 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor18 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor19 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor20 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor21 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor22 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor23 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor24 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor25 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor26 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor27 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor28 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor29 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor30 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor31 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .rejected .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor32 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor33 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor34 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor35 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor36 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor37 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor38 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor39 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .rejected .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor40 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor41 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor42 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor43 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor44 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor45 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor46 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor47 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .rejected .admitted .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor48 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor49 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor50 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor51 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor52 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor53 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor54 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor55 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .rejected .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor56 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor57 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor58 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor59 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .rejected .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor60 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor61 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .rejected .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor62 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .rejected basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor63 (basin : SFT.Mathematics.DynamicsGrammar.Basin) (reversibility : SFT.Mathematics.DynamicsGrammar.Reversibility) (stability : SFT.Mathematics.DynamicsGrammar.Stability) (addition : SFT.Mathematics.DynamicsGrammar.Addition) : criteriaDecision (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) = true ↔ (Candidate.mk .admitted .admitted .admitted .admitted .admitted .admitted basin reversibility stability addition) = survivor := by
  cases basin <;> cases reversibility <;> cases stability <;> cases addition
  all_goals constructor <;> intro h <;> first | rfl | cases h
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk states transitions trajectory time fixed returns basin reversibility stability addition =>
    cases states <;> cases transitions <;> cases trajectory <;> cases time <;> cases fixed <;> cases returns
    · exact uniqueCriteriaSurvivor0 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor1 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor2 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor3 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor4 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor5 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor6 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor7 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor8 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor9 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor10 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor11 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor12 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor13 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor14 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor15 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor16 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor17 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor18 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor19 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor20 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor21 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor22 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor23 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor24 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor25 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor26 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor27 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor28 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor29 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor30 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor31 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor32 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor33 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor34 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor35 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor36 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor37 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor38 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor39 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor40 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor41 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor42 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor43 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor44 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor45 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor46 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor47 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor48 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor49 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor50 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor51 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor52 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor53 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor54 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor55 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor56 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor57 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor58 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor59 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor60 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor61 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor62 basin reversibility stability addition
    · exact uniqueCriteriaSurvivor63 basin reversibility stability addition
#print axioms DynamicsReplay.uniqueCriteriaSurvivor
end DynamicsReplay
