import SFT.MathematicsTranslation.SignalSamples011Execution
namespace SFT.MathematicsTranslation.SignalSamples011Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SignalSamplesExecution.beginExecution decode SignalSamples011Execution.specification
    SignalSamples011Execution.binding files host implementation authority
    ⟨"sft-information-science-signal-001-014-independent-python/1", "sha256:de5f55ae4b65f83f53fd08852fc347a8de7922359abbe17a8ab980cb7d58bd78"⟩

end SFT.MathematicsTranslation.SignalSamples011Native
