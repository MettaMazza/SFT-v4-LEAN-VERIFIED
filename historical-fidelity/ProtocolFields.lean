import Lean.Data.Json
import SFT.EngineeringTranslation.VacuumRecurrenceProtocol
open Lean SFT.EngineeringTranslation.VacuumRecurrenceProtocol
open SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryWitnesses
def main : IO Unit := IO.println (Json.mkObj [
 ("protocol",toJson protocol),("upstream",toJson upstream),("required_states",toJson required_states),
 ("independent_ledgers",toJson independent_ledgers),("controls",toJson controls),
 ("stop_conditions",toJson stop_conditions),("acceptance",toJson acceptance),
 ("result_classes",toJson resultClasses),("outcome_status",toJson status)]).compress
