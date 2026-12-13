import SFT.MathematicsTranslation.DerivationSteps
namespace SFT.MathematicsTranslation.RegisteredChain2771
open DerivationSteps
def steps : List Step := [
  ⟨"admission-laws", "dependency_composition", [], [], ["SFT-FOUNDATION-ADMISSION-ENFORCEMENT-001", "SFT-MATH-LOGIC-PROOF-001"], "SFT validity requires empty registered axioms, zero free parameters, generated-domain proof objects and a root-bound complete trace"⟩,
  ⟨"domain-laws", "dependency_composition", [], [], ["SFT-MATH-COMB-CODING-PACKING-010", "SFT-MATH-GEOM-PACKING-COVERING-TESSELLATION-015", "SFT-MATH-LIMIT-CONTINUUM-002"], "SFT retains each generated code and hierarchy stage but denies the completed ungenerated total range required by the source object."⟩,
  ⟨"exact-artifact", "exact_source_extraction", [], ["source-axiom-vector", "source-token-coverage"], [], "the exact frozen declaration, quantifiers, axiom vector and theorem-specific source tokens are fixed"⟩,
  ⟨"assume-source-valid", "validity_assumption", ["exact-artifact"], [], [], "SFTValid(exact frozen artifact MetricCodes.Spherical.HigherHierarchy.strict_hierarchy)"⟩,
  ⟨"validity-requirements", "definition_elimination", ["admission-laws", "assume-source-valid"], [], [], "the submitted artifact has zero registered axioms and every necessary source carrier is SFT-admitted"⟩,
  ⟨"source-failures", "exact_source_extraction", ["exact-artifact", "domain-laws"], ["source-axiom-vector", "source-token-coverage"], [], "the artifact has three registered axioms and requires an all-level hierarchy of completed real rate infima over an unbounded natural index"⟩,
  ⟨"axiom-contradiction", "contradiction", ["validity-requirements", "source-failures"], ["axiom-zero-nonzero-contradiction"], [], "the same exact artifact has both zero registered axioms and three registered axioms"⟩,
  ⟨"carrier-conflict", "carrier_conflict", ["validity-requirements", "source-failures"], [], [], "the same necessary source component is both SFT-admitted and excluded by the governing SFT domain law"⟩,
  ⟨"validity-negation", "negation_introduction", ["assume-source-valid", "axiom-contradiction", "carrier-conflict"], [], [], "Not SFTValid(exact frozen artifact MetricCodes.Spherical.HigherHierarchy.strict_hierarchy): assuming this artifact is an SFT-valid derivation forces the axiom vector to be empty and every necessary carrier to be SFT-admitted, while the exact frozen source exposes the nonempty vector [propext, Classical.choice, Quot.sound] and requires an all-level hierarchy of completed real rate infima over an unbounded natural index."⟩,
  ⟨"nontransfer", "nontransfer", ["validity-negation"], ["source-native-distinct", "nontransfer-flags"], [], "REGISTERED_SOURCE_VALIDITY_NEGATION"⟩]
def check := validate .sourceValidity ["carrier_conflict", "contradiction", "definition_elimination", "dependency_composition", "exact_source_extraction", "negation_introduction", "nontransfer", "validity_assumption"]
  ["SFT-FOUNDATION-ADMISSION-ENFORCEMENT-001", "SFT-MATH-LOGIC-PROOF-001", "SFT-MATH-COMB-CODING-PACKING-010", "SFT-MATH-GEOM-PACKING-COVERING-TESSELLATION-015", "SFT-MATH-LIMIT-CONTINUUM-002"] ["source-axiom-vector", "axiom-zero-nonzero-contradiction", "source-token-coverage", "source-native-distinct", "nontransfer-flags"] steps
end SFT.MathematicsTranslation.RegisteredChain2771
