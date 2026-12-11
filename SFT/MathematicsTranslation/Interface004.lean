import SFT.MathematicsTranslation.InterfaceCommon
namespace SFT.MathematicsTranslation.Interface.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-XINT-CHEMISTRY-HANDOFF-004"
  title := "Mathematics-to-Chemistry structure handoff"
  statement := "Mathematics supplies graph and algebraic structures; Chemistry alone owns chemical identity, reaction meaning and chemical measurement."
  dependencies := ["SFT-MATH-SYMB-CONSTRUCTIVE-CERTIFICATE-010", "SFT-MATH-XINT-PHYSICS-HANDOFF-003"]
  generationRule := "Generate the complete eight-axis XINT-004 product before observation access."
  grammarBoundary := "Every supplied XINT-004 mathematical identity, source ownership, downstream reference and registered extension boundary."
  dimensions := dimensions "typed-chemistry-structure-handoff"
  exactResult := "XINT-004 uniquely retains typed-chemistry-structure-handoff, one-owner custody, root forcing, post-registry observation and no extra rule."
  laws := ["Mathematics supplies graph and algebraic structures; Chemistry alone owns chemical identity, reaction meaning and chemical measurement.", "the Chemistry interface transfers graphs and enumeration while Chemistry retains chemical identity, reaction measurement and context"]
  inductionBase := "The least interface retains one mathematical identity, one owner and one typed consumer reference."
  inductionStep := "Appending one consumer or shared structure preserves its owner and enumerates every new typed handoff exactly once."
  boundaryExclusions := ["no axiom, imported branch conclusion or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no duplicated ownership, silent semantic import or untyped handoff", "no downstream measurement is recast as a mathematical premise", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the Chemistry interface transfers graphs and enumeration while Chemistry retains chemical identity, reaction measurement and context",observed⟩, ⟨"one-owner-custody","Every declared structure and downstream meaning remain separately owned.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns mathematics-to-chemistry structure handoff."
  derivation := "Mathematics supplies graph and algebraic structures; Chemistry alone owns chemical identity, reaction meaning and chemical measurement."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact ownership witness and reject four controls."
  limitations := "The claim closes the declared interface census; new sciences enter only by lawful versioned extension."
  correspondenceTerms := ["mathematics-to-chemistry structure handoff"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Interface.Entry004
