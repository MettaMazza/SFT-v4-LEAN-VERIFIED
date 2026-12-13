import SFT.Chemistry.SmithiumJointDetection
import SFT.Host.Canonical
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry.SmithiumJointDetection SFT.Host.Canonical

def main : IO Unit := do
 let r := jointDetectionRecord
 SFT.Host.EntryIO.println (render (.object [("protocol_scope",.text r.protocolScope),
 ("required_records",.array (r.requiredRecords.map Value.text)),("current_status",.text r.currentStatus)]))
