import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-TIME-FREQUENCY-011"
  title := "Time-frequency support correspondence"
  statement := "Finite time-frequency correspondence retains ordered positions together with exact recurrence/change labels, forming a joint record without importing continuum frequency."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-TRANSFORM-REPRESENTATION-010"]
  generationRule := "Generate the complete eight-axis SIGNAL-011 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-011 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "position-and-change-joint-record"
  exactResult := "SIGNAL-011 uniquely retains position-and-change-joint-record, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Finite time-frequency correspondence retains ordered positions together with exact recurrence/change labels, forming a joint record without importing continuum frequency.", "time positions and change labels form a complete joint support record"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","time positions and change labels form a complete joint support record",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns time-frequency support correspondence and forbids omission or duplicate ownership."
  derivation := "Finite time-frequency correspondence retains ordered positions together with exact recurrence/change labels, forming a joint record without importing continuum frequency."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["time-frequency support correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry011
