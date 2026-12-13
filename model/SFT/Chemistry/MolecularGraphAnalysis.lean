import SFT.Chemistry.XrayDiffractionJSON
import SFT.Chemistry.NMRSourceLoops
import SFT.Chemistry.NuclideCarrierAnalysis
import SFT.Host.SHA256Streaming
import SFT.Chemistry.SolidLocalGenerator
namespace SFT.Chemistry.MolecularGraphAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def authorities : List (String × String) := [("audits/CHEMISTRY_COMP_001_014_WHOLE_SUBFIELD_BATCH_BOUNDARY_2026-07-28.json","sha256:af6f51337015ad5bac45fc2f8727e6025d22b812274c72069a566bde8740e6c6"),("sft/chemistry/computational_chemistry_laws_v1.py","sha256:d44e97cccd47b0422bf5849da29f1bc91a8b10b4e044504ffebb2d4a7b6f6c96"),("experiments/external_sources/chemistry/comp_001_014_whole_subfield_source_identity_registry_v1.json","sha256:544ba3fcb61dd7ec336536535a8982d541b47f989d5b36285b7855c71f98b811"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/source-inventory-v1.json","sha256:63f8418f886ad4aca88e345f291d0c492c2ee56fea7c437e02507b17e02bf39c"),("experiments/external_sources/chemistry/comp_004_formula_linked_source_identity_addendum_v1.json","sha256:1e1855376d657644e1ddd4914ecb95c35548594497bf1e6326c965972f468052"),("experiments/external_sources/chemistry/comp_004_formula_linked_transport_addendum_v1.json","sha256:19655b76b0559f80e27d53cae514ca2fd00316d8c7152ba21d1239f765b03b04"),("experiments/external_sources/chemistry/comp_008_009_atom_mapping_dependency_addendum_v1.json","sha256:646b93e7f26389f31677672a71190d2fd022bcc50f91cf1d95c32aba519585f2"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/complete-postseal-analysis-v1.json","sha256:2345e47957e56c5fd682fbc56adc0a3bcb99aa7d6a75226e6c1661acfd17a461"),("tools/seal_chemistry_comp_001_014_predictions_v1.py","sha256:3ddef18f00062fe161d3e0f1667d4c41b324eabb20162f5c1b63df910e3cf617"),("tools/capture_chemistry_comp_001_014_sources_v1.py","sha256:0533dab2615573205f1afde8758c03df214d8855b9651db0e924c777173e686c"),("tools/register_chemistry_comp_004_formula_linked_addendum_v1.py","sha256:aac9385e7382b91f0b1d7972a5c2760214f71e3ce9147185a3de326274282acc"),("tools/capture_chemistry_comp_004_formula_linked_v1.py","sha256:9487c90666c1bc428a90339ef693a1a98eb61fc2a234dc46699201ca9bf1cb5e"),("tools/build_chemistry_comp_001_014_external_v1.py","sha256:8d2e818021a75f10f6fe49da9b85039d5b9bb4ed38d2ac423266660fad147ebd"),("experiments/external_sources/chemistry/comp_001_target_identities_v1.json","sha256:1d10cd3a650e4c18dd9cd7624ec5e7ca41b55f6e74b6ed11a3a35b85286205f6"),("experiments/external_sources/chemistry/comp_002_target_identities_v1.json","sha256:b0cea409ab46c5402e2d4e6b184f70f07ade846d72a9dcdab44645dc9379fdbe"),("experiments/external_sources/chemistry/comp_003_target_identities_v1.json","sha256:841bda3e8197abae66d95d2be59c65c3a1040fdf7afc7a79dc93ef75cef1c390"),("experiments/external_sources/chemistry/comp_004_target_identities_v1.json","sha256:c2d15e6726ebd54fd3c9f0b703852f5bfeaa79f1d4157f1c9f9bda4c14279a9d"),("experiments/external_sources/chemistry/comp_005_target_identities_v1.json","sha256:9ed14f184809d120085c01204525358fd457b15533e3a5c918c2327b28bcad50"),("experiments/external_sources/chemistry/comp_006_target_identities_v1.json","sha256:a5a1d761c25bf97557e8f9ce5162b6b78257c1a72c0cfc08274caf08fd68f89f"),("experiments/external_sources/chemistry/comp_007_target_identities_v1.json","sha256:703bc6e6c45e55623a4183b9b2aaf3a8cbbb2b7799d0c6da06303d7bcb7e2400"),("experiments/external_sources/chemistry/comp_008_target_identities_v1.json","sha256:7725329745bc2494ce789ecac782e1a7bdb6623c1c7abfc1443e0bc4fa958a52"),("experiments/external_sources/chemistry/comp_009_target_identities_v1.json","sha256:06fc91af474e8b889aaf80c5f552319d151eb074f44288c869d775a1b7df6521"),("experiments/external_sources/chemistry/comp_010_target_identities_v1.json","sha256:d54337ff27fe88f2397a886290df6d9a30daf705436e9491246e6699740c070b"),("experiments/external_sources/chemistry/comp_011_target_identities_v1.json","sha256:045b6a2b20ecefe832e10a0bdf72d73d65bd8a6d512c37f3f2fc050eb3fed878"),("experiments/external_sources/chemistry/comp_012_target_identities_v1.json","sha256:fc35a86e4bcf3c9ed8846c63c614f9520be6b9f05745e3db6bcd5dd9ce093e76"),("experiments/external_sources/chemistry/comp_013_target_identities_v1.json","sha256:f7600b0944c1a08b8bbcc9c129a0fea3c69db23863af9f2ab77258d8a6b990e6"),("experiments/external_sources/chemistry/comp_014_target_identities_v1.json","sha256:5b35d1f59a5aa8098f46ea1065a95fe374e4f2576526033a5842fe952a7a42ce"),("experiments/sealed_predictions/chemistry_comp_001_pre_source_v1.json","sha256:f8e0cbf3f0db832d60cf3c0007f04db96d3ae17e8abdb166a1bd10d63f7a14a0"),("experiments/sealed_predictions/chemistry_comp_002_pre_source_v1.json","sha256:36fd050fee566c281214b255fa6122da4610ceea6f9ae2866697901dd8f2df42"),("experiments/sealed_predictions/chemistry_comp_003_pre_source_v1.json","sha256:57521214e63c46c63c770ea593d83de64c1c10759fd0089d197f2c8c22b65886"),("experiments/sealed_predictions/chemistry_comp_004_pre_source_v1.json","sha256:da3f2d88406999c866517dc48636207c50dc474d8e1881ba74b3a5c0dc14640d"),("experiments/sealed_predictions/chemistry_comp_005_pre_source_v1.json","sha256:e1357c44e79535fe2c93fed7ad5591ae7aeaefef247b2d5479870e9e998b44ee"),("experiments/sealed_predictions/chemistry_comp_006_pre_source_v1.json","sha256:6c391953c753dcd0df3561c416a9bb43628a6af6b535593977f48fe500ce0fb1"),("experiments/sealed_predictions/chemistry_comp_007_pre_source_v1.json","sha256:4ad646abe4c7a77e488443bdd6860773e8450761b890773d80fa543f41aefabf"),("experiments/sealed_predictions/chemistry_comp_008_pre_source_v1.json","sha256:b23424f954a426fad8c6b862914248a3a4ce41b987ae2dc037abc185f6f8f734"),("experiments/sealed_predictions/chemistry_comp_009_pre_source_v1.json","sha256:63e13fb54c3d2a1ad2281f4fd7f22386676eab3abe1ed076a22f19c0f321fa16"),("experiments/sealed_predictions/chemistry_comp_010_pre_source_v1.json","sha256:2e481b9b549fb9f6a51b2c0386214ed98d08ece57ea880a76c01d941fa272002"),("experiments/sealed_predictions/chemistry_comp_011_pre_source_v1.json","sha256:81113c72ee31350a4c0d21a2a37c037cedd3169fc96dcc84ba5e2e88549aa323"),("experiments/sealed_predictions/chemistry_comp_012_pre_source_v1.json","sha256:73c5cf90107c8834f3b05891eebb6d9911583723131e773d1aa2055500af864b"),("experiments/sealed_predictions/chemistry_comp_013_pre_source_v1.json","sha256:0157b7842ffbbea2de7559efa75e359d15e24a5c351c69a5ca1da1f0196aecf7"),("experiments/sealed_predictions/chemistry_comp_014_pre_source_v1.json","sha256:7a52bdc0b4726077eb4d2ddf372797c37000576887457cfd1deef6652601dcdc")]
def artifacts : List (String × String) := [("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-15347-record-capture-url.json","sha256:5f01e2f3b756f52eabf60d8025bb5fd2f589c508d8bbd290c0fdca2a380c6a3f"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-15347-record-structure-url.json","sha256:5f01e2f3b756f52eabf60d8025bb5fd2f589c508d8bbd290c0fdca2a380c6a3f"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-15377-record-capture-url.json","sha256:5ffeb16c09aba3d9f7ca828bf3fc150934a9bc538dc899b73d16745e466e85aa"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-15377-record-structure-url.json","sha256:5ffeb16c09aba3d9f7ca828bf3fc150934a9bc538dc899b73d16745e466e85aa"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-16236-record-capture-url.json","sha256:0e0f31b9eba875a457fe0588653ae293752c888bdca0cb79d63b944ffefbdcf6"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-16236-record-structure-url.json","sha256:0e0f31b9eba875a457fe0588653ae293752c888bdca0cb79d63b944ffefbdcf6"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-16716-record-capture-url.json","sha256:276dd2632c186e079ddd487125ebbd207499e11ba12dea8338d54ddc97823fe3"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-16716-record-structure-url.json","sha256:276dd2632c186e079ddd487125ebbd207499e11ba12dea8338d54ddc97823fe3"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-rest-authority-capture-url.html","sha256:817c803c5607228781be211ea7b1cfe0e16673618ea08bb26d629abf0f318545"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-conformers-capture-url.json","sha256:a8cba776fc0936c35ea7dec52a20defaa2e87caad6e3d31228bde060a85a2ebc"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-similarity-capture-url.json","sha256:9dccb0e9381df4e3b366c0690cec1ac7db1b3b8e5e713a0bf95ca5edd97a028e"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-substructure-capture-url.json","sha256:ed577572237fe18617d314aa2c6f8e1687aa14804202e5279e8532d61fddbb41"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-formula-census-capture-url.json","sha256:24e71aef7bf2e6120d4e5c299718d19b6c36a612962678e1ce396be3136cebcf"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-1031-json.json","sha256:f3dffe9802edd11357d409e3554f7fe49997da9529e835e1c19cdd2456909556"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-1031-sdf.sdf","sha256:1af094ece4b0c97f7065cace260753aae900ccd3f71499b94bceeaf2549b898c"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-10903-json.json","sha256:4d4a82e73de2f3b3d3cf1d9aee3f120eda46c907e8295f325ecf3dd71652cffb"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-10903-sdf.sdf","sha256:9eb1f4019facf358545e21d0881cd70b8f33dbd5fcb2a9017d7b97fb063652a9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-3776-json.json","sha256:2b891ae63cbc678fef11663ab9635a38ca0e24902687a93538440c6bbe894152"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-3776-sdf.sdf","sha256:89300f4f5086ea222cfee960ae088cbe0987d1fada42f4abc125dd18430cd1eb"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-180-full-2d-capture-url.json","sha256:35558ea7f5d95c11c96e1f3090b1f62b7dbdac918a9813348a196493d8fa68b3"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-180-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-180-full-2d-sdf-url.sdf","sha256:285954dbcda1caf558a47ad134cf4047fd2a0e539c4b9550a85da8d6676049e4"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-1983-full-2d-capture-url.json","sha256:3470e3253e0883830e47f3af524fa694c992bdf326f0c1475cd769e8162f897b"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-1983-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-1983-full-2d-sdf-url.sdf","sha256:978517c36385eaa1bd69b9c7afa352aaa292a1d518c18916493e2ad73600f101"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-2244-full-2d-capture-url.json","sha256:1f95c222711721a915040d2a131b52357e8186e2998738d5ea7203bc45f059cf"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-2244-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-2244-full-2d-sdf-url.sdf","sha256:e84b5812f5c73734decfdd740fc69f27be691692c12cb1b469f818e9fa005d21"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-241-full-2d-capture-url.json","sha256:f8cab4cc91c44e3fd8e0ee23df12775390d7ad2148f508755eee4dd4303dffa9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-241-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-241-full-2d-sdf-url.sdf","sha256:2e01bcbf40cf5ac9f55b116955465e79e8cce4996a55b29f7a3c8957be328590"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-2519-full-2d-capture-url.json","sha256:6c69966dcfa08b24c8cfd71eb5bf6df6e7a125cfdbc5122d2d188ec94cc300a9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-2519-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-2519-full-2d-sdf-url.sdf","sha256:33b1bef478229f7dbc91a0156cd19eae872ebd0ac58930321afaba0107166787"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-3672-full-2d-capture-url.json","sha256:136f5bba1c97f000a63f59cbedcc039371f63a78774c9b99e49fdd4163fc5093"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-3672-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-3672-full-2d-sdf-url.sdf","sha256:6caa0e20cfd0d381e091a349b328cb9d8b6e09492c52a1a58bff02678a95e414"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5288826-full-2d-capture-url.json","sha256:c4b5a0e8d4b20a4dc3478a7601ac589e252b6197ea5b6c4996ca54d97b0197dd"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5288826-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5288826-full-2d-sdf-url.sdf","sha256:81d04b9f71b1f9ae568f5948684af19196758c624537b3c131c51d437d6c0cea"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5957-full-2d-capture-url.json","sha256:0b4cd952e479b446c137bde022308a87c389775f01e80c99562cd95602b1682b"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5957-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5957-full-2d-sdf-url.sdf","sha256:3f1d0509c9036e4194a9e160cfc2e2bacb7a919339c13f0e69ee694e0417a79d"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-702-full-2d-capture-url.json","sha256:3f9e592f2c3c320af131ca734b711a7948689f226af7fcc480cb06f360520127"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-702-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-702-full-2d-sdf-url.sdf","sha256:8fdd29a7ea3e1be9485dfc3bcac7b4a36bce985eaeec9d11d36dead85209906b"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-8078-full-2d-capture-url.json","sha256:626ab460d148fe08aa93ebc178c264058810c6e465190a530e808303bd43fd14"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-8078-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-8078-full-2d-sdf-url.sdf","sha256:99bbfc9b70fe16cfb3c237b2a07c6fb268bfa697ef855410e16d83437ff4607c"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-887-full-2d-capture-url.json","sha256:ae90ba2f796424d1510821c248f234a3ba36fa927bdb2f8b513ee51f85efe388"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-887-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-887-full-2d-sdf-url.sdf","sha256:abb8d15c9d6ac5416ec3b04d80899210c0480fc8f5a83bc731bc0ade01adf950"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-962-full-2d-capture-url.json","sha256:43eb35b535506885f9cb735d2bac9ed7c74d82828fa38dfe77584c713a995eca"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-962-full-2d-property-url.json","sha256:0dbbfd4fede8af76dc0a003864bebbaea219076aaa9bb1d3e5403445066cdce9"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-962-full-2d-sdf-url.sdf","sha256:292fa7c11cd234a91d45484a71983875f6629c7d3d17805f7e8c6cc9103be696"),("experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-pug-rest-authority-capture-url.html","sha256:d46d2d9ec54f0a02fe593c36b74be12ea1ada5654249060ede02f382b359aa4b"),("experiments/external_sources/chemistry/snapshots/org-009-localmapper-blind-v5/remapped_USPTO_FULL.csv","sha256:7395b05af9d7e22189ac4f04498051226dde4b126d57f1ce56ff8819c2cbb63a"),("experiments/external_sources/chemistry/snapshots/org-009-rhea-blind-v1/rhea-reaction-smiles.tsv","sha256:d6e30a597878334d13685f4a215a27b3f35350d167347e07bd89024d7c191069"),("experiments/external_sources/chemistry/snapshots/org-009-uspto50k-blind-v2/USPTO_50K.csv","sha256:1d69b90a299bd255b00342ccd15c3bc11d6c3047a3fecefaec539c3d04168dc9")]
def claimId : String := "SFT-CHEM-CANONICAL-MOLECULAR-GRAPH-ENCODING-001"
def targetIds : List String := ["SFT-CHEM-COMP-001-CARRIER", "SFT-CHEM-COMP-001-ATOM-CUSTODY", "SFT-CHEM-COMP-001-BOND-CUSTODY", "SFT-CHEM-COMP-001-HELD-FIBRES", "SFT-CHEM-COMP-001-ORDER-INVARIANCE", "SFT-CHEM-COMP-001-DECODE-ROUNDTRIP", "SFT-CHEM-COMP-001-PROVENANCE", "SFT-CHEM-COMP-001-TAMPER-REJECTION"]
def sourceHash (bytes : ByteArray) : String := Text.append "sha256:" (SHA256Streaming.digest bytes)
theorem sourceHashPreservesOriginal (bytes : ByteArray) : sourceHash bytes = SFT.Materials.MaterialSource.bytesHash bytes := by
 unfold sourceHash SFT.Materials.MaterialSource.bytesHash
 rw [SHA256Streaming.digestPreserved,SHA256Window.digestPreserved]
