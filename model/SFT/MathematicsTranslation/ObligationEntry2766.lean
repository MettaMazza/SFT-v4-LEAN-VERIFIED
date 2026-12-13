import SFT.MathematicsTranslation.RamseyColourings
import SFT.MathematicsTranslation.ObligationExecution
import SFT.MathematicsTranslation.ReconstructionChecks2766
import SFT.MathematicsTranslation.RegisteredChain2766
namespace SFT.MathematicsTranslation.ObligationEntry2766
def binding : ObligationExecution.Binding := ⟨.reconstruction, "SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-007",
  ["audits/OPENAI_TEN_ADVANCES_ONE_OWNER_LEDGER_2026-08-02.json", "census/openai_ten_advances_2026_sft_obligation_registry_v1.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-007/correspondence_obligation.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-007/derivation_spec_v1.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-007/execution.py", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-007/source_statement.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-007/translation.json", "generated/lean4_validation/SFTValidation/OpenAI2026/Correspondence.lean", "generated/lean4_validation/SFTValidation/OpenAI2026/Obligations.lean", "generated/lean4_validation/reports/openai_2026_obligations_lean4.json", "generated/openai_2026_sft_obligation_validator_v1.py", "sft/openai_2026/derivation_v1.py", "sft/openai_2026/execution_v1.py", "sft/openai_2026/obligations_v1.py"], "sha256:bfb36680e558f673eaf6e7cbce5d5fa3ccfb36f30d753c7c896f37a072141095",
  "generated/openai_2026_sft_obligation_validator_v1.py", "sha256:c841a80cbca8d680392beea8c6a3b0f7ed0efbbc9843510d00c234e49b660c10",
  ⟨"sft-openai-2026-obligations-independent-python/1", "sha256:e48aa1e2aed3ebe794505db8a992dfaaf16965b406c1734c0cf0238b7b2e282d"⟩⟩
def execute := ObligationExecution.execute binding
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem completeRegisteredGraph : RegisteredChain2766.check.toOption = some () := by first | decide +kernel | cbv
theorem instantiatedChecks : (ReconstructionChecks2766.checks.map Prod.snd).all id = true := by
  simp only [ReconstructionChecks2766.checks, RamseyColourings.allMasks]
  first | decide +kernel | cbv
end SFT.MathematicsTranslation.ObligationEntry2766
