import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-INTERPOLATION-BOUNDARY-009"
  title := "Interpolation correspondence boundary"
  statement := "Interpolation is admitted only over a frozen exact finite candidate grammar whose consistent forms are exhaustively enumerated; an ungenerated continuum is not inferred from finite samples."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-RECONSTRUCTION-008"]
  generationRule := "Generate the complete eight-axis SIGNAL-009 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-009 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "finite-generated-interpolation-candidates"
  exactResult := "SIGNAL-009 uniquely retains finite-generated-interpolation-candidates, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Interpolation is admitted only over a frozen exact finite candidate grammar whose consistent forms are exhaustively enumerated; an ungenerated continuum is not inferred from finite samples.", "the registered midpoint grammar enumerates all exact candidate values and retains its finite boundary"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the registered midpoint grammar enumerates all exact candidate values and retains its finite boundary",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns interpolation correspondence boundary and forbids omission or duplicate ownership."
  derivation := "Interpolation is admitted only over a frozen exact finite candidate grammar whose consistent forms are exhaustively enumerated; an ungenerated continuum is not inferred from finite samples."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["interpolation correspondence boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry009
