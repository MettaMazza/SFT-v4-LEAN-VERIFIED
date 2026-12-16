import SFT.MathematicsTranslation.ObligationEntry2757
import SFT.MathematicsTranslation.ObligationEntry2758
import SFT.MathematicsTranslation.ObligationEntry2759
import SFT.MathematicsTranslation.ObligationEntry2760
import SFT.MathematicsTranslation.ObligationEntry2761
import SFT.MathematicsTranslation.ObligationEntry2762
import SFT.MathematicsTranslation.ObligationEntry2763
import SFT.MathematicsTranslation.ObligationEntry2764
import SFT.MathematicsTranslation.ObligationEntry2765
import SFT.MathematicsTranslation.ObligationEntry2766
import SFT.MathematicsTranslation.ObligationEntry2767
import SFT.MathematicsTranslation.ObligationEntry2768
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.PublishedReconstruction
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
/-- Fixed inputs from the published V3 revision. Archived certificate bindings remain available on each original entry. -/
def binding : Nat → Option ObligationExecution.Binding
  | 2757 => some { ObligationEntry2757.binding with expectedManifest := "sha256:3e672c4f7395d73e9dbddf8bc228570dc95805121218bed8cfc5965b36b278da" }
  | 2758 => some { ObligationEntry2758.binding with expectedManifest := "sha256:0a02b983eb581a7e9db4a7e38e4a8c2668e0ff3bf426c1f3786662ce2b9535ca" }
  | 2759 => some { ObligationEntry2759.binding with expectedManifest := "sha256:f84448d43b3198f03d8199cb9dcdaf32199ee5551fbd675052fd7cdeac6bf84e" }
  | 2760 => some { ObligationEntry2760.binding with expectedManifest := "sha256:1077313d28f5f10407ac1b0770c677318094f1b2f8b8e7936d204413a766f018" }
  | 2761 => some { ObligationEntry2761.binding with expectedManifest := "sha256:09a78a85d71ae31da42f4cf0cb8300d07d0232224b3985088829460d24e51df4" }
  | 2762 => some { ObligationEntry2762.binding with expectedManifest := "sha256:30e4758821e152670abd1cbd23efb8e6088fabf02fa36495b4fd84d78f716e04" }
  | 2763 => some { ObligationEntry2763.binding with expectedManifest := "sha256:1433386ff46dda166d65df17e8aa1380c4d03e5da6d986f824704328ac050b70" }
  | 2764 => some { ObligationEntry2764.binding with expectedManifest := "sha256:3a08d01367b4ed62e9f11cea8e65322af96a0605b2331b68406c9c4c3625e476" }
  | 2765 => some { ObligationEntry2765.binding with expectedManifest := "sha256:e71d9595724767f5de9b0e2146976fb533b1e4160f5ffaac2352128edca46181" }
  | 2766 => some { ObligationEntry2766.binding with expectedManifest := "sha256:8646933a0309a18bd3f7c0bc3e04746618e0aadb490f55af106328cffb5d6ba1" }
  | 2767 => some { ObligationEntry2767.binding with expectedManifest := "sha256:2e01757eecd975d838e4a131c2376d37f9a191fa1892aebed8832f77044028bb" }
  | 2768 => some { ObligationEntry2768.binding with expectedManifest := "sha256:b0e115429a3e05d1bfd9e0e805b5713fecffe27575354dc696c936a237586acf" }
  | _ => none
def execute (position : Nat) (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File) (authority : List String) := do
  let some b := binding position | throw "unknown reconstruction position"
  ObligationExecution.execute b decode files authority
end SFT.MathematicsTranslation.PublishedReconstruction
