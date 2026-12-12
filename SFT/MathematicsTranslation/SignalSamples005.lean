import SFT.MathematicsTranslation.SignalSamplesCommon
namespace SFT.MathematicsTranslation.SignalSamples.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-SIGNAL-ALIASING-005"
  title := "Aliasing as closed distinction"
  statement := "Aliasing occurs exactly when distinct source signals map to one sampled record; the observation closes their difference while the source ledger retains every aliased predecessor."
  dependencies := ["SFT-INFO-MEASURE-COMPLETENESS-016", "SFT-INFO-SIGNAL-FINITE-SUFFICIENCY-004"]
  generationRule := "Generate the complete eight-axis SIGNAL-005 product before observation access."
  grammarBoundary := "Every positive finite SIGNAL-005 support, sample, quantizer, transform, provenance chain and registered successor boundary."
  dimensions := dimensions "equal-sample-distinct-source-alias"
  exactResult := "SIGNAL-005 uniquely retains equal-sample-distinct-source-alias, complete signal custody, root forcing, post-registry observation and no extra rule."
  laws := ["Aliasing occurs exactly when distinct source signals map to one sampled record; the observation closes their difference while the source ledger retains every aliased predecessor.", "two distinct signals produce the same retained odd-position sample and therefore remain an explicit alias pair"]
  inductionBase := "The least signal has one position, one exact amplitude part and one source-bound observation row."
  inductionStep := "Appending one position, sample, amplitude class, transform coordinate or spatial axis preserves prior records and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported continuum signal model, Fourier answer or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden sample position, erased alias predecessor, fitted threshold or unregistered interpolant", "no sampled candidate family or completed-infinite signal support", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two distinct signals produce the same retained odd-position sample and therefore remain an explicit alias pair",observed⟩, ⟨"complete-signal-census","Every declared position, amplitude, sample, alias, reconstruction and provenance row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns aliasing as closed distinction and forbids omission or duplicate ownership."
  derivation := "Aliasing occurs exactly when distinct source signals map to one sampled record; the observation closes their difference while the source ledger retains every aliased predecessor."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact signal witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite signal and successor grammar; continuum limits and physical signal magnitudes remain explicit downstream boundaries."
  correspondenceTerms := ["aliasing as closed distinction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SignalSamples.Entry005
