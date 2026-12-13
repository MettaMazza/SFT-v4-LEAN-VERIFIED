import SFT.Chemistry.SelectivityDistributionSource
open SFT.Host SFT.Chemistry.SelectivityDistributionSource
open SFT.Host.Canonical
-- These are the three analysis fields read by the original batch, extracted from its pinned document.
def main : IO Unit := do
 let analysis : Value := .object [
  ("complete_registered_reaction_row_count",.integer 130),
  ("reaction_rows_in_preregistered_order",.array (List.replicate 130 .null)),
  ("complete_result_vector_sha256",.text "sha256:611cbab61acea638fe76edfbe8c44c4e2fe88ae11e4a26568369c8253eab7c31")]
 let files ← authorities.mapM fun (path,_) => do
  let bytes ← IO.FS.readBinFile (System.FilePath.mk "work/pinned_selectivity2008" / path)
  return ({path:=path,present:=true,bytes:=bytes.size,hash:=Text.append "sha256:" (SHA256.digest bytes)} : SFT.Chemistry.AdditionAnalysis.FileReceipt)
 IO.ofExcept (batchBoundary ⟨files,analysis⟩)
 IO.println (render (.object [
  ("certificate",.text (completenessCertificate analysis)),
  ("targets",.array (targetReferences.map (fun r => .array [.text r.targetId,.text r.sourceId,.text r.description,.text r.path,.text r.hash])))]))
