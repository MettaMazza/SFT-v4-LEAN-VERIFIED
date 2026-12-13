import SFT.Physics.CapabilityPrediction
import SFT.Physics.CapabilityValues
namespace SFT.Physics.CapabilityAdmission
open CapabilityPrediction CapabilityValues
set_option genInjectivity false in
structure Instruction where
  opcode : Opcode
  destination : String
  arguments : List String

theorem Instruction.mk.inj {x0 x1 x2 y0 y1 y2} (h : Instruction.mk x0 x1 x2 = Instruction.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Instruction.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Instruction.mk x0 x1 x2 = Instruction.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Instruction.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def instruction (op : Opcode) (dest : String) (args : List String) : Except String Instruction :=
  if producesValue op && !nonblank dest then
    .error "value-producing instruction requires a destination"
  else if args.isEmpty then
    .error "every instruction requires its exact argument trace"
  else .ok ⟨op, dest, args⟩

def isEmit : Opcode → Bool
 | .emit => true
 | .input | .emptyOne | .label | .count | .ratio | .word | .pair | .table | .lookup | .junction | .product | .quotient | .same | .assertSame => false

def terminal : List Instruction → Bool
 | [] => false
 | [i] => isEmit i.opcode
 | _ :: j :: rest => terminal (j :: rest)

set_option genInjectivity false in
structure Program where
  programId : String
  instructions : List Instruction

theorem Program.mk.inj {x0 x1 y0 y1} (h : Program.mk x0 x1 = Program.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Program.mk.inj_iff {x0 x1 y0 y1} : Program.mk x0 x1 = Program.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Program.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def program (id : String) (steps : List Instruction) : Except String Program :=
  if !nonblank id || steps.isEmpty then
    .error "a Fold program requires identity and positive instruction support"
  else if (steps.filter (fun i => isEmit i.opcode)).length != 1 || !terminal steps then
    .error "a Fold program must terminate with exactly one emit instruction"
  else .ok ⟨id, steps⟩

theorem instructionExact (op : Opcode) (dest : String) (args : List String)
    (d : (producesValue op && !nonblank dest) = false) (a : args.isEmpty = false) :
    instruction op dest args = .ok ⟨op,dest,args⟩ := by
  unfold instruction
  rw [d, a]
  rfl

theorem destinationRejected (op : Opcode) (dest : String) (args : List String)
    (d : (producesValue op && !nonblank dest) = true) :
    instruction op dest args = .error "value-producing instruction requires a destination" := by
  unfold instruction
  rw [d]
  rfl

theorem argumentsRejected (op : Opcode) (dest : String)
    (d : (producesValue op && !nonblank dest) = false) :
    instruction op dest [] = .error "every instruction requires its exact argument trace" := by
  unfold instruction
  rw [d]
  rfl

theorem programExact (id : String) (steps : List Instruction)
    (support : (!nonblank id || steps.isEmpty) = false)
    (emission : ((steps.filter (fun i => isEmit i.opcode)).length != 1 || !terminal steps) = false) :
    program id steps = .ok ⟨id,steps⟩ := by
  unfold program
  rw [support,emission]
  rfl
theorem supportRejected (id : String) (steps : List Instruction)
    (support : (!nonblank id || steps.isEmpty) = true) :
    program id steps = .error "a Fold program requires identity and positive instruction support" := by
  unfold program
  rw [support]
  rfl

theorem emissionRejected (id : String) (steps : List Instruction)
    (support : (!nonblank id || steps.isEmpty) = false)
    (emission : ((steps.filter (fun i => isEmit i.opcode)).length != 1 || !terminal steps) = true) :
    program id steps = .error "a Fold program must terminate with exactly one emit instruction" := by
  unfold program
  rw [support,emission]
  rfl

end SFT.Physics.CapabilityAdmission
