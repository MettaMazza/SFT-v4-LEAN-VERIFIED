import SFT.Host.DecimalText
import SFT.Host.Utf8Append
import SFT.MathematicsTranslation.DataRecordsReconstruction
namespace SFT.MathematicsTranslation.DataRecordsRoundTrip
open SFT.Host.Canonical
set_option backward.match.sparseCases false
private def separated (sep : String) : List String → String
  | [] => ""
  | first :: rest => rest.foldl (fun acc x =>
      SFT.Host.Utf8Append.append (SFT.Host.Utf8Append.append acc sep) x) first
-- The validator's fixed package contains arrays, ASCII label strings, decimal
-- naturals and null. Whitespace is retained by dumps and skipped by loads.
mutual
 def dumps : Value → String
  | .array xs => SFT.Host.Utf8Append.append (SFT.Host.Utf8Append.append "[" (separated ", " (dumpList xs))) "]"
  | v => render v
 def dumpList : List Value → List String
  | [] => []
  | x::xs => dumps x :: dumpList xs
end
def package := DataRecordsReconstruction.simplePackage
def witness := (loads (dumps package)).any fun parsed =>
 DataRecordsReconstruction.digest package == DataRecordsReconstruction.digest parsed
end SFT.MathematicsTranslation.DataRecordsRoundTrip
