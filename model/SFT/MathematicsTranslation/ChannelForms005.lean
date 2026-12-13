import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-RESOURCE-CAPACITY-005"
  title := "Resource-bounded channel capacity"
  statement := "Resource-bounded capacity is the largest distinguishable codebook inside a frozen use, input, depth or retained-record budget; every excluded candidate retains its failed resource or distinction condition."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-SINGLE-USER-CAPACITY-004"]
  generationRule := "Generate the complete eight-axis CHAN-005 product before observation access."
  grammarBoundary := "Every positive finite CHAN-005 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "registered-resource-codebook-maximum"
  exactResult := "CHAN-005 uniquely retains registered-resource-codebook-maximum, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["Resource-bounded capacity is the largest distinguishable codebook inside a frozen use, input, depth or retained-record budget; every excluded candidate retains its failed resource or distinction condition.", "restricting the admissible codebook to two inputs gives exactly two resource-bounded distinguishable forms"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","restricting the admissible codebook to two inputs gives exactly two resource-bounded distinguishable forms",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns resource-bounded channel capacity and forbids omission or duplicate ownership."
  derivation := "Resource-bounded capacity is the largest distinguishable codebook inside a frozen use, input, depth or retained-record budget; every excluded candidate retains its failed resource or distinction condition."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["resource-bounded channel capacity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry005
