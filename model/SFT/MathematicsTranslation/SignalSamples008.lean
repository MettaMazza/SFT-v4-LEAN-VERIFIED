import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-RECONSTRUCTION-008"
  title := "Reconstruction from complete retained samples"
  statement := "Signal reconstruction is valid exactly when the retained sample record and declared grammar select one source signal and reproduce every position-amplitude row."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-QUANTIZATION-ERROR-007"]
  generationRule := "Generate the complete eight-axis SIGNAL-008 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-008 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "unique-source-bound-reconstruction"
  exactResult := "SIGNAL-008 uniquely retains unique-source-bound-reconstruction, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Signal reconstruction is valid exactly when the retained sample record and declared grammar select one source signal and reproduce every position-amplitude row.", "complete position-labelled samples reconstruct the exact original signal"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete position-labelled samples reconstruct the exact original signal",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns reconstruction from complete retained samples and forbids omission or duplicate ownership."
  derivation := "Signal reconstruction is valid exactly when the retained sample record and declared grammar select one source signal and reproduce every position-amplitude row."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["reconstruction from complete retained samples"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry008
