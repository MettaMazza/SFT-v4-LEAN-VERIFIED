import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-QUANTIZATION-PARTITION-006"
  title := "Quantization as observation partition"
  statement := "Quantization is a complete nonoverlapping partition of the declared exact amplitude support with one retained class label for every source amplitude."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-ALIASING-005"]
  generationRule := "Generate the complete eight-axis SIGNAL-006 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-006 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "complete-exact-amplitude-partition"
  exactResult := "SIGNAL-006 uniquely retains complete-exact-amplitude-partition, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Quantization is a complete nonoverlapping partition of the declared exact amplitude support with one retained class label for every source amplitude.", "the exact amplitude support is partitioned into one low and one high quantization class"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact amplitude support is partitioned into one low and one high quantization class",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns quantization as observation partition and forbids omission or duplicate ownership."
  derivation := "Quantization is a complete nonoverlapping partition of the declared exact amplitude support with one retained class label for every source amplitude."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["quantization as observation partition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry006
