import verification.EnvironmentAudit
import SFT.Chemistry.PericyclicWitnesses
run_cmd do
 let report ← auditModuleDeclarations #[`SFT.Chemistry.Pericyclic, `SFT.Chemistry.PericyclicWitnesses]
 IO.FS.writeFile "work/pericyclic1940_environment_inventory.json" report.compress
