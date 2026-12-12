import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-FINITE-SUFFICIENCY-004"
  title := "Exact finite sampling sufficiency"
  statement := "A sample is sufficient for a frozen finite signal grammar exactly when every generated signal consistent with that sample reconstructs to one source form; complete candidate enumeration proves the boundary."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-SAMPLING-SELECTION-003"]
  generationRule := "Generate the complete eight-axis SIGNAL-004 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-004 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "grammar-exhaustive-reconstruction-sufficiency"
  exactResult := "SIGNAL-004 uniquely retains grammar-exhaustive-reconstruction-sufficiency, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["A sample is sufficient for a frozen finite signal grammar exactly when every generated signal consistent with that sample reconstructs to one source form; complete candidate enumeration proves the boundary.", "the first two retained values reconstruct every length-six member of the registered alternating grammar"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the first two retained values reconstruct every length-six member of the registered alternating grammar",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact finite sampling sufficiency and forbids omission or duplicate ownership."
  derivation := "A sample is sufficient for a frozen finite signal grammar exactly when every generated signal consistent with that sample reconstructs to one source form; complete candidate enumeration proves the boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["exact finite sampling sufficiency"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry004
