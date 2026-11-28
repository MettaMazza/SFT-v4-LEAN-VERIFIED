import SFT.Applications.Discovery.MaxCLI
open SFT.Applications.Discovery MaxCLI Reports Display
open SFT.Host.Text

def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def okInt (result : Except String Int) (expected : Int) : Bool :=
 match result with | .ok n => decide (n=expected) | .error _ => false
def main : IO Unit := do
 require "default100" (okInt (limitOption [] "--axis1-limit" 100) 100)
 require "last duplicate wins" (okInt (limitOption ["--axis1-limit=4","--axis1-limit=6"] "--axis1-limit" 100) 6)
 require "signed negative domain" (okInt (limitOption ["--depth-limit=-3"] "--depth-limit" 56) (-3))
 require "source split takesfirstvalue" (okInt (limitOption ["--depth-limit=4=ignored"] "--depth-limit" 56) 4)
 require "unselected invalidlimit ignored" (okInt (limitOption ["--other=bad"] "--depth-limit" 56) 56)
 require "bad selectedlimit rejected" (match limitOption ["--depth-limit=bad"] "--depth-limit" 56 with | .error _ => true | .ok _ => false)
 require "all selects eachmode" ((["--predictions","--deep-axis1","--sector-scan","--cross-identity","--orbit-census","--falsification","--auto-extend","--running-curves","--census"]).all (enabled ["--all"]))
 require "positive sign whitespace separators" (okInt (limitOption ["--axis1-limit= +1_0 "] "--axis1-limit" 100) 10)
 require "invalid separators rejected" ((parseInteger "1__0").isNone && (parseInteger "1_").isNone)
 let root := "work/turn1064_recovery/reference/applications/discovery-SFT-v2"
 MaxCLI.run root "work/max_reports1638" ["--deep-axis1","--sector-scan","--cross-identity","--orbit-census","--auto-extend","--running-curves","--census","--axis1-limit=10","--census-limit=20","--depth-limit=12"]
 line "PASS seven original max modes"
