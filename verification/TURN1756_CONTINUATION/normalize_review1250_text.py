"""Editorial-only normalization for the cumulative1250review; no Lean/source changes."""
import re

def normalize(text):
 text=text.replace(r'\text{__}',r'\text{\_\_}')
 marker='1504. Periodicity and transient distinction\n'
 if marker not in text:return text
 if marker in text:
  start=text.index(marker)
  # The four-application detour already occupies1504–1548. Retain it and shift
  # only the subsequently appended scientific sections to1549–1652.
  tail=text[start:]
  tail=re.sub(r'(?m)^(15\d\d|160[0-7])(?=\.(?:\d+\.)? )',lambda m:str(int(m[0])+45),tail)
  text=text[:start]+tail
 review='Independent verification-boundary review and reproducible hardening\n'
 if review in text:
  begin=text.index(review);nexthead=re.search(r'(?m)^\d+\. ',text[begin+len(review):])
  end=begin+len(review)+nexthead.start() if nexthead else len(text)
  block=text[begin:end].strip();text=text[:begin]+text[end:]
  maximum=max(int(x)for x in re.findall(r'(?m)^(\d+)\. ',text))
  text=text.rstrip()+'\n\n'+str(maximum+1)+'. '+block+'\n'
 # Put source/verification/timeline references beside each part of the newly
 # added astronomy and social derivations, retaining their original equations.
 headings=list(re.finditer(r'(?m)^(\d+)\. ([^\n]+)$',text))
 for i in range(len(headings)-1,-1,-1):
  h=headings[i];end=headings[i+1].start()if i+1<len(headings)else len(text);body=text[h.start():end]
  if int(h[1])<1549 or int(h[1])>1652 or h[2].startswith('Independent verification-boundary review'):continue
  native=re.search(r'Native references: SFT/(AstronomyCosmology|SocialCollectiveSystems)/StructuralModel\.lean, (?:SFT/\1/)?Source\.lean, (\w+)\.lean',body)
  turn=re.search(r'Chronological reference: TIMELINE\.txt TURN(\d+)',body)
  if not native or not turn:raise ValueError('Missing editorial source anchor: '+h[0])
  namespace,module=native.groups();branch='astronomy_cosmology'if namespace=='AstronomyCosmology'else 'social_collective_systems';n=turn[1]
  first=f'Original derivation: sft/{branch}/obligations.py and sft/{branch}/structural_model.py, with the family binding in sft/{branch}/generated_law.py. Native proofs: SFT/{namespace}/StructuralModel.lean and SFT/{namespace}/{module}.lean. Chronology: TIMELINE.txt TURN{n}.\n\n'
  second=f'Original grammar and controls: sft/{branch}/generated_law.py. Native verification: SFT/{namespace}/{module}Grammar.lean and SFT/{namespace}/{module}Evidence.lean. Chronology: TIMELINE.txt TURN{n}.\n\n'
  body=body.replace(h[1]+'.1. Complete grammar',first+h[1]+'.1. Complete grammar',1)
  controls=r"""The four original executable control predicates can be written explicitly. Let \(I\) be the candidate identifier, \(H\) the canonical source identity, \(s\) the registered source hash, and \(X\) the original exclusion list. Then
\[
 b_{\mathrm{false}}=[I(c^+_{\mathrm{carrier}\mapsto-})\ne I(c^+)],
 \qquad b_{\mathrm{source}}=[H(\{\mathrm{changed}:s\})\ne s],
\]
\[
 b_{\mathrm{artifact}}=[|\{c\in\mathcal C:A(c)\}|=1],
 \qquad b_{\mathrm{boundary}}=[X\ne[\,]].
\]
The complete candidate enumeration above supplies the artifact cardinality. The boundary control retains and tests the original exclusion record. The independent validator additionally exercises an omitted candidate, an added survivor and a failed control, as described with the measurement below.

"""
  body=body.replace(h[1]+'.2. Source assembly',controls+second+h[1]+'.2. Source assembly',1)
  body=body.replace('Writing these as c_i^- and c_i^+, with required property p_i,',r'Writing these as \(c_i^-\) and \(c_i^+\), with required property \(p_i\),')
  for name in [module,module+'Grammar',module+'Evidence',module+'Experiment',module+'Validation']:
   body=re.sub(r'(?<![/\w])'+re.escape(name)+r'\.lean',f'SFT/{namespace}/{name}.lean',body)
  body=body.replace(f'SFT/{namespace}/StructuralModel.lean, Source.lean,',f'SFT/{namespace}/StructuralModel.lean, SFT/{namespace}/Source.lean,')
  text=text[:h.start()]+body+text[end:]
 return text
