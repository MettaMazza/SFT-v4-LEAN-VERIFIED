import SFT.Chemistry.EchemPotentialAnalysis
namespace SFT.Chemistry.CellPotentialCompositionAnalysis
open SFT.Host SFT.Host.Canonical SFT.Chemistry
def claimId : String := "SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003"
def sourcePrefix := EchemPotentialAnalysis.sourcePrefix
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) :=
 EchemPotentialAnalysis.resolvedAnalysis claimId recorded analysis omitLast
def exactAnalysis (analysis : Value) (files : List NuclideCarrierAnalysis.Snapshot) (rawPages : List String) (omitLast : Bool := false) :=
 EchemPotentialAnalysis.exactAnalysis claimId analysis files rawPages omitLast
end SFT.Chemistry.CellPotentialCompositionAnalysis
