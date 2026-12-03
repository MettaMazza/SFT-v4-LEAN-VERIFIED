import SFT.Chemistry.NuclideCarrierSurface
namespace SFT.Chemistry.NMRSourceLoops
open SFT.Host
abbrev V := Canonical.Value

def splitLines (text : String) : List String :=
 let state := (Text.chars text).foldl (fun (s : List String × List Char × Bool) c =>
  if s.2.2 && c.toNat == 10 then (s.1,s.2.1,false)
  else if NuclideCarrierSurface.lineBreak c then
   (String.ofList s.2.1.reverse :: s.1,[],c.toNat == 13)
  else (s.1,c::s.2.1,false)) ([],[],false)
 if state.2.1.isEmpty then state.1.reverse else (String.ofList state.2.1.reverse::state.1).reverse

def stripped (s : String) : String := String.ofList (NuclideCarrierSurface.trimLine (Text.chars s))
def starts (s tagPrefix : String) : Bool := (Text.chars tagPrefix).isPrefixOf (Text.chars s)
def words (s : String) : List String :=
 let state := (Text.chars s).foldl (fun (s : List String × List Char) c =>
  if SourceText.whitespace c then
   if s.2.isEmpty then s else (String.ofList s.2.reverse::s.1,[])
  else (s.1,c::s.2)) ([],[])
 if state.2.isEmpty then state.1.reverse else (String.ofList state.2.reverse::state.1).reverse

def setField (fields : List (String × V)) (key : String) (value : V) : List (String × V) :=
 if fields.any (fun x=>Text.equal x.1 key) then fields.map (fun x=>if Text.equal x.1 key then (key,value) else x)
 else fields ++ [(key,value)]

inductive Phase where | scan | tags | values
structure State where
 phase : Phase := .scan
 saveframe : String := "global"
 tags : List String := []
 valuesReversed : List String := []
 rows : List V := []

def finish (filename tagPrefix : String) (s : State) : Except String State := do
 let retained := !s.tags.isEmpty && starts (s.tags.headD "") tagPrefix
 if !retained then return {s with phase := .scan,tags := [],valuesReversed := []}
 let values := s.valuesReversed.reverse
 if s.tags.isEmpty || values.length % s.tags.length != 0 then
  throw (Text.intercalate "" ["independent loop reconstruction failed: ",filename,":",tagPrefix])
 let rows : List V := (List.range (values.length / s.tags.length)).map fun i =>
  let pairs := s.tags.zip ((values.drop (i*s.tags.length)).take s.tags.length)
  let fields := pairs.foldl (fun fs (tag,value)=>setField fs tag (.text value)) []
  .object [("saveframe",.text s.saveframe),("raw",.object fields)]
 pure {s with phase := .scan,tags := [],valuesReversed := [],rows := s.rows ++ rows}

def valueLine (filename tagPrefix line : String) (s : State) : Except String State := do
 if Text.equal line "stop_" then finish filename tagPrefix s
 else if !s.tags.isEmpty && starts (s.tags.headD "") tagPrefix && !line.isEmpty && !starts line "#" then
  pure {s with phase := .values,valuesReversed := (words line).reverse ++ s.valuesReversed}
 else pure {s with phase := .values}

def step (filename tagPrefix : String) (s : State) (raw : String) : Except String State := do
 let line := stripped raw
 match s.phase with
 | .scan =>
  if starts line "save_" then pure {s with saveframe := if Text.equal line "save_" then "global" else String.ofList ((Text.chars line).drop 5)}
  else if Text.equal line "loop_" then pure {s with phase := .tags,tags := [],valuesReversed := []}
  else pure s
 | .tags =>
  if starts line "_" then pure {s with tags := s.tags ++ [(words line).headD ""]}
  else valueLine filename tagPrefix line s
 | .values => valueLine filename tagPrefix line s

def independentlyReadLoop (filename tagPrefix text : String) : Except String (List V) := do
 let state ← (splitLines text).foldlM (step filename tagPrefix) ({} : State)
 let final ← match state.phase with
  | .scan => pure state
  | .tags => finish filename tagPrefix state
  | .values => finish filename tagPrefix state
 pure final.rows
end SFT.Chemistry.NMRSourceLoops
