import SFT.MathematicsTranslation.ObligationExecution
import SFT.MathematicsTranslation.ValidityChecks2775
import SFT.MathematicsTranslation.RegisteredChain2775
namespace SFT.MathematicsTranslation.ObligationEntry2775
def binding : ObligationExecution.Binding := ⟨.sourceValidity, "SFT-QUANTUM-OAI26-PARALLEL-REPETITION-VALIDITY-001",
  ["census/openai_ten_advances_2026_sft_source_validity_registry_v2.json", "claims/SFT-QUANTUM-OAI26-PARALLEL-REPETITION-VALIDITY-001/derivation_spec_v2.json", "claims/SFT-QUANTUM-OAI26-PARALLEL-REPETITION-VALIDITY-001/execution.py", "claims/SFT-QUANTUM-OAI26-PARALLEL-REPETITION-VALIDITY-001/registration.json", "claims/SFT-QUANTUM-OAI26-PARALLEL-REPETITION-VALIDITY-001/source_binding_v2.json", "claims/SFT-QUANTUM-OAI26-PARALLEL-REPETITION-VALIDITY-001/source_validity_target_v2.json", "generated/lean4_validation/SFTValidation/OpenAI2026/SourceValidity.lean", "generated/lean4_validation/reports/openai_2026_source_validity_lean4.json", "generated/openai_2026_source_validity_validator_v2.py", "sft/openai_2026/source_validity_execution_v2.py", "sft/openai_2026/source_validity_v2.py"], "sha256:67e5b1507567654cdce355d5964268203df0731a2f3eb32b987d340b92cee76f",
  "generated/openai_2026_source_validity_validator_v2.py", "sha256:f4ab638c79733f23b581c62680350ac961f91ae6f36fc506485fc81eb2b6a48a",
  ⟨"sft-openai-2026-source-validity-independent-python/2", "sha256:e954fb98ef3907da987e9ea5021018919efc977143a824d0eb532da2c1b4c921"⟩⟩
def execute := ObligationExecution.execute binding
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem completeRegisteredGraph : RegisteredChain2775.check.toOption = some () := by first | decide +kernel | cbv
theorem instantiatedChecks : (ValidityChecks2775.checks.map Prod.snd).all id = true := by first | decide +kernel | cbv
end SFT.MathematicsTranslation.ObligationEntry2775
