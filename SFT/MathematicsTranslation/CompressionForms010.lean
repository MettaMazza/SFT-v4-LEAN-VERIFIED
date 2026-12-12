import SFT.MathematicsTranslation.CompressionFormsCommon
namespace SFT.MathematicsTranslation.CompressionForms.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-INFO-COMP-DISTORTION-010"
  title := "Exact distortion relation"
  statement := "Distortion is the exact part of common source positions whose reconstructed labels differ, with held source/image orientation and structural absence rather than numerical zero for exact agreement."
  dependencies := ["SFT-INFO-SIGNAL-COMPLETENESS-014", "SFT-INFO-COMP-LOSSY-COARSENING-009"]
  generationRule := "Generate the complete eight-axis COMP-010 product before observation access."
  grammarBoundary := "Every positive finite COMP-010 source, code, reconstruction, distortion, resource ledger and registered successor boundary."
  dimensions := dimensions "exact-position-mismatch-part"
  exactResult := "COMP-010 uniquely retains exact-position-mismatch-part, complete compression custody, root forcing, post-registry observation and no extra rule."
  laws := ["Distortion is the exact part of common source positions whose reconstructed labels differ, with held source/image orientation and structural absence rather than numerical zero for exact agreement.", "exact mismatch distortion is one quarter and exact reconstruction records structural absence"]
  inductionBase := "The least code has one source form, one codeword, one exact inverse and structural absence of distortion."
  inductionStep := "Appending one source symbol, phrase, codeword, layer or side-information row preserves prior reconstructions and enumerates every new code relation exactly once."
  boundaryExclusions := ["no axiom, imported entropy model, rate-distortion formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no fitted dictionary, hidden model selection, erased microform or unregistered code grammar", "no sampled candidate family or completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact mismatch distortion is one quarter and exact reconstruction records structural absence",observed⟩, ⟨"complete-compression-census","Every declared source, codeword, reconstruction, closed form, rate and distortion row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact distortion relation and forbids omission or duplicate ownership."
  derivation := "Distortion is the exact part of common source positions whose reconstructed labels differ, with held source/image orientation and structural absence rather than numerical zero for exact agreement."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact compression witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite code grammar; unrestricted universal description complexity and continuum rate-distortion limits remain explicit boundaries."
  correspondenceTerms := ["exact distortion relation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CompressionForms.Entry010
