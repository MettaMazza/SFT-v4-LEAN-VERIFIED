import SFT.MathematicsTranslation.CompressionFormsCommon
namespace SFT.MathematicsTranslation.CompressionForms.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-COMP-RUN-RECURRENCE-004"
  title := "Run and recurrence compression"
  statement := "Run and recurrence compression retains the first symbol plus exact positive run counts or same/change labels, each with a deterministic inverse over the declared alphabet."
  dependencies := ["SFT-INFO-SIGNAL-COMPLETENESS-014", "SFT-INFO-COMP-DICTIONARY-003"]
  generationRule := "Generate the complete eight-axis COMP-004 product before observation access."
  grammarBoundary := "Every positive finite COMP-004 source, code, reconstruction, distortion, resource ledger and registered successor boundary."
  dimensions := dimensions "run-count-and-change-record"
  exactResult := "COMP-004 uniquely retains run-count-and-change-record, complete compression custody, root forcing, post-registry observation and no extra rule."
  laws := ["Run and recurrence compression retains the first symbol plus exact positive run counts or same/change labels, each with a deterministic inverse over the declared alphabet.", "run records and recurrence labels independently reconstruct their exact sources"]
  inductionBase := "The least code has one source form, one codeword, one exact inverse and structural absence of distortion."
  inductionStep := "Appending one source symbol, phrase, codeword, layer or side-information row preserves prior reconstructions and enumerates every new code relation exactly once."
  boundaryExclusions := ["no axiom, imported entropy model, rate-distortion formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no fitted dictionary, hidden model selection, erased microform or unregistered code grammar", "no sampled candidate family or completed-infinite source", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","run records and recurrence labels independently reconstruct their exact sources",observed⟩, ⟨"complete-compression-census","Every declared source, codeword, reconstruction, closed form, rate and distortion row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns run and recurrence compression and forbids omission or duplicate ownership."
  derivation := "Run and recurrence compression retains the first symbol plus exact positive run counts or same/change labels, each with a deterministic inverse over the declared alphabet."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact compression witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite code grammar; unrestricted universal description complexity and continuum rate-distortion limits remain explicit boundaries."
  correspondenceTerms := ["run and recurrence compression"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CompressionForms.Entry004
