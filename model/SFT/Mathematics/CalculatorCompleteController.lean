import SFT.Mathematics.CalculatorCompletePresentation
namespace SFT.Mathematics.CalculatorCompleteController
open SFT.Mathematics SFT.Physics SFT.Host CalculatorValues
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def mainButtonRows : List (List String) := [["MC","MR","M+","M−","MS","CE","C","⌫"],["sin","cos","tan","7","8","9","÷","("],["asin","acos","atan","4","5","6","×",")"],["sinh","cosh","tanh","1","2","3","−","%"],["asinh","acosh","atanh","±","0",".","+","="],["ln","log","log₂","exp","√","cbrt","x²","xʸ"],["π","e","φ","n!","nCr","nPr","1/x","Ans"],["floor","ceil","gcd","lcm","mod","root","|x|","empty"]]
def functionCatalog : List (String × String × String) := [("sum","sum(value, ...)","exact aggregate sum"),("prod","prod(value, ...)","exact aggregate product"),("mean","mean(value, ...)","exact arithmetic mean"),("variance","variance(value, ...)","population variance"),("stddev","stddev(value, ...)","population standard deviation"),("hypot","hypot(left, right)","certified hypotenuse"),("pow","pow(base, exponent)","general exact or certified power"),("complex","complex(real, orthogonal)","typed orthogonal Fold pair"),("conj","conj(value)","orthogonal-fibre conjugate"),("tau","tau","certified full turn"),("log10","log10(value)","common logarithm"),("recip","recip(value)","exact reciprocal")]
def insertions : List (String × String) := [("sin","sin("),("cos","cos("),("tan","tan("),("asin","asin("),("acos","acos("),("atan","atan("),("sinh","sinh("),("cosh","cosh("),("tanh","tanh("),("asinh","asinh("),("acosh","acosh("),("atanh","atanh("),("ln","ln("),("log","log("),("log₂","log2("),("exp","exp("),("√","sqrt("),("cbrt","cbrt("),("floor","floor("),("ceil","ceil("),("gcd","gcd("),("lcm","lcm("),("mod","mod("),("root","root("),("nCr","ncr("),("nPr","npr("),("1/x","recip("),("|x|","abs("),("π","pi"),("e","e"),("φ","phi"),("empty","empty"),("Ans","ans"),("x²","^2"),("xʸ","^"),("n!","!"),("%","%"),("(","("),(")",")"),("÷","/"),("×","*"),("−","-"),("+","+"),("0","0"),("1","1"),("2","2"),("3","3"),("4","4"),("5","5"),("6","6"),("7","7"),("8","8"),("9","9"),(".",".")]
def unaryImmediate : List (String × String) := [("sin","sin"),("cos","cos"),("tan","tan"),("asin","asin"),("acos","acos"),("atan","atan"),("sinh","sinh"),("cosh","cosh"),("tanh","tanh"),("asinh","asinh"),("acosh","acosh"),("atanh","atanh"),("ln","ln"),("log","log"),("log₂","log2"),("exp","exp"),("√","sqrt"),("cbrt","cbrt"),("floor","floor"),("ceil","ceil"),("1/x","recip"),("|x|","abs")]
def binaryPrefix : List (String × String) := [("nCr","ncr"),("nPr","npr"),("gcd","gcd"),("lcm","lcm"),("mod","mod"),("root","root")]
def operators : List String := ["+","−","×","÷","xʸ"]
def newEntryLabels : List String := ["0","1","2","3","4","5","6","7","8","9",".","π","e","φ","empty","("]
def nonPrintingRanges : List (Nat × Nat) := [(0,31),(127,160),(173,173),(888,889),(896,899),(907,907),(909,909),(930,930),(1328,1328),(1367,1368),(1419,1420),(1424,1424),(1480,1487),(1515,1518),(1525,1541),(1564,1565),(1757,1757),(1806,1807),(1867,1868),(1970,1983),(2043,2044),(2094,2095),(2111,2111),(2140,2141),(2143,2143),(2155,2207),(2229,2229),(2248,2258),(2274,2274),(2436,2436),(2445,2446),(2449,2450),(2473,2473),(2481,2481),(2483,2485),(2490,2491),(2501,2502),(2505,2506),(2511,2518),(2520,2523),(2526,2526),(2532,2533),(2559,2560),(2564,2564),(2571,2574),(2577,2578),(2601,2601),(2609,2609),(2612,2612),(2615,2615),(2618,2619),(2621,2621),(2627,2630),(2633,2634),(2638,2640),(2642,2648),(2653,2653),(2655,2661),(2679,2688),(2692,2692),(2702,2702),(2706,2706),(2729,2729),(2737,2737),(2740,2740),(2746,2747),(2758,2758),(2762,2762),(2766,2767),(2769,2783),(2788,2789),(2802,2808),(2816,2816),(2820,2820),(2829,2830),(2833,2834),(2857,2857),(2865,2865),(2868,2868),(2874,2875),(2885,2886),(2889,2890),(2894,2900),(2904,2907),(2910,2910),(2916,2917),(2936,2945),(2948,2948),(2955,2957),(2961,2961),(2966,2968),(2971,2971),(2973,2973),(2976,2978),(2981,2983),(2987,2989),(3002,3005),(3011,3013),(3017,3017),(3022,3023),(3025,3030),(3032,3045),(3067,3071),(3085,3085),(3089,3089),(3113,3113),(3130,3132),(3141,3141),(3145,3145),(3150,3156),(3159,3159),(3163,3167),(3172,3173),(3184,3190),(3213,3213),(3217,3217),(3241,3241),(3252,3252),(3258,3259),(3269,3269),(3273,3273),(3278,3284),(3287,3293),(3295,3295),(3300,3301),(3312,3312),(3315,3327),(3341,3341),(3345,3345),(3397,3397),(3401,3401),(3408,3411),(3428,3429),(3456,3456),(3460,3460),(3479,3481),(3506,3506),(3516,3516),(3518,3519),(3527,3529),(3531,3534),(3541,3541),(3543,3543),(3552,3557),(3568,3569),(3573,3584),(3643,3646),(3676,3712),(3715,3715),(3717,3717),(3723,3723),(3748,3748),(3750,3750),(3774,3775),(3781,3781),(3783,3783),(3790,3791),(3802,3803),(3808,3839),(3912,3912),(3949,3952),(3992,3992),(4029,4029),(4045,4045),(4059,4095),(4294,4294),(4296,4300),(4302,4303),(4681,4681),(4686,4687),(4695,4695),(4697,4697),(4702,4703),(4745,4745),(4750,4751),(4785,4785),(4790,4791),(4799,4799),(4801,4801),(4806,4807),(4823,4823),(4881,4881),(4886,4887),(4955,4956),(4989,4991),(5018,5023),(5110,5111),(5118,5119),(5760,5760),(5789,5791),(5881,5887),(5901,5901),(5909,5919),(5943,5951),(5972,5983),(5997,5997),(6001,6001),(6004,6015),(6110,6111),(6122,6127),(6138,6143),(6158,6159),(6170,6175),(6265,6271),(6315,6319),(6390,6399),(6431,6431),(6444,6447),(6460,6463),(6465,6467),(6510,6511),(6517,6527),(6572,6575),(6602,6607),(6619,6621),(6684,6685),(6751,6751),(6781,6782),(6794,6799),(6810,6815),(6830,6831),(6849,6911),(6988,6991),(7037,7039),(7156,7163),(7224,7226),(7242,7244),(7305,7311),(7355,7356),(7368,7375),(7419,7423),(7674,7674),(7958,7959),(7966,7967),(8006,8007),(8014,8015),(8024,8024),(8026,8026),(8028,8028),(8030,8030),(8062,8063),(8117,8117),(8133,8133),(8148,8149),(8156,8156),(8176,8177),(8181,8181),(8191,8207),(8232,8239),(8287,8303),(8306,8307),(8335,8335),(8349,8351),(8384,8399),(8433,8447),(8588,8591),(9255,9279),(9291,9311),(11124,11125),(11158,11158),(11311,11311),(11359,11359),(11508,11512),(11558,11558),(11560,11564),(11566,11567),(11624,11630),(11633,11646),(11671,11679),(11687,11687),(11695,11695),(11703,11703),(11711,11711),(11719,11719),(11727,11727),(11735,11735),(11743,11743),(11859,11903),(11930,11930),(12020,12031),(12246,12271),(12284,12288),(12352,12352),(12439,12440),(12544,12548),(12592,12592),(12687,12687),(12772,12783),(12831,12831),(40957,40959),(42125,42127),(42183,42191),(42540,42559),(42744,42751),(42944,42945),(42955,42996),(43053,43055),(43066,43071),(43128,43135),(43206,43213),(43226,43231),(43348,43358),(43389,43391),(43470,43470),(43482,43485),(43519,43519),(43575,43583),(43598,43599),(43610,43611),(43715,43738),(43767,43776),(43783,43784),(43791,43792),(43799,43807),(43815,43815),(43823,43823),(43884,43887),(44014,44015),(44026,44031),(55204,55215),(55239,55242),(55292,63743),(64110,64111),(64218,64255),(64263,64274),(64280,64284),(64311,64311),(64317,64317),(64319,64319),(64322,64322),(64325,64325),(64450,64466),(64832,64847),(64912,64913),(64968,65007),(65022,65023),(65050,65055),(65107,65107),(65127,65127),(65132,65135),(65141,65141),(65277,65280),(65471,65473),(65480,65481),(65488,65489),(65496,65497),(65501,65503),(65511,65511),(65519,65531),(65534,65535),(65548,65548),(65575,65575),(65595,65595),(65598,65598),(65614,65615),(65630,65663),(65787,65791),(65795,65798),(65844,65846),(65935,65935),(65949,65951),(65953,65999),(66046,66175),(66205,66207),(66257,66271),(66300,66303),(66340,66348),(66379,66383),(66427,66431),(66462,66462),(66500,66503),(66518,66559),(66718,66719),(66730,66735),(66772,66775),(66812,66815),(66856,66863),(66916,66926),(66928,67071),(67383,67391),(67414,67423),(67432,67583),(67590,67591),(67593,67593),(67638,67638),(67641,67643),(67645,67646),(67670,67670),(67743,67750),(67760,67807),(67827,67827),(67830,67834),(67868,67870),(67898,67902),(67904,67967),(68024,68027),(68048,68049),(68100,68100),(68103,68107),(68116,68116),(68120,68120),(68150,68151),(68155,68158),(68169,68175),(68185,68191),(68256,68287),(68327,68330),(68343,68351),(68406,68408),(68438,68439),(68467,68471),(68498,68504),(68509,68520),(68528,68607),(68681,68735),(68787,68799),(68851,68857),(68904,68911),(68922,69215),(69247,69247),(69290,69290),(69294,69295),(69298,69375),(69416,69423),(69466,69551),(69580,69599),(69623,69631),(69710,69713),(69744,69758),(69821,69821),(69826,69839),(69865,69871),(69882,69887),(69941,69941),(69960,69967),(70007,70015),(70112,70112),(70133,70143),(70162,70162),(70207,70271),(70279,70279),(70281,70281),(70286,70286),(70302,70302),(70314,70319),(70379,70383),(70394,70399),(70404,70404),(70413,70414),(70417,70418),(70441,70441),(70449,70449),(70452,70452),(70458,70458),(70469,70470),(70473,70474),(70478,70479),(70481,70486),(70488,70492),(70500,70501),(70509,70511),(70517,70655),(70748,70748),(70754,70783),(70856,70863),(70874,71039),(71094,71095),(71134,71167),(71237,71247),(71258,71263),(71277,71295),(71353,71359),(71370,71423),(71451,71452),(71468,71471),(71488,71679),(71740,71839),(71923,71934),(71943,71944),(71946,71947),(71956,71956),(71959,71959),(71990,71990),(71993,71994),(72007,72015),(72026,72095),(72104,72105),(72152,72153),(72165,72191),(72264,72271),(72355,72383),(72441,72703),(72713,72713),(72759,72759),(72774,72783),(72813,72815),(72848,72849),(72872,72872),(72887,72959),(72967,72967),(72970,72970),(73015,73017),(73019,73019),(73022,73022),(73032,73039),(73050,73055),(73062,73062),(73065,73065),(73103,73103),(73106,73106),(73113,73119),(73130,73439),(73465,73647),(73649,73663),(73714,73726),(74650,74751),(74863,74863),(74869,74879),(75076,77823),(78895,82943),(83527,92159),(92729,92735),(92767,92767),(92778,92781),(92784,92879),(92910,92911),(92918,92927),(92998,93007),(93018,93018),(93026,93026),(93048,93052),(93072,93759),(93851,93951),(94027,94030),(94088,94094),(94112,94175),(94181,94191),(94194,94207),(100344,100351),(101590,101631),(101641,110591),(110879,110927),(110931,110947),(110952,110959),(111356,113663),(113771,113775),(113789,113791),(113801,113807),(113818,113819),(113824,118783),(119030,119039),(119079,119080),(119155,119162),(119273,119295),(119366,119519),(119540,119551),(119639,119647),(119673,119807),(119893,119893),(119965,119965),(119968,119969),(119971,119972),(119975,119976),(119981,119981),(119994,119994),(119996,119996),(120004,120004),(120070,120070),(120075,120076),(120085,120085),(120093,120093),(120122,120122),(120127,120127),(120133,120133),(120135,120137),(120145,120145),(120486,120487),(120780,120781),(121484,121498),(121504,121504),(121520,122879),(122887,122887),(122905,122906),(122914,122914),(122917,122917),(122923,123135),(123181,123183),(123198,123199),(123210,123213),(123216,123583),(123642,123646),(123648,124927),(125125,125126),(125143,125183),(125260,125263),(125274,125277),(125280,126064),(126133,126208),(126270,126463),(126468,126468),(126496,126496),(126499,126499),(126501,126502),(126504,126504),(126515,126515),(126520,126520),(126522,126522),(126524,126529),(126531,126534),(126536,126536),(126538,126538),(126540,126540),(126544,126544),(126547,126547),(126549,126550),(126552,126552),(126554,126554),(126556,126556),(126558,126558),(126560,126560),(126563,126563),(126565,126566),(126571,126571),(126579,126579),(126584,126584),(126589,126589),(126591,126591),(126602,126602),(126620,126624),(126628,126628),(126634,126634),(126652,126703),(126706,126975),(127020,127023),(127124,127135),(127151,127152),(127168,127168),(127184,127184),(127222,127231),(127406,127461),(127491,127503),(127548,127551),(127561,127567),(127570,127583),(127590,127743),(128728,128735),(128749,128751),(128765,128767),(128884,128895),(128985,128991),(129004,129023),(129036,129039),(129096,129103),(129114,129119),(129160,129167),(129198,129199),(129202,129279),(129401,129401),(129484,129484),(129620,129631),(129646,129647),(129653,129655),(129659,129663),(129671,129679),(129705,129711),(129719,129727),(129731,129743),(129751,129791),(129939,129939),(129995,130031),(130042,131071),(173790,173823),(177973,177983),(178206,178207),(183970,183983),(191457,194559),(195102,196607),(201547,917759),(918000,1114111)]
def quoted (text : String) : String :=
 let chars := Text.chars text
 let quoteChar := if chars.any (fun c => c == '\'') && !(chars.any (fun c => c == '"')) then '"' else '\''
 let body := chars.map fun c =>
  if c == quoteChar || c == '\\' then String.ofList ['\\',c]
  else if c == '\n' then "\\n" else if c == '\r' then "\\r" else if c == '\t' then "\\t"
  else if nonPrintingRanges.any (fun (a,b) => a≤c.toNat && c.toNat≤b) then
   let width := if c.toNat≤255 then 2 else if c.toNat≤65535 then 4 else 8
   let digits := Nat.toDigits 16 c.toNat
   Text.append (if width==2 then "\\x" else if width==4 then "\\u" else "\\U") (String.ofList (List.replicate (width-digits.length) '0' ++ digits))
  else String.ofList [c]
 Text.join [String.ofList [quoteChar],Text.join body,String.ofList [quoteChar]]
