import SFT.MathematicsTranslation.ObligationExecution
import SFT.MathematicsTranslation.ValidityChecks2778
import SFT.MathematicsTranslation.RegisteredChain2778
namespace SFT.MathematicsTranslation.ObligationEntry2778
def binding : ObligationExecution.Binding := ⟨.sourceValidity, "SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-VALIDITY-007",
  ["census/openai_ten_advances_2026_sft_source_validity_registry_v2.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-VALIDITY-007/derivation_spec_v2.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-VALIDITY-007/execution.py", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-VALIDITY-007/registration.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-VALIDITY-007/source_binding_v2.json", "claims/SFT-MATH-OAI26-MULTICOLOUR-RAMSEY-VALIDITY-007/source_validity_target_v2.json", "generated/lean4_validation/SFTValidation/OpenAI2026/SourceValidity.lean", "generated/lean4_validation/reports/openai_2026_source_validity_lean4.json", "generated/openai_2026_source_validity_validator_v2.py", "sft/openai_2026/source_validity_execution_v2.py", "sft/openai_2026/source_validity_v2.py"], "sha256:b8e8ea40c38555ade3f078fdc58f39ebc28c19676d4d39d158145fcbaa53c5c7",
  "generated/openai_2026_source_validity_validator_v2.py", "sha256:f4ab638c79733f23b581c62680350ac961f91ae6f36fc506485fc81eb2b6a48a",
  ⟨"sft-openai-2026-source-validity-independent-python/2", "sha256:e954fb98ef3907da987e9ea5021018919efc977143a824d0eb532da2c1b4c921"⟩⟩
def execute := ObligationExecution.execute binding
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem completeRegisteredGraph : RegisteredChain2778.check.toOption = some () := by first | decide +kernel | cbv
theorem instantiatedChecks : (ValidityChecks2778.checks.map Prod.snd).all id = true := by first | decide +kernel | cbv
end SFT.MathematicsTranslation.ObligationEntry2778
