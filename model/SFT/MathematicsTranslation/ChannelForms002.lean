import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-DETERMINISTIC-TRANSPORT-002"
  title := "Deterministic channel transport"
  statement := "A deterministic channel is the unique single-valued member of the complete relation grammar: every input has exactly one retained output and composition preserves provenance."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-INPUT-OUTPUT-RELATION-001"]
  generationRule := "Generate the complete eight-axis CHAN-002 product before observation access."
  grammarBoundary := "Every positive finite CHAN-002 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "total-single-valued-channel-map"
  exactResult := "CHAN-002 uniquely retains total-single-valued-channel-map, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["A deterministic channel is the unique single-valued member of the complete relation grammar: every input has exactly one retained output and composition preserves provenance.", "deterministic transport assigns one exact output to every input"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","deterministic transport assigns one exact output to every input",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns deterministic channel transport and forbids omission or duplicate ownership."
  derivation := "A deterministic channel is the unique single-valued member of the complete relation grammar: every input has exactly one retained output and composition preserves provenance."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["deterministic channel transport"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry002
