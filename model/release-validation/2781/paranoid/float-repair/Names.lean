import Lean
open Lean
def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `SFT.Applications.Discovery.FloatText}] {}
  for (n,c) in env.constants.toList do
    if let some i := env.getModuleIdxFor? n then
      if env.header.moduleNames[i.toNat]! == `SFT.Applications.Discovery.FloatText then
        IO.println s!"{n} internal={n.isInternal} unsafe={c.isUnsafe}"