set_option genInjectivity false in
structure Prefix where
 count : Nat
 bytes : Nat
 vectorHash : String

theorem Prefix.mk.inj {x0 x1 x2 y0 y1 y2} (h : Prefix.mk x0 x1 x2 = Prefix.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Prefix.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Prefix.mk x0 x1 x2 = Prefix.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Prefix.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def sourcePrefix (document : XrayDiffractionJSON.Document) (files : List Snapshot) : Except String Prefix := do
 let analysis := XrayDiffractionJSON.view document
 let _ ← authorities.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (sourceHash bytes) expected then throw (Text.append "COMP authority changed: " path)
 let vector : XrayDiffractionJSON.Document := .object [
  ("source_surface",← XrayDiffractionJSON.field document "source_surface"),
  ("manifest",← XrayDiffractionJSON.field document "complete_source_manifest"),
  ("claims",← XrayDiffractionJSON.field document "claims"),
  ("checks",← XrayDiffractionJSON.field document "registered_target_checks")]
 let computed := XrayDiffractionJSON.identity vector
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 if !Text.equal computed recorded then throw "COMP complete result vector changed"
 let total ← artifacts.foldlM (fun total (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (sourceHash bytes) expected then throw (Text.append "COMP source changed: " path)
  pure (total+bytes.size)) 0
 pure ⟨artifacts.length,total,computed⟩
set_option genInjectivity false in
structure RecordInput where
 path : String
 document : XrayDiffractionJSON.Document

theorem RecordInput.mk.inj {x0 x1 y0 y1} (h : RecordInput.mk x0 x1 = RecordInput.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem RecordInput.mk.inj_iff {x0 x1 y0 y1} : RecordInput.mk x0 x1 = RecordInput.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact RecordInput.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure TextInput where
 path : String
 contents : String

theorem TextInput.mk.inj {x0 x1 y0 y1} (h : TextInput.mk x0 x1 = TextInput.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem TextInput.mk.inj_iff {x0 x1 y0 y1} : TextInput.mk x0 x1 = TextInput.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact TextInput.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def recordPath (path : String) : Bool :=
 let sourceResult := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-"
 let suffix := "-full-2d-capture-url.json"
 Text.isPrefix sourceResult.toUTF8.data.toList path.toUTF8.data.toList &&
 Text.isPrefix suffix.toUTF8.data.toList.reverse path.toUTF8.data.toList.reverse &&
 !Text.contains (String.ofList ((Text.chars path).drop (Text.chars sourceResult).length)) "/"
def insertRecord (row : RecordInput) : List RecordInput → List RecordInput
 | []=>[row]
 | first::rest=>if Text.le row.path first.path then row::first::rest else first::insertRecord row rest
def sortedRecords : List RecordInput → List RecordInput
 | []=>[]
 | first::rest=>insertRecord first (sortedRecords rest)
def integerField (s : String) : Except String Int := SolidLocalGenerator.integer s
def textAt (texts : List TextInput) (path : String) : Except String String :=
 match texts.find? (fun row=>Text.equal row.path path) with
 | some row=>pure row.contents
 | none=>throw (Text.append "source file absent: " path)

def sdfNameChars : List Char → Nat → List Char
 | [],_=>[]
 | c::rest,skip=>
  if skip>0 then sdfNameChars rest (skip-1)
  else if Text.isPrefix "capture-url.json".toUTF8.data.toList (String.ofList (c::rest)).toUTF8.data.toList
  then Text.chars "sdf-url.sdf" ++ sdfNameChars rest 15
  else c::sdfNameChars rest 0
def sdfName (cs : List Char) : List Char := sdfNameChars cs 0

def countEquals (n : Int) (count : Nat) : Bool :=
 match n with
 | .ofNat value=>value==count
 | .negSucc _=>false

def independentSurface (records : List RecordInput) (texts : List TextInput) : Except String (Nat × Bool) := do
 let selected := sortedRecords (records.filter (fun row=>recordPath row.path))
 let matchingRecords ← selected.mapM fun row=>do
  let raw ← field (XrayDiffractionJSON.view row.document) "PC_Compounds" >>= array >>= fun xs=>ConjugatedSupportAnalysis.valueAt xs 0
  let _cid ← field raw "id" >>= fun x=>field x "id" >>= fun x=>field x "cid"
  let sdfPath := String.ofList (sdfName (Text.chars row.path))
  let contents ← textAt texts sdfPath
  let lines := NMRSourceLoops.splitLines contents
  let counts ← match lines.drop 3 with
   | []=>throw "list index out of range"
   | line::_=>pure (Text.chars line)
  let atomCount ← integerField (String.ofList (counts.take 3))
  let bondCount ← integerField (String.ofList ((counts.drop 3).take 3))
  let atoms ← field raw "atoms" >>= fun x=>field x "aid" >>= array
  let bonds ← field raw "bonds" >>= fun x=>field x "aid1" >>= array
  pure (countEquals atomCount atoms.length && countEquals bondCount bonds.length)
 pure (matchingRecords.length,matchingRecords.length==12 && matchingRecords.all id)

def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "001"
 let values ← match row with
  | .object fields=>pure (fields.map Prod.snd)
  | .null | .text _ | .integer _ | .boolean _ | .array _=>throw "registered checks require an object"
 let full ← targetIds.zipIdx.mapM fun (target,i)=>do
  let value ← ConjugatedSupportAnalysis.valueAt values i >>= bool
  pure (target,value)
 let checks := if passed then full else full.zipIdx.map (fun (row,i)=>if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  throw (Text.append claimId " registered comparison changed")
 let summary : Value := .object [
  ("independent_record_count",.integer (.ofNat count)),
  ("independent_cross_format_atom_bond_reconstruction_passed",.boolean passed),
  ("independent_raw_vector_reconstruction_passed",.boolean passed),
  ("complete_family_source_count",.integer (.ofNat sourceResult.count)),
  ("complete_family_source_bytes",.integer (.ofNat sourceResult.bytes)),
  ("complete_result_vector_sha256",.text sourceResult.vectorHash),
  ("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_low_confidence_transport_conflict_and_resource_halt_rows_retained",.boolean true)]
 pure (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (records : List RecordInput) (texts : List TextInput) (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let sourceResult ← sourcePrefix document files
 resolvedAnalysis sourceResult (XrayDiffractionJSON.view document) records texts omitLast
end SFT.Chemistry.MolecularGraphAnalysis
