import SFT.EngineeringTranslation.NovelProtocolRecord
namespace SFT.EngineeringTranslation.TeslaResonantProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
def upstream : List String := ["SFT-PHYS-TESLA-RESONANT-TRANSFER-081", "SFT-PHYS-VALIDATION-TESLA-RESONANCE-FAMILY-082"]
def domainFields : List String := ["source-drive-phase-history", "resonator-mode-and-boundary-record", "receiver-load-history", "stored-delivered-returned-and-loss-carriers"]
def controls : List String := ["drive-absent", "off-resonance", "disconnected-path", "phase-reversed", "dummy-load", "independent-power-ledger"]
def stops : List String := ["calibration-expired", "unclosed-energy-ledger", "undeclared-mode", "unsafe-field-or-temperature", "raw-record-custody-broken"]
def protocol : Record := protocolRecord "tesla-resonant-connected-path-transfer" upstream domainFields controls stops
def record : Value := asValue protocol
def fieldsCheck : Bool := SFT.Chemistry.SourceExtraction.unique protocol.requiredFields
def controlsCheck : Bool := protocol.controls.length == 6
def statusCheck : Bool := Text.isPrefix "unperformed".toUTF8.data.toList protocol.outcomeStatus.toUTF8.data.toList
theorem requiredFieldsCount : protocol.requiredFields.length = 16 := rfl
theorem requiredFieldsDistinct : fieldsCheck = true := rfl
theorem controlsCount : protocol.controls.length = 6 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 2 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem outcomeUnperformed : statusCheck = true := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
theorem originalControls : controlsCheck = true := rfl
end SFT.EngineeringTranslation.TeslaResonantProtocol
