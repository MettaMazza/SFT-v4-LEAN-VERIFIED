import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-SAMPLING-SELECTION-003"
  title := "Sampling as retained position selection"
  statement := "Sampling is a held selection of declared source positions that retains each chosen position, amplitude and provenance link to the complete signal."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-AMPLITUDE-SUPPORT-002"]
  generationRule := "Generate the complete eight-axis SIGNAL-003 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-003 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "source-bound-position-selection"
  exactResult := "SIGNAL-003 uniquely retains source-bound-position-selection, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Sampling is a held selection of declared source positions that retains each chosen position, amplitude and provenance link to the complete signal.", "sampling retains selected source positions and their exact amplitudes"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","sampling retains selected source positions and their exact amplitudes",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns sampling as retained position selection and forbids omission or duplicate ownership."
  derivation := "Sampling is a held selection of declared source positions that retains each chosen position, amplitude and provenance link to the complete signal."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["sampling as retained position selection"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry003
