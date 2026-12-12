import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-SPATIAL-MULTIDIMENSIONAL-012"
  title := "Spatial and multidimensional sampling"
  statement := "Multidimensional signal support is the complete ordered coordinate product; sampling retains selected coordinate tuples and their source-bound amplitudes."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-TIME-FREQUENCY-011"]
  generationRule := "Generate the complete eight-axis SIGNAL-012 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-012 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "complete-coordinate-product-support"
  exactResult := "SIGNAL-012 uniquely retains complete-coordinate-product-support, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Multidimensional signal support is the complete ordered coordinate product; sampling retains selected coordinate tuples and their source-bound amplitudes.", "a two-by-three spatial carrier contains every coordinate exactly once"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a two-by-three spatial carrier contains every coordinate exactly once",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns spatial and multidimensional sampling and forbids omission or duplicate ownership."
  derivation := "Multidimensional signal support is the complete ordered coordinate product; sampling retains selected coordinate tuples and their source-bound amplitudes."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["spatial and multidimensional sampling"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry012