set_option genInjectivity false in
structure State where
 session : CalculatorCompleteSession.Session := {}
 expression : String := ""
 result : String := "0"
 exactDetails : String := "Enter an expression or press a calculator key."
 error : String := ""
 justEvaluated : Bool := false

theorem State.mk.inj {session : SFT.Mathematics.CalculatorCompleteSession.Session} {expression result exactDetails error : String} {justEvaluated : Bool} {session_1 : SFT.Mathematics.CalculatorCompleteSession.Session} {expression_1 result_1 exactDetails_1 error_1 : String} {justEvaluated_1 : Bool} (h : State.mk session expression result exactDetails error justEvaluated = State.mk session_1 expression_1 result_1 exactDetails_1 error_1 justEvaluated_1) :
    session = session_1 ∧ expression = expression_1 ∧ result = result_1 ∧ exactDetails = exactDetails_1 ∧ error = error_1 ∧ justEvaluated = justEvaluated_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem State.mk.inj_iff {session : SFT.Mathematics.CalculatorCompleteSession.Session} {expression result exactDetails error : String} {justEvaluated : Bool} {session_1 : SFT.Mathematics.CalculatorCompleteSession.Session} {expression_1 result_1 exactDetails_1 error_1 : String} {justEvaluated_1 : Bool} :
    State.mk session expression result exactDetails error justEvaluated = State.mk session_1 expression_1 result_1 exactDetails_1 error_1 justEvaluated_1 ↔ session = session_1 ∧ expression = expression_1 ∧ result = result_1 ∧ exactDetails = exactDetails_1 ∧ error = error_1 ∧ justEvaluated = justEvaluated_1 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

