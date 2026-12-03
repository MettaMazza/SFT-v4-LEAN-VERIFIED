import SFT.Chemistry.SmithiumJointDetection
import SFT.Host.Canonical
open SFT.Chemistry.SmithiumJointDetection SFT.Host.Canonical

def main : IO Unit := do
 let r := jointDetectionRecord
 IO.println (render (.object [("protocol_scope",.text r.protocolScope),
 ("required_records",.array (r.requiredRecords.map Value.text)),("current_status",.text r.currentStatus)]))
