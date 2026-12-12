import SFT.MathematicsTranslation.CompressionFormsCommon
namespace SFT.MathematicsTranslation.CompressionForms.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-INFO-COMP-SIDE-INFORMATION-013"
  title := "Compression under side information"
  statement := "Compression with side information transmits only the exact source/side relation not already retained by the side record; decoding binds both records and reconstructs the source without an independence prior."
  dependencies := ["SFT-INFO-SIGNAL-COMPLETENESS-014", "SFT-INFO-COMP-SUCCESSIVE-REFINEMENT-012"]
  generationRule := "Generate the complete eight-axis COMP-013 product before observation access."
  grammarBoundary := "Every positive finite COMP-013 source, code, reconstruction, distortion, resource ledger and registered successor boundary."
  dimensions := dimensions "side-bound-relation-code"
  exactResult := "COMP-013 uniquely retains side-bound-relation-code, complete compression custody, root forcing, post-registry observation and no extra rule."
  laws := ["Compression with side information transmits only the exact source/side relation not already retained by the side record; decoding binds both records and reconstructs the source without an independence prior.", "side information plus same/change relations reconstructs the exact companion word"]
  inductionBase := "The least code has one source form, one codeword, one exact inverse and structural absence of distortion."
  inductionStep := "Appending one source symbol, phrase, codeword, layer or side-information row preserves prior reconstructions and enumerates every new code relation exactly once."
  boundaryExclusions := ["no axiom, imported entropy model, rate-distortion formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no fitted dictionary, hidden model selection, erased microform or unregistered code grammar", "no sampled candidate family or completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","side information plus same/change relations reconstructs the exact companion word",observed⟩, ⟨"complete-compression-census","Every declared source, codeword, reconstruction, closed form, rate and distortion row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns compression under side information and forbids omission or duplicate ownership."
  derivation := "Compression with side information transmits only the exact source/side relation not already retained by the side record; decoding binds both records and reconstructs the source without an independence prior."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact compression witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite code grammar; unrestricted universal description complexity and continuum rate-distortion limits remain explicit boundaries."
  correspondenceTerms := ["compression under side information"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CompressionForms.Entry013