set_option genInjectivity false in
structure View where
 expression : String
 result : String
 exactDetails : String
 error : String
 memoryActive : Bool
 angleMode : String
 history : List String

theorem View.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : View.mk x0 x1 x2 x3 x4 x5 x6 = View.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem View.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : View.mk x0 x1 x2 x3 x4 x5 x6 = View.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact View.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def create (places : Int := 18) (operationLimit : Int := 10000) : State :=
 {session := {places := places,operationLimit := operationLimit}}
def view (s : State) : Except String View := do
 let history ← s.session.history.mapM fun item => do
  let input := String.ofList (((Text.chars item.expression).reverse.dropWhile (fun c => c == '=')).reverse)
  pure (Text.join [input,"  =  ",← CalculatorCompletePresentation.friendly item.calculation.value 10])
 let memoryActive := match s.session.memory with
  | .scalar x => match x with | .emptyOne => false | .positive _ _ => true
  | .interval _ => true
  | .complex _ => true
 let mode := String.ofList ((Text.chars s.session.angleMode).map fun c => if 97≤c.toNat && c.toNat≤122 then Char.ofNat (c.toNat-32) else c)
 pure ⟨s.expression,s.result,s.exactDetails,s.error,memoryActive,mode,history⟩
def setExpression (s : State) (expression : String) : State := {s with expression := expression,justEvaluated := false,error := ""}
def setAngleMode (s : State) (mode : String) : Except String State := do
 pure {s with session := ← CalculatorCompleteSession.setAngleMode s.session (Text.lowerAscii mode)}
