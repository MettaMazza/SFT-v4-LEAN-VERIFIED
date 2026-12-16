import SFT.MathematicsTranslation.SourceAssembly
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ExtendedAssembly
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource SFT.Translation1500Sources SourceAssembly
def sourcePaths (base : String) (extra : List String) (b : Binding) (deps : List String) (census : Value)
    (certs : List Certificate) : Except String (List String) := do
  let fixed := [base,b.laws,b.externalFile,b.execution,
    b.registry,b.vector] ++ extra ++ [b.wrapper]
  return (fixed ++ (← dependencies deps census certs)).eraseDups

def assemble (decode : ByteArray → Except String Value) (base : String) (extra : List String) (b : Binding)
    (deps : List String) (files : List File) : Except String Value := do
  let census ← decode (← fileBytes files "census/claims.json")
  let mut certs : List Certificate := []
  for f in files do
    if deps.any (fun cid => SFT.Host.Text.isPrefix ("claims/" ++ cid ++ "/certificate").toUTF8.data.toList f.path.toUTF8.data.toList &&
        SFT.Host.Text.isPrefix ".json".toUTF8.data.toList.reverse f.path.toUTF8.data.toList.reverse && (SFT.Host.Text.chars f.path).count (Char.ofNat 47) == 2) then
      certs := ⟨f.path,← decode f.bytes⟩ :: certs
  let paths ← ExtendedAssembly.sourcePaths base extra b deps census certs.reverse
  let pairs ← paths.mapM fun p => do return (p,fileHash (← fileBytes files p))
  let manifest := Value.array ((sortFields pairs).map fun p =>
    .object [("path",.text p.1),("content_hash",.text p.2)])
  unless CanonicalExecutionChunks.identity manifest == b.manifestHash do
    throw "current certificates or source bytes differ from pinned manifest"
  unless fileHash (← fileBytes files b.validator) == b.validatorHash do
    throw "independent validator identity changed"
  return manifest

end SFT.MathematicsTranslation.ExtendedAssembly
