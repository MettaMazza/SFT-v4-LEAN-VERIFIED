from pathlib import Path
import itertools,re
p=Path('work/turn1064_recovery/SFT/Computation/ConventionalTranslationGrammar.lean');s=p.read_text();a=s.index('set_option maxHeartbeats 20000000 in\ntheorem sourceDecisionMatchesCriteria');b=s.index('set_option maxHeartbeats 10000000 in\ntheorem uniqueCriteriaSurvivor',a)
fields=['domain','encoding','answer','trace','certificate','resource','successor','conclusion'];types=[f.capitalize()for f in fields];blocks=[]
for bits in itertools.product([0,1],repeat=4):
 name='sourceDecisionBlock'+''.join(map(str,bits));vals=['.admitted'if x else'.rejected'for x in bits]+fields[4:];candidate='⟨'+','.join(vals)+'⟩'
 blocks.append('theorem '+name+' '+' '.join('('+f+' : '+t+')'for f,t in zip(fields[4:],types[4:]))+' :\n survives '+candidate+' = criteriaDecision '+candidate+' := by\n '+' <;> '.join('cases '+f for f in fields[4:])+' <;> rfl\n')
main='theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by\n cases c with\n | mk '+' '.join(fields)+' =>\n  '+' <;> '.join('cases '+f for f in fields[:4])+'\n'
for bits in itertools.product([0,1],repeat=4):main+='  · exact sourceDecisionBlock'+''.join(map(str,bits))+' '+' '.join(fields[4:])+'\n'
s=s[:a]+'\n'.join(blocks)+'\n'+main+'\n'+s[b:]
# Keep the full256 constructor enumeration for unique criteria, with each original
# literal field comparison reduced by its own two-constructor equation.
pos=s.index('set_option maxHeartbeats 10000000 in\ntheorem uniqueCriteriaSurvivor');eqs=[]
for f,t in zip(fields,types):
 m=re.search(r'SFT.Host.Text.equal \('+f+r'Name c\.'+f+r'\) ("[^"]+")',s);assert m
 eqs.append('theorem '+f+'Criterion (value : '+t+') : SFT.Host.Text.equal ('+f+'Name value) '+m[1]+' = (match value with | .rejected => false | .admitted => true) := by\n cases value <;> rfl\n')
s=s[:pos]+'\n'.join(eqs)+'\n'+s[pos:]
a=s.index('theorem uniqueCriteriaSurvivor');b=s.index('theorem uniqueSurvivor',a);part=s[a:b];part=part.replace('  cases c with','  unfold criteriaDecision\n  rw ['+', '.join(f+'Criterion'for f in fields)+']\n  cases c with');s=s[:a]+part+s[b:];p.write_text(s)

# Preserve the actual last axis and the existing full constructor proof budget.
s=p.read_text().replace("memMap _ addition _ haddition", "memMap _ "+fields[-1]+" _ h"+fields[-1])
s=s.replace("namespace SFT.Computation.ConventionalTranslationGrammar", "namespace SFT.Computation.ConventionalTranslationGrammar\nset_option maxHeartbeats 100000000\nset_option maxRecDepth 30000")
p.write_text(s)
