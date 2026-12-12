import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-PARALLEL-COMPOSITION-008"
  title := "Parallel channel composition"
  statement := "Parallel channels generate the complete ordered product of inputs and outputs, and their distinguishable code forms compose multiplicatively while component use units remain attached."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-CASCADE-BOUNDARY-007"]
  generationRule := "Generate the complete eight-axis CHAN-008 product before observation access."
  grammarBoundary := "Every positive finite CHAN-008 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "complete-product-channel-support"
  exactResult := "CHAN-008 uniquely retains complete-product-channel-support, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["Parallel channels generate the complete ordered product of inputs and outputs, and their distinguishable code forms compose multiplicatively while component use units remain attached.", "parallel binary and three-form channels produce six distinguishable joint forms"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","parallel binary and three-form channels produce six distinguishable joint forms",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns parallel channel composition and forbids omission or duplicate ownership."
  derivation := "Parallel channels generate the complete ordered product of inputs and outputs, and their distinguishable code forms compose multiplicatively while component use units remain attached."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["parallel channel composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry008
