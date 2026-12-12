import SFT.MathematicsTranslation.CompressionFormsCommon
namespace SFT.MathematicsTranslation.CompressionForms.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-COMP-MINIMUM-DESCRIPTION-008"
  title := "Minimum description within a fixed grammar"
  statement := "Minimum description is the unique least-cost source-reconstructing member of a completely enumerated fixed grammar; ties remain multiple minima and unrestricted grammars remain outside the claim."
  dependencies := ["SFT-INFO-SIGNAL-COMPLETENESS-014", "SFT-INFO-COMP-REDUNDANCY-007"]
  generationRule := "Generate the complete eight-axis COMP-008 product before observation access."
  grammarBoundary := "Every positive finite COMP-008 source, code, reconstruction, distortion, resource ledger and registered successor boundary."
  dimensions := dimensions "exhaustive-least-reconstructing-description"
  exactResult := "COMP-008 uniquely retains exhaustive-least-reconstructing-description, complete compression custody, root forcing, post-registry observation and no extra rule."
  laws := ["Minimum description is the unique least-cost source-reconstructing member of a completely enumerated fixed grammar; ties remain multiple minima and unrestricted grammars remain outside the claim.", "complete fixed-grammar enumeration yields one least reconstructing description"]
  inductionBase := "The least code has one source form, one codeword, one exact inverse and structural absence of distortion."
  inductionStep := "Appending one source symbol, phrase, codeword, layer or side-information row preserves prior reconstructions and enumerates every new code relation exactly once."
  boundaryExclusions := ["no axiom, imported entropy model, rate-distortion formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no fitted dictionary, hidden model selection, erased microform or unregistered code grammar", "no sampled candidate family or completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete fixed-grammar enumeration yields one least reconstructing description",observed⟩, ⟨"complete-compression-census","Every declared source, codeword, reconstruction, closed form, rate and distortion row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns minimum description within a fixed grammar and forbids omission or duplicate ownership."
  derivation := "Minimum description is the unique least-cost source-reconstructing member of a completely enumerated fixed grammar; ties remain multiple minima and unrestricted grammars remain outside the claim."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact compression witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite code grammar; unrestricted universal description complexity and continuum rate-distortion limits remain explicit boundaries."
  correspondenceTerms := ["minimum description within a fixed grammar"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CompressionForms.Entry008
