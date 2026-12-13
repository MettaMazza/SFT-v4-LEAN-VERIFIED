import SFT.MathematicsTranslation.ObligationExecution
import SFT.MathematicsTranslation.ValidityChecks2780
import SFT.MathematicsTranslation.RegisteredChain2780
namespace SFT.MathematicsTranslation.ObligationEntry2780
def binding : ObligationExecution.Binding := ⟨.sourceValidity, "SFT-MATH-OAI26-TWO-DEGENERATE-VALIDITY-009",
  ["census/openai_ten_advances_2026_sft_source_validity_registry_v2.json", "claims/SFT-MATH-OAI26-TWO-DEGENERATE-VALIDITY-009/derivation_spec_v2.json", "claims/SFT-MATH-OAI26-TWO-DEGENERATE-VALIDITY-009/execution.py", "claims/SFT-MATH-OAI26-TWO-DEGENERATE-VALIDITY-009/registration.json", "claims/SFT-MATH-OAI26-TWO-DEGENERATE-VALIDITY-009/source_binding_v2.json", "claims/SFT-MATH-OAI26-TWO-DEGENERATE-VALIDITY-009/source_validity_target_v2.json", "generated/lean4_validation/SFTValidation/OpenAI2026/SourceValidity.lean", "generated/lean4_validation/reports/openai_2026_source_validity_lean4.json", "generated/openai_2026_source_validity_validator_v2.py", "sft/openai_2026/source_validity_execution_v2.py", "sft/openai_2026/source_validity_v2.py"], "sha256:577acb30a93ccea8d7d0bb3f66b662c316438fce439bb19ac5ce4d15995f9cad",
  "generated/openai_2026_source_validity_validator_v2.py", "sha256:f4ab638c79733f23b581c62680350ac961f91ae6f36fc506485fc81eb2b6a48a",
  ⟨"sft-openai-2026-source-validity-independent-python/2", "sha256:e954fb98ef3907da987e9ea5021018919efc977143a824d0eb532da2c1b4c921"⟩⟩
def execute := ObligationExecution.execute binding
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem completeRegisteredGraph : RegisteredChain2780.check.toOption = some () := by first | decide +kernel | cbv
theorem instantiatedChecks : (ValidityChecks2780.checks.map Prod.snd).all id = true := by first | decide +kernel | cbv
end SFT.MathematicsTranslation.ObligationEntry2780