def insert (s : State) (text : String) (position : Option Int := none) : Except String State := do
 let chars := Text.chars s.expression
 let pos := position.getD (Int.ofNat chars.length)
 if pos<0 || pos>Int.ofNat chars.length then throw "insertion point is outside the editable expression"
 pure {s with expression := String.ofList (chars.take pos.toNat ++ Text.chars text ++ chars.drop pos.toNat),justEvaluated := false,error := ""}
def evaluate (s : State) : Except String State := do
 let input := String.ofList (LeptonDecimal.strip (Text.chars s.expression))
 if (Text.chars input).isEmpty then pure s else
 match CalculatorCompleteSession.evaluate s.session input with
 | .error error => pure {s with result := "HALT",error := error,exactDetails := Text.append "The expression was not admitted.\n\n" error,justEvaluated := false}
 | .ok (calculation,session) =>
  let result ← CalculatorCompletePresentation.friendly calculation.value
  let exactValue ← CalculatorProjection.valueText calculation.value session.places
  let details := Text.join ["Exact result\n",exactValue,"\n\nProof trace\n",Text.intercalate "\n" calculation.trace,"\n\nResources\ntokens: ",CalculatorRoots.digits calculation.tokensRead,"\noperations: ",CalculatorRoots.digits calculation.operationsExecuted]
  pure {s with session := session,result := result,error := "",exactDetails := details,expression := "",justEvaluated := true}
