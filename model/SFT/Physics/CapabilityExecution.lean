import SFT.Physics.CapabilityLiterals
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.CapabilityExecution
open CapabilityPrediction CapabilityValues CapabilityAdmission CapabilityOperations

set_option genInjectivity false in
structure TraceRow where
  position : PositiveCount
  opcode : Opcode
  argumentHashes : List String
  outputHash : String

theorem TraceRow.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : TraceRow.mk x0 x1 x2 x3 = TraceRow.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem TraceRow.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : TraceRow.mk x0 x1 x2 x3 = TraceRow.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact TraceRow.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure State where
  registers : List (String × Value)
  emitted : Value
  trace : List TraceRow

theorem State.mk.inj {x0 x1 x2 y0 y1 y2} (h : State.mk x0 x1 x2 = State.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem State.mk.inj_iff {x0 x1 x2 y0 y1 y2} : State.mk x0 x1 x2 = State.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def initial : State := ⟨[],emptyOne,[]⟩

def traceRow (position : PositiveCount) (op : Opcode) (args : List Value) (output : Value) : TraceRow :=
  ⟨position,op,args.map identity,identity output⟩

def occupied (held : List (String × Value)) (name : String) : Bool :=
  held.any (fun p => p.1 == name)

def commit (s : State) (i : Instruction) (position : PositiveCount)
    (output : Value) (args : List Value) : Except String State :=
  let row := traceRow position i.opcode args output
  match i.opcode with
  | .emit => .ok ⟨s.registers,output,s.trace ++ [row]⟩
  | .assertSame => .ok ⟨s.registers,s.emitted,s.trace ++ [row]⟩
  | .input | .emptyOne | .label | .count | .ratio | .word | .pair | .table | .lookup | .junction | .product | .quotient | .same =>
    if occupied s.registers i.destination then .error "a Fold register may be held exactly once"
    else .ok ⟨s.registers ++ [(i.destination,output)],s.emitted,s.trace ++ [row]⟩

theorem emissionPreservesRegisters (s : State) (dest : String) (names : List String)
    (position : PositiveCount) (output : Value) (args : List Value) :
    commit s ⟨.emit,dest,names⟩ position output args =
      .ok ⟨s.registers,output,s.trace ++ [traceRow position .emit args output]⟩ := rfl

theorem assertionPreservesState (s : State) (dest : String) (names : List String)
    (position : PositiveCount) (output : Value) (args : List Value) :
    commit s ⟨.assertSame,dest,names⟩ position output args =
      .ok ⟨s.registers,s.emitted,s.trace ++ [traceRow position .assertSame args output]⟩ := rfl

theorem duplicateRejected (s : State) (i : Instruction) (position : PositiveCount)
    (output : Value) (args : List Value) (producing : producesValue i.opcode = true)
    (held : occupied s.registers i.destination = true) :
    commit s i position output args = .error "a Fold register may be held exactly once" := by
  cases i with
  | mk op dest names =>
    cases op <;> first
    | (unfold commit; rw [held]; rfl)
    | cases producing

theorem newRegisterHeld (s : State) (i : Instruction) (position : PositiveCount)
    (output : Value) (args : List Value) (producing : producesValue i.opcode = true)
    (fresh : occupied s.registers i.destination = false) :
    commit s i position output args =
      .ok ⟨s.registers ++ [(i.destination,output)],s.emitted,
        s.trace ++ [traceRow position i.opcode args output]⟩ := by
  cases i with
  | mk op dest names =>
    cases op <;> first
    | (unfold commit; rw [fresh]; rfl)
    | cases producing
def canonicalInstruction (i : Instruction) : SFT.Host.Canonical.Value :=
  .object [("opcode",.text (opcodeName i.opcode)),("destination",.text i.destination),
    ("arguments",.array (i.arguments.map SFT.Host.Canonical.Value.text))]

def canonicalProgram (p : Program) : SFT.Host.Canonical.Value :=
  .object [("program_id",.text p.programId),("instructions",.array (p.instructions.map canonicalInstruction))]

def canonicalTraceRow (r : TraceRow) : SFT.Host.Canonical.Value :=
  .object [("position",.object [("value",.integer (.ofNat r.position.value))]),
    ("opcode",.text (opcodeName r.opcode)),
    ("argument_hashes",.array (r.argumentHashes.map SFT.Host.Canonical.Value.text)),
    ("output_hash",.text r.outputHash)]

def canonicalTrace (rows : List TraceRow) : SFT.Host.Canonical.Value :=
  .array (rows.map canonicalTraceRow)

def insertInput (entry : String × Value) : List (String × Value) → List (String × Value)
 | [] => [entry]
 | p::rest => if SFT.Host.Text.le entry.1 p.1 then entry::p::rest else p::insertInput entry rest

def sortedInputs : List (String × Value) → List (String × Value)
 | [] => []
 | p::rest => insertInput p (sortedInputs rest)

def canonicalInputs (inputs : List (String × Value)) : SFT.Host.Canonical.Value :=
  .array ((sortedInputs inputs).map (fun p => .array [.text p.1,canonical p.2]))

def dispatch (i : Instruction) (inputs held : List (String × Value)) : Except String (Value × List Value) :=
  match i.opcode with
  | .input => CapabilityLiterals.input inputs i.arguments
  | .emptyOne => CapabilityLiterals.emptyLiteral i.arguments
  | .label => CapabilityLiterals.labelLiteral i.arguments
  | .count => CapabilityLiterals.countLiteral i.arguments
  | .ratio => CapabilityLiterals.ratioLiteral i.arguments
  | .word | .pair | .table | .lookup | .junction | .product | .quotient | .same | .assertSame | .emit => do
    let values ← resolve held i.arguments
    let output ← resolved i.opcode values
    pure (output,values)

def run (inputs : List (String × Value)) (s : State) (position : Nat) : List Instruction → Except String State
 | [] => .ok s
 | i::rest => do
   let (output,args) ← dispatch i inputs s.registers
   let next ← commit s i ⟨position+1,Nat.zero_lt_succ position⟩ output args
   run inputs next (position+1) rest

set_option genInjectivity false in
structure Execution where
  programId : String
  programHash : String
  inputManifestHash : String
  output : Value
  outputHash : String
  trace : List TraceRow
  traceHash : String
  completed : Bool

theorem Execution.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Execution.mk x0 x1 x2 x3 x4 x5 x6 x7 = Execution.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Execution.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Execution.mk x0 x1 x2 x3 x4 x5 x6 x7 = Execution.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Execution.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def execute (p : Program) (inputs : List (String × Value)) : Except String Execution := do
  if inputs.isEmpty then .error "official prediction requires a registered positive input manifest"
  else if !(inputs.all (fun x => nonblank x.1)) then .error "registered input identity is missing"
  else
    let s ← run inputs initial 0 p.instructions
    pure ⟨p.programId,SFT.Host.Canonical.identity (canonicalProgram p),
      SFT.Host.Canonical.identity (canonicalInputs inputs),s.emitted,identity s.emitted,
      s.trace,SFT.Host.Canonical.identity (canonicalTrace s.trace),true⟩

theorem runEmpty (inputs : List (String × Value)) (s : State) (position : Nat) :
    run inputs s position [] = .ok s := rfl

theorem commitTrace (s result : State) (i : Instruction) (position : PositiveCount)
    (output : Value) (args : List Value)
    (accepted : commit s i position output args = .ok result) :
    result.trace = s.trace ++ [traceRow position i.opcode args output] := by
  cases held : occupied s.registers i.destination <;>
    cases i with
    | mk op dest names =>
      cases op <;> unfold commit at accepted <;>
        (try rw [held] at accepted) <;> cases accepted <;> rfl

theorem runTraceLength (inputs : List (String × Value)) (steps : List Instruction)
    (s result : State) (position : Nat) (accepted : run inputs s position steps = .ok result) :
    result.trace.length = s.trace.length + steps.length := by
  induction steps generalizing s position with
  | nil => cases accepted; exact (Nat.add_zero _).symm
  | cons i rest ih =>
    cases hd : dispatch i inputs s.registers with
    | error e =>
      rw [run,hd] at accepted
      cases accepted
    | ok pair =>
      rcases pair with ⟨output,args⟩
      cases hc : commit s i ⟨position+1,Nat.zero_lt_succ position⟩ output args with
      | error e =>
        rw [run,hd] at accepted
        dsimp only [Bind.bind,Except.bind] at accepted
        rw [hc] at accepted
        cases accepted
      | ok next =>
        rw [run,hd] at accepted
        dsimp only [Bind.bind,Except.bind] at accepted
        rw [hc] at accepted
        have tail := ih next (position+1) accepted
        have trace := commitTrace s next i ⟨position+1,Nat.zero_lt_succ position⟩ output args hc
        rw [tail,trace,SFT.Foundation.CommonRefinement.appendLength]
        simp only [List.length_cons,List.length_nil]
        rw [Nat.add_assoc, Nat.add_comm 1 rest.length]

end SFT.Physics.CapabilityExecution
