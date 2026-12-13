from pathlib import Path
import unicodedata as u,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
decomp=[];comb=[];pairs=[]
for n in range(0x110000):
 if 0xD800<=n<=0xDFFF:continue
 c=chr(n);d=u.normalize('NFKD',c)
 if d!=c and not 0xAC00<=n<0xD7A4:decomp.append((n,[ord(x)for x in d]))
 k=u.combining(c)
 if k:comb.append((n,k))
 ds=u.decomposition(c)
 if ds and not ds.startswith('<'):
  nums=[int(x,16)for x in ds.split()]
  if len(nums)==2 and u.normalize('NFC',''.join(chr(x)for x in nums))==c:pairs.append((nums[0],nums[1],n))
s='import SFT.Chemistry.HtmlUnescapeLinear\nimport SFT.Chemistry.SourceText\nnamespace SFT.Chemistry.SmithiumSourceText\nopen SFT.Host\nset_option maxRecDepth 100000\nset_option maxHeartbeats 100000000\n'
s+='def decompositionTable : List (Nat × List Nat) := ['+','.join('('+str(n)+','+str(ds).replace(' ','')+')'for n,ds in decomp)+']\n'
s+='def combiningTable : List (Nat × Nat) := ['+','.join('('+str(n)+','+str(k)+')'for n,k in comb)+']\n'
s+='def compositionTable : List (Nat × Nat × Nat) := ['+','.join('('+str(a)+','+str(b)+','+str(c)+')'for a,b,c in pairs)+']\n'
s+='''def combining (n : Nat) : Nat :=
 if n < 768 then 0 else match combiningTable.find? (fun p => p.1 == n) with
 | some p => p.2
 | none => 0
def decompose (n : Nat) : List Nat :=
 if n < 128 then [n]
 else if 44032 ≤ n && n < 55204 then
  let i := n-44032
  let base := [4352+i/588,4449+(i%588)/28]
  if i%28 == 0 then base else base++[4519+i%28]
 else match decompositionTable.find? (fun p => p.1 == n) with
 | some p => p.2
 | none => [n]
def insertMark (n : Nat) : List Nat → List Nat
 | [] => [n]
 | m::ms => if combining n != 0 && combining m > combining n then m::insertMark n ms else n::m::ms
def reorder (xs : List Nat) : List Nat := (xs.foldl (fun acc n => insertMark n acc) []).reverse
def composePair (a b : Nat) : Option Nat :=
 if 4352 ≤ a && a < 4371 && 4449 ≤ b && b < 4470 then some (44032+(a-4352)*588+(b-4449)*28)
 else if 44032 ≤ a && a < 55204 && (a-44032)%28 == 0 && 4520 ≤ b && b < 4547 then some (a+b-4519)
 else match compositionTable.find? (fun p => p.1 == a && p.2.1 == b) with
 | some p => some p.2.2
 | none => none
def composeAux : Nat → Nat → List Nat → Nat → List Nat → List Nat
 | 0,starter,marks,_,rest => starter::(marks.reverse++rest)
 | _+1,starter,marks,_,[] => starter::marks.reverse
 | fuel+1,starter,marks,last,n::rest =>
  let cls := combining n
  match composePair starter n with
  | some composed =>
   if last == 0 || last < cls then composeAux fuel composed marks last rest
   else if cls == 0 then starter::(marks.reverse++composeAux fuel n [] cls rest)
   else composeAux fuel starter (n::marks) cls rest
  | none =>
   if cls == 0 then starter::(marks.reverse++composeAux fuel n [] cls rest)
   else composeAux fuel starter (n::marks) cls rest
def nfkc (s : String) : String :=
 let chars := reorder ((Text.chars s).flatMap (fun c => decompose c.toNat))
 let result := match chars with
 | [] => []
 | c::cs => composeAux cs.length c [] (combining c) cs
 String.ofList (result.map Char.ofNat)
-- Exact <[^>]+> replacement: an empty <> is not matched; an unmatched < is retained.
def stripTagsAux : Nat → List Char → List Char
 | 0,cs => cs
 | _+1,[] => []
 | fuel+1,c::cs =>
  if c.toNat == 60 then
   let inside := cs.takeWhile (fun d => d.toNat != 62)
   if !inside.isEmpty && inside.length < cs.length then
    ' ' :: stripTagsAux fuel (cs.drop (inside.length+1))
   else c::stripTagsAux fuel cs
  else c::stripTagsAux fuel cs
def stripTagsChars (cs : List Char) : List Char := stripTagsAux (cs.length+1) cs

def replacements (c : Char) : List Char :=
 match c.toNat with
 | 8805 => ['>','=']
 | 945 => ['a','l','p','h','a']
 | 916 => ['D','e','l','t','a']
 | 177 => ['+','/','-']
 | 8722 | 8211 | 8212 => ['-']
 | _ => [c]
def normalize (s : String) : String :=
 let stripped := String.ofList (stripTagsChars (Text.chars s))
 let decoded := HtmlUnescapeLinear.unescape stripped
 let replaced := String.ofList ((Text.chars decoded).flatMap replacements)
 HtmlUnescapeLinear.normalizeSpace (nfkc replaced)
theorem emptyNormalized : normalize "" = "" := rfl
theorem sevenReplacements : String.ofList ((Text.chars "≥αΔ±−–—").flatMap replacements) = ">=alphaDelta+/----" := rfl
end SFT.Chemistry.SmithiumSourceText
'''
(r/'SmithiumSourceText.lean').write_text(s)
(w/'smithium2119_unicode_tables.json').write_text(json.dumps(dict(unicode_version=u.unidata_version,decompositions=len(decomp),combining_classes=len(comb),compositions=len(pairs),source='Host unicodedata tables matching original runtime; algorithm performs NFKD decomposition, canonical ordering, canonical composition and algorithmic Hangul'),indent=2)+'\n')
s=(w/'build_smithium2119.py').read_text().replace("['SmithiumFamilyObservation']","['SmithiumSourceText']");(w/'build_smithium2119_text.py').write_text(s)
print('Prepared complete Unicode tables',u.unidata_version,len(decomp),len(comb),len(pairs))
