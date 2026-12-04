import SFT.Chemistry.SmithiumSourceText
import SFT.Host.Canonical
open SFT.Chemistry SFT.Host.Canonical

def main (args : List String) : IO Unit := do
 let texts ← args.mapM (fun p => IO.FS.readFile (System.FilePath.mk p))
 let normalized := texts.map SmithiumSourceText.normalize
 let cases := ["", "<>", "<x>A</x>", "&alpha; &Delta; &ge; &plusmn;", "Á", "ﬁ", "각", "à̕", "́a", "＜tag＞", "≥αΔ±−–—"]
 IO.println (render (.object [
 ("normalized",.array (normalized.map Value.text)),
 ("folded",.array ((normalized.map SourceText.casefold).map Value.text)),
 ("cases",.array ((cases.map SmithiumSourceText.normalize).map Value.text)),
 ("nfkc_cases",.array ((cases.map SmithiumSourceText.nfkc).map Value.text))]))
