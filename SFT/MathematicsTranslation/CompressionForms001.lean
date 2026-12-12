import SFT.MathematicsTranslation.CompressionFormsCommon
namespace SFT.MathematicsTranslation.CompressionForms.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-COMP-LOSSLESS-RECONSTRUCTION-001"
  title := "Lossless code and exact reconstruction"
  statement := "A lossless code is an injective source-to-code relation with a total inverse on its image; decoding reproduces every source symbol and position exactly."
  dependencies := ["SFT-INFO-SIGNAL-COMPLETENESS-014"]
  generationRule := "Generate the complete eight-axis COMP-001 product before observation access."
  grammarBoundary := "Every positive finite COMP-001 source, code, reconstruction, distortion, resource ledger and registered successor boundary."
  dimensions := dimensions "bijective-source-code-reconstruction"
  exactResult := "COMP-001 uniquely retains bijective-source-code-reconstruction, complete compression custody, root forcing, post-registry observation and no extra rule."
  laws := ["A lossless code is an injective source-to-code relation with a total inverse on its image; decoding reproduces every source symbol and position exactly.", "the prefix code reconstructs the exact four-symbol source word"]
  inductionBase := "The least code has one source form, one codeword, one exact inverse and structural absence of distortion."
  inductionStep := "Appending one source symbol, phrase, codeword, layer or side-information row preserves prior reconstructions and enumerates every new code relation exactly once."
  boundaryExclusions := ["no axiom, imported entropy model, rate-distortion formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no fitted dictionary, hidden model selection, erased microform or unregistered code grammar", "no sampled candidate family or completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the prefix code reconstructs the exact four-symbol source word",observed⟩, ⟨"complete-compression-census","Every declared source, codeword, reconstruction, closed form, rate and distortion row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns lossless code and exact reconstruction and forbids omission or duplicate ownership."
  derivation := "A lossless code is an injective source-to-code relation with a total inverse on its image; decoding reproduces every source symbol and position exactly."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact compression witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite code grammar; unrestricted universal description complexity and continuum rate-distortion limits remain explicit boundaries."
  correspondenceTerms := ["lossless code and exact reconstruction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CompressionForms.Entry001
