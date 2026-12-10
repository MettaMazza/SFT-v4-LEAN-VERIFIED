import SFT.Historical.Relations
open HistoricalRelations HistoricalSearch

def main : IO Unit := do
 let some half := part? 1 2 | unreachable!
 let some third := part? 1 3 | unreachable!
 let some relation := search #[half,half] | throw (IO.userError "missing homogeneous relation")
 unless relation.2 == 0 && relation.1 == #[-1,1] && exactRelation #[half,half] relation.1 relation.2 do
   throw (IO.userError "gravity relation differs")
 unless !exactRelation #[half,third] relation.1 relation.2 &&
        !exactRelation #[half,half] #[0,0] 0 && !exactRelation #[half] #[1,1] 1 &&
        nearest 2.5 == 2 && nearest (-3.5) == -4 do throw (IO.userError "relation controls failed")
 let some affine := search #[third] | throw (IO.userError "affine fallback failed")
 unless affine.2 != 0 && exactRelation #[third] affine.1 affine.2 do throw (IO.userError "affine residual")
 IO.println s!"Assigned halves give {relation}. Replacing one input by a third rejects that relation."
 IO.println s!"Single third gives affine relation {affine}."
