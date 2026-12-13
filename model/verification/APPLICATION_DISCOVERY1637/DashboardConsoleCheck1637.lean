import SFT.Applications.Discovery.MaxDashboardConsole
open SFT.Applications.Discovery
open SFT.Applications.Discovery.MaxDashboardConsole
def main : IO Unit := do
 let claims ← PhysicsRegistry.physicsClaims
 predictions claims "work/dashboard_reports1637"
 falsificationRegister claims "work/dashboard_reports1637"
