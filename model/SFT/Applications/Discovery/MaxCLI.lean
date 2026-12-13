import SFT.Host.ListIteration
import SFT.Applications.Discovery.MaxConsole
open scoped SFT.Host.ListIteration
namespace SFT.Applications.Discovery.MaxCLI
open SFT.Applications.Discovery Reports Display MaxDashboardConsole MaxConsole
open SFT.Host.Text

def has (args : List String) (flag : String) : Bool := args.any (fun s => SFT.Host.Text.equal s flag)
def enabled (args : List String) (flag : String) : Bool := has args flag || has args "--all"
def parseInteger (text : String) : Option Int := Id.run do
 let cs := MaxDashboard.trimChars (chars text)
 let negative := cs.headD 'x' == '-'
 let body := if negative || cs.headD 'x' == '+' then cs.drop 1 else cs
 if body.isEmpty then return none
 let mut number : Nat := 0
 let mut previousDigit := false
 for c in body do
  if c == '_' then
   if !previousDigit then return none
   previousDigit := false
  else if c.isDigit then
   number := number*10+c.toNat-'0'.toNat
   previousDigit := true
  else return none
 if !previousDigit then return none
 return some (if negative then -(Int.ofNat number) else Int.ofNat number)
def limitOption (args : List String) (name : String) (fallback : Int) : Except String Int := do
 let mut value := fallback
 for arg in args do
  if MaxDashboard.begins arg (append name "=") then
   let tail := ((chars arg).drop ((chars name).length+1)).takeWhile (fun c => !(c == '='))
   let text := String.ofList (MaxDashboard.trimChars tail)
   match parseInteger text with
   | none => .error (join ["invalid literal for int() with base 10: '",text,"'"])
   | some n => value := n
 return value
def requireLimit (args : List String) (name : String) (fallback : Int) : IO Int :=
 match limitOption args name fallback with | .ok n => pure n | .error e => throw (IO.userError e)
def usage : List String := [
 "\nUsage: python3 discovery_max.py [MODE]",
 "  --predictions      Full prediction dashboard",
 "  --deep-axis1       Extended orbit resolution (--axis1-limit=N)",
 "  --sector-scan      Prime sector exploration",
 "  --cross-identity   Cross-sector identity mining",
 "  --orbit-census     Complete orbit census (--census-limit=N)",
 "  --falsification    Falsification register",
 "  --auto-extend      Extended auto-proof (T1-T12)",
 "  --running-curves   Coupling running curves (--depth-limit=N)",
 "  --census           Unclaimed structure census",
 "  --all              Run every mode"]
def run (root : String) (directory : System.FilePath) (args : List String) : IO Unit := do
 IO.FS.createDirAll directory
 line "DISCOVERY MAX — maximum computational exploration"
 let hash ← selfHash root
 line (append "discovery.py hash: " (String.ofList ((chars hash).take 16)))
 line "engine: ratio.py (exact rationals)"
 if enabled args "--predictions" then predictions (← PhysicsRegistry.physicsClaims) directory
 if enabled args "--deep-axis1" then deepAxis (← requireLimit args "--axis1-limit" 100)
 if enabled args "--sector-scan" then sectors directory
 if enabled args "--cross-identity" then identities directory
 if enabled args "--orbit-census" then census (← requireLimit args "--census-limit" 120) directory
 if enabled args "--falsification" then falsificationRegister (← PhysicsRegistry.physicsClaims) directory
 if enabled args "--auto-extend" then autoExtend root directory
 if enabled args "--running-curves" then running (← requireLimit args "--depth-limit" 56) directory
 if enabled args "--census" then unclaimed root directory
 if args.isEmpty then for l in usage do line l
end SFT.Applications.Discovery.MaxCLI
