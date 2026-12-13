import SFT.MathematicsTranslation.ObligationExecution
import SFT.MathematicsTranslation.ReconstructionChecks2758
import SFT.MathematicsTranslation.RegisteredChain2758
namespace SFT.MathematicsTranslation.ObligationEntry2758
def binding : ObligationExecution.Binding := ⟨.reconstruction, "SFT-MATH-OAI26-BINARY-CODE-MRRW-002",
  ["audits/OPENAI_TEN_ADVANCES_ONE_OWNER_LEDGER_2026-08-02.json", "census/openai_ten_advances_2026_sft_obligation_registry_v1.json", "claims/SFT-MATH-OAI26-BINARY-CODE-MRRW-002/correspondence_obligation.json", "claims/SFT-MATH-OAI26-BINARY-CODE-MRRW-002/derivation_spec_v1.json", "claims/SFT-MATH-OAI26-BINARY-CODE-MRRW-002/execution.py", "claims/SFT-MATH-OAI26-BINARY-CODE-MRRW-002/source_statement.json", "claims/SFT-MATH-OAI26-BINARY-CODE-MRRW-002/translation.json", "generated/lean4_validation/SFTValidation/OpenAI2026/Correspondence.lean", "generated/lean4_validation/SFTValidation/OpenAI2026/Obligations.lean", "generated/lean4_validation/reports/openai_2026_obligations_lean4.json", "generated/openai_2026_sft_obligation_validator_v1.py", "sft/openai_2026/derivation_v1.py", "sft/openai_2026/execution_v1.py", "sft/openai_2026/obligations_v1.py"], "sha256:1805e3278e46a66324dc6771ddbcd4ffec171c6796d58c182e8a7fd5b7229031",
  "generated/openai_2026_sft_obligation_validator_v1.py", "sha256:c841a80cbca8d680392beea8c6a3b0f7ed0efbbc9843510d00c234e49b660c10",
  ⟨"sft-openai-2026-obligations-independent-python/1", "sha256:e48aa1e2aed3ebe794505db8a992dfaaf16965b406c1734c0cf0238b7b2e282d"⟩⟩
def execute := ObligationExecution.execute binding
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem completeRegisteredGraph : RegisteredChain2758.check.toOption = some () := by first | decide +kernel | cbv
theorem instantiatedChecks : (ReconstructionChecks2758.checks.map Prod.snd).all id = true := by first | decide +kernel | cbv
end SFT.MathematicsTranslation.ObligationEntry2758
