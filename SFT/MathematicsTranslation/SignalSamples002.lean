import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-AMPLITUDE-SUPPORT-002"
  title := "Amplitude-label and support separation"
  statement := "Signal support identifies where observations occur; amplitude labels identify what exact part is retained there. Neither carrier may silently replace the other."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-ORDERED-RECORD-001"]
  generationRule := "Generate the complete eight-axis SIGNAL-002 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-002 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "separate-support-and-amplitude-custody"
  exactResult := "SIGNAL-002 uniquely retains separate-support-and-amplitude-custody, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Signal support identifies where observations occur; amplitude labels identify what exact part is retained there. Neither carrier may silently replace the other.", "support positions and exact amplitude labels are separately reconstructible"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","support positions and exact amplitude labels are separately reconstructible",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns amplitude-label and support separation and forbids omission or duplicate ownership."
  derivation := "Signal support identifies where observations occur; amplitude labels identify what exact part is retained there. Neither carrier may silently replace the other."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["amplitude-label and support separation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry002
