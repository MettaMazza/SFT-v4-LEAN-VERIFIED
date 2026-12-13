import SFT.Historical.RecurrenceRecords
import Lean.Data.Json
open HistoricalVacuum HistoricalVacuum.Records SFT.Foundation.ExactPartCarrier Lean

def fraction (p : Part) : Json := toJson [p.numerator,p.denominator]
def pair (w : Part × Part) : Json := Json.arr #[fraction w.1,fraction w.2]
def main (args : List String) : IO Unit := do
 let [arg] := args | throw (IO.userError "supply one positive integer cycle count")
 let some n := arg.toInt? | throw (IO.userError countError)
 let s ← IO.ofExcept (repetition (.integer n))
 let w ← IO.ofExcept work
 let b ← IO.ofExcept boundaryRecord
 unless s.work_pairs.length==s.cycle_count && s.all_pairs_exact &&
    sixthCount s.work_pairs == some (2*s.cycle_count) && b.cyclic_subsystem_restored &&
    !b.global_state_restored do throw (IO.userError "inconsistent cycle boundary")
 IO.println (Json.mkObj [
  ("recurrence_work_cycle",Json.mkObj [
   ("source",toJson w.source),("initial_vacuum",fraction w.initial_vacuum),
   ("outward_retained_vacuum",fraction w.outward_retained_vacuum),
   ("first_work",fraction w.first_work),("recurrent_vacuum",fraction w.recurrent_vacuum),
   ("second_work",fraction w.second_work),("final_vacuum",fraction w.final_vacuum),
   ("work_outputs",pair w.work_outputs),("combined_work",fraction w.combined_work),
   ("vacuum_restored",toJson w.vacuum_restored)]),
  ("finite_repetition",Json.mkObj [
   ("cycle_count",toJson s.cycle_count),("work_pairs",toJson (s.work_pairs.map pair)),
   ("final_vacuum",fraction s.final_vacuum),("all_pairs_exact",toJson s.all_pairs_exact)]),
  ("complete_boundary_record",Json.mkObj [
   ("source",toJson b.source),("cyclic_subsystem",toJson b.cyclic_subsystem),
   ("output_boundary",toJson b.output_boundary),("controller_initial",toJson b.controller_initial),
   ("controller_final",toJson b.controller_final),("vacuum_initial",fraction b.vacuum_initial),
   ("vacuum_final",fraction b.vacuum_final),("work_outputs",pair b.work_outputs),
   ("audit_output",toJson b.audit_output),("cyclic_subsystem_restored",toJson b.cyclic_subsystem_restored),
   ("global_state_restored",toJson b.global_state_restored)])]).pretty
