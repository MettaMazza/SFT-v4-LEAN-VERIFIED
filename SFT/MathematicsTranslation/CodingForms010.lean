import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-CONVOLUTIONAL-CORRESPONDENCE-010"
  title := "Convolutional-code correspondence"
  statement := "Convolutional correspondence is a finite Fold process whose output row is forced by the current input and retained predecessor state, with every state transition and output coordinate preserved."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-BURST-CORRECTION-009"]
  generationRule := "Generate the complete eight-axis CODE-010 product before observation access."
  grammarBoundary := "Every positive finite CODE-010 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "state-retaining-convolution-code"
  exactResult := "CODE-010 uniquely retains state-retaining-convolution-code, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["Convolutional correspondence is a finite Fold process whose output row is forced by the current input and retained predecessor state, with every state transition and output coordinate preserved.", "the finite-state convolution record retains every input, predecessor state and two-label output row"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the finite-state convolution record retains every input, predecessor state and two-label output row",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns convolutional-code correspondence and forbids omission or duplicate ownership."
  derivation := "Convolutional correspondence is a finite Fold process whose output row is forced by the current input and retained predecessor state, with every state transition and output coordinate preserved."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["convolutional-code correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry010
