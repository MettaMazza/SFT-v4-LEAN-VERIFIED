import SFT.MathematicsTranslation.CompressionFormsCommon
namespace SFT.MathematicsTranslation.CompressionForms.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-COMP-PREFIX-TREE-002"
  title := "Prefix-tree compression structure"
  statement := "A prefix-tree code places each source symbol at one generated leaf and forbids any codeword leaf from lying on the path to another, forcing boundary-free unique parsing."
  dependencies := ["SFT-INFO-SIGNAL-COMPLETENESS-014", "SFT-INFO-COMP-LOSSLESS-RECONSTRUCTION-001"]
  generationRule := "Generate the complete eight-axis COMP-002 product before observation access."
  grammarBoundary := "Every positive finite COMP-002 source, code, reconstruction, distortion, resource ledger and registered successor boundary."
  dimensions := dimensions "prefix-free-leaf-code"
  exactResult := "COMP-002 uniquely retains prefix-free-leaf-code, complete compression custody, root forcing, post-registry observation and no extra rule."
  laws := ["A prefix-tree code places each source symbol at one generated leaf and forbids any codeword leaf from lying on the path to another, forcing boundary-free unique parsing.", "the prefix tree has three leaves and no leaf lies above another leaf"]
  inductionBase := "The least code has one source form, one codeword, one exact inverse and structural absence of distortion."
  inductionStep := "Appending one source symbol, phrase, codeword, layer or side-information row preserves prior reconstructions and enumerates every new code relation exactly once."
  boundaryExclusions := ["no axiom, imported entropy model, rate-distortion formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no fitted dictionary, hidden model selection, erased microform or unregistered code grammar", "no sampled candidate family or completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the prefix tree has three leaves and no leaf lies above another leaf",observed⟩, ⟨"complete-compression-census","Every declared source, codeword, reconstruction, closed form, rate and distortion row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns prefix-tree compression structure and forbids omission or duplicate ownership."
  derivation := "A prefix-tree code places each source symbol at one generated leaf and forbids any codeword leaf from lying on the path to another, forcing boundary-free unique parsing."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact compression witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite code grammar; unrestricted universal description complexity and continuum rate-distortion limits remain explicit boundaries."
  correspondenceTerms := ["prefix-tree compression structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CompressionForms.Entry002
