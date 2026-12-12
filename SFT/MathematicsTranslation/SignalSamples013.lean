import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-PROVENANCE-013"
  title := "Signal-to-record provenance"
  statement := "Signal provenance is the complete ordered custody chain from source capture through sampling and representation transformation to the retained record."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-SPATIAL-MULTIDIMENSIONAL-012"]
  generationRule := "Generate the complete eight-axis SIGNAL-013 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-013 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "capture-sample-transform-provenance-chain"
  exactResult := "SIGNAL-013 uniquely retains capture-sample-transform-provenance-chain, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Signal provenance is the complete ordered custody chain from source capture through sampling and representation transformation to the retained record.", "signal provenance retains capture, sampling and quantization in exact order"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","signal provenance retains capture, sampling and quantization in exact order",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns signal-to-record provenance and forbids omission or duplicate ownership."
  derivation := "Signal provenance is the complete ordered custody chain from source capture through sampling and representation transformation to the retained record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["signal-to-record provenance"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry013
