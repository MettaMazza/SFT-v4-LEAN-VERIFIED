import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-QUANTIZATION-ERROR-007"
  title := "Quantization error custody"
  statement := "Quantization error is the exact part between a source amplitude and its retained representative together with held/opposed orientation; no negative or floating scalar enters."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-QUANTIZATION-PARTITION-006"]
  generationRule := "Generate the complete eight-axis SIGNAL-007 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-007 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "held-oriented-exact-error-part"
  exactResult := "SIGNAL-007 uniquely retains held-oriented-exact-error-part, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Quantization error is the exact part between a source amplitude and its retained representative together with held/opposed orientation; no negative or floating scalar enters.", "quantization error retains held orientation and an exact one-eighth part without a negative scalar"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","quantization error retains held orientation and an exact one-eighth part without a negative scalar",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns quantization error custody and forbids omission or duplicate ownership."
  derivation := "Quantization error is the exact part between a source amplitude and its retained representative together with held/opposed orientation; no negative or floating scalar enters."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["quantization error custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry007