def source (s : State) : String :=
 let chars := LeptonDecimal.strip (Text.chars s.expression)
 if chars.isEmpty then "ans" else String.ofList chars
def memory (s : State) (action : String) : Except String State := do
 let session ← if Text.equal action "MC" then pure (CalculatorCompleteSession.memoryClear s.session).2
  else if Text.equal action "MS" then pure (CalculatorCompleteSession.memoryStore s.session).2
  else if Text.equal action "M+" then pure (← CalculatorCompleteSession.memoryAdd s.session).2
  else pure (← CalculatorCompleteSession.memorySubtract s.session).2
 pure {s with session := session}
def press (s : State) (label : String) : Except String State := do
 if Text.equal label "=" then evaluate s
 else if Text.equal label "CE" then pure {s with expression := "",error := "",justEvaluated := false}
 else if Text.equal label "C" then pure {s with expression := "",result := "0",exactDetails := "Calculator cleared; memory and history retained.",error := "",justEvaluated := false,session := CalculatorCompleteSession.allClear s.session}
 else if Text.equal label "⌫" then
  let chars := Text.chars s.expression
  pure {s with expression := String.ofList (chars.take (chars.length-1)),justEvaluated := false,error := ""}
 else if ["MC","MS","M+","M−"].any (Text.equal label) then memory s label
 else if Text.equal label "MR" then insert s "mem"
 else if Text.equal label "±" then
  let x := Text.chars (source s)
  let toggled := if x.take 2 == ['-','('] && x.reverse.head? == some ')' then String.ofList ((x.drop 2).take (x.length-3)) else Text.join ["-(",String.ofList x,")"]
  pure {s with expression := toggled,justEvaluated := false}
 else match unaryImmediate.find? (fun kv => Text.equal kv.1 label) with
 | some (_,f) => evaluate {s with expression := Text.join [f,"(",source s,")"]}
 | none => match binaryPrefix.find? (fun kv => Text.equal kv.1 label) with
  | some (_,f) => pure {s with expression := Text.join [f,"(",source s,","],justEvaluated := false}
  | none =>
   if Text.equal label "x²" then evaluate {s with expression := Text.join ["(",source s,")^2"]}
   else if Text.equal label "n!" then evaluate {s with expression := Text.join ["(",source s,")!"]}
   else match insertions.find? (fun kv => Text.equal kv.1 label) with
   | none => throw (Text.append "unknown calculator control " (quoted label))
   | some (_,text) =>
    if operators.any (Text.equal label) then
     let expression := if (LeptonDecimal.strip (Text.chars s.expression)).isEmpty then Text.append "ans" text else Text.append s.expression text
     pure {s with expression := expression,justEvaluated := false}
    else insert (if s.justEvaluated && newEntryLabels.any (Text.equal label) then {s with expression := ""} else s) text
def insertCatalog (s : State) (name : String) : Except String State := do
 match functionCatalog.find? (fun entry => Text.equal entry.1 name) with
 | none => throw (Text.append "unknown function catalog entry " (quoted name))
 | some (_,template,_) =>
  let insertion := if Text.equal name "tau" then template else Text.append (String.ofList (CalculatorNumerals.splitFirst '(' (Text.chars template)).1) "("
  insert s insertion
def restoreHistory (s : State) (index : Int) : Except String State := do
 if index<0 || index≥Int.ofNat s.session.history.length then throw "history selection is outside the retained record"
 match (s.session.history.drop index.toNat).head? with
 | none => throw "history selection is outside the retained record"
 | some item => pure {s with expression := String.ofList (((Text.chars item.expression).reverse.dropWhile (fun c => c == '=')).reverse),justEvaluated := false}
def clearHistory (s : State) : State := {s with session := CalculatorCompleteSession.clearHistory s.session}
end SFT.Mathematics.CalculatorCompleteController
