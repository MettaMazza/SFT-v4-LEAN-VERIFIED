import SFT.MathematicsTranslation.CompressionFormsCommon
namespace SFT.MathematicsTranslation.CompressionForms.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-COMP-DICTIONARY-003"
  title := "Dictionary compression structure"
  statement := "Dictionary compression replaces registered source phrases with retained tokens; the complete token dictionary and ordered token stream reconstruct the source exactly."
  dependencies := ["SFT-INFO-SIGNAL-COMPLETENESS-014", "SFT-INFO-COMP-PREFIX-TREE-002"]
  generationRule := "Generate the complete eight-axis COMP-003 product before observation access."
  grammarBoundary := "Every positive finite COMP-003 source, code, reconstruction, distortion, resource ledger and registered successor boundary."
  dimensions := dimensions "source-bound-dictionary-expansion"
  exactResult := "COMP-003 uniquely retains source-bound-dictionary-expansion, complete compression custody, root forcing, post-registry observation and no extra rule."
  laws := ["Dictionary compression replaces registered source phrases with retained tokens; the complete token dictionary and ordered token stream reconstruct the source exactly.", "three dictionary tokens reconstruct the exact nine-symbol source"]
  inductionBase := "The least code has one source form, one codeword, one exact inverse and structural absence of distortion."
  inductionStep := "Appending one source symbol, phrase, codeword, layer or side-information row preserves prior reconstructions and enumerates every new code relation exactly once."
  boundaryExclusions := ["no axiom, imported entropy model, rate-distortion formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no fitted dictionary, hidden model selection, erased microform or unregistered code grammar", "no sampled candidate family or completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","three dictionary tokens reconstruct the exact nine-symbol source",observed⟩, ⟨"complete-compression-census","Every declared source, codeword, reconstruction, closed form, rate and distortion row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns dictionary compression structure and forbids omission or duplicate ownership."
  derivation := "Dictionary compression replaces registered source phrases with retained tokens; the complete token dictionary and ordered token stream reconstruct the source exactly."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact compression witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite code grammar; unrestricted universal description complexity and continuum rate-distortion limits remain explicit boundaries."
  correspondenceTerms := ["dictionary compression structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CompressionForms.Entry003
