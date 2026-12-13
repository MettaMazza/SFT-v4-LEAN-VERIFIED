import SFT.Host.Utf8Append

namespace SFT.Host.IntegerText

def render : Int → String
  | .ofNat n => n.repr
  | .negSucc n => Utf8Append.append "-" n.succ.repr

scoped instance : ToString Int := ⟨render⟩

end SFT.Host.IntegerText
