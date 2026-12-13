import SFT.MathematicsTranslation.InferenceForms010Execution
namespace SFT.MathematicsTranslation.InferenceForms010Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  InferenceFormsExecution.beginExecution decode InferenceForms010Execution.specification
    InferenceForms010Execution.binding files host implementation authority
    ⟨"sft-information-science-infer-001-014-independent-python/1", "sha256:c4b39a95532ec1bcb804507e418ccd1a7f245fba37fcf4d7729baa335762ba34"⟩

end SFT.MathematicsTranslation.InferenceForms010Native
