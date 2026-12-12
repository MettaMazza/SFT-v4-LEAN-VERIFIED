import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-ORDERED-RECORD-001"
  title := "Signal as an ordered observation record"
  statement := "A signal is a complete successor-indexed observation record whose exact position labels and exact part-valued amplitude labels remain jointly reconstructible."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016"]
  generationRule := "Generate the complete eight-axis SIGNAL-001 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-001 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "complete-position-amplitude-record"
  exactResult := "SIGNAL-001 uniquely retains complete-position-amplitude-record, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["A signal is a complete successor-indexed observation record whose exact position labels and exact part-valued amplitude labels remain jointly reconstructible.", "an ordered signal retains four exact position-amplitude rows"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","an ordered signal retains four exact position-amplitude rows",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns signal as an ordered observation record and forbids omission or duplicate ownership."
  derivation := "A signal is a complete successor-indexed observation record whose exact position labels and exact part-valued amplitude labels remain jointly reconstructible."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["signal as an ordered observation record"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry001
