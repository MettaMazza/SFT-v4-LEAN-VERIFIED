import SFT.Chemistry.EchemPotentialAnalysis
namespace SFT.Chemistry.ElectrodePotentialAnalysis
open SFT.Host SFT.Host.Canonical SFT.Chemistry
def claimId : String := "SFT-CHEM-ELECTRODE-POTENTIAL-CHEMICAL-RELATION-002"
def sourcePrefix := EchemPotentialAnalysis.sourcePrefix
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) :=
 EchemPotentialAnalysis.resolvedAnalysis claimId recorded analysis omitLast
def exactAnalysis (analysis : Value) (files : List NuclideCarrierAnalysis.Snapshot) (rawPages : List String) (omitLast : Bool := false) :=
 EchemPotentialAnalysis.exactAnalysis claimId analysis files rawPages omitLast
end SFT.Chemistry.ElectrodePotentialAnalysis
