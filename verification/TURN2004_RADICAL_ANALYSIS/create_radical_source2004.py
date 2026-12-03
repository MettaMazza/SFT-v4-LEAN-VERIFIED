import ast,pathlib,json
w=pathlib.Path('work/turn1064_recovery/SFT/Chemistry');t=ast.parse(pathlib.Path('work/pinned_radical2002/radical_reaction_network_batch_v1.py').read_text());a=next(ast.literal_eval(n.value) for n in t.body if isinstance(n,ast.Assign) and any(getattr(x,'id','')=='AUTHORITIES' for x in n.targets));s=(w/'PericyclicSource.lean').read_text();s=s.replace('PericyclicSource','RadicalNetworkSource').replace('ORG-012','ORG-013').replace('sha256:8c0734c27d86bf7dad75a3fa4399742dbb09566c6d6e828faa59abeea636c8d2','sha256:7b0568465f6f9762dea5fb4638d89635a6411dd2eafb2b17d4a9dd5af38d2d4a').replace('official_oa_archive_downloaded_or_opened_before_this_seal','official_oa_record_archive_or_members_opened_before_this_seal');start=s.index('def authorities');end=s.index('def authority ',start);s=s[:start]+'def authorities : List (String × String) := ['+','.join('('+json.dumps(p)+','+json.dumps(h)+')' for p,h in a)+']\n'+s[end:];start=s.index(' let rows ←');s=s[:start]+''' let tables ← field input.analysisDocument "tables_in_source_order" >>= array
 let counts ← tables.mapM fun row => field row "row_count"
 if !equal (.array counts) (.array [.integer 47,.integer 12,.integer 4,.integer 4]) then
  throw "ORG-013 complete table boundary changed"
 pure ()
end SFT.Chemistry.RadicalNetworkSource
''';(w/'RadicalNetworkSource.lean').write_text(s)
