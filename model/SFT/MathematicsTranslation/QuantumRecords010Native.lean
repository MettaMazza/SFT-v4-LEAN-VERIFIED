import SFT.MathematicsTranslation.QuantumRecords010Execution
namespace SFT.MathematicsTranslation.QuantumRecords010Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumRecordsExecution.beginExecution decode QuantumRecords010Execution.specification
    QuantumRecords010Execution.binding files host implementation authority
    ⟨"sft-information-science-corr-001-016-independent-python/1", "sha256:e5278a68b5470355fc82bc09ed8ef8898fd9249a0fa275f9fdbb9bd495d03d73"⟩

end SFT.MathematicsTranslation.QuantumRecords010Native
