import SFT.Computation.NativeVerification
namespace SFT.Computation.ConventionalTranslation
open SFT.InformationScience.QuantitySupport NativeClosing NativeVerification

def externalLabels : List String := ["external-lower", "external-upper"]
def encodeLabel (s : String) : String := if s == "external-lower" then "held-lower" else "held-upper"
def decodeLabel (s : String) : String := if s == "held-lower" then "external-lower" else "external-upper"
def encode (w : Word) : Word := w.map encodeLabel
def decode (w : Word) : Word := w.map decodeLabel
def validExternal (w : Word) : Bool := !w.isEmpty && w.all externalLabels.contains
def validNative (w : Word) : Bool := !w.isEmpty && w.all labels.contains

def externalWordsAtDepth (depth : Int) : Except String (List Word) :=
 match depth with
 | .ofNat (n+1) => .ok (words externalLabels (n+1))
 | .ofNat 0 => .error "depth must be one supplied positive finite host count"
 | .negSucc _ => .error "depth must be one supplied positive finite host count"
def encodeExternal (w : Word) : Except String Word :=
 if validExternal w then .ok (encode w) else .error "encoding requires one complete registered external word"
def decodeNative (w : Word) : Except String Word :=
 if validNative w then .ok (decode w) else .error "decoding requires one complete registered native word"
def externalVerdict (w : Word) : Except String Bool :=
 if validExternal w then .ok (w.getLast? == some "external-upper")
 else .error "verdict requires one complete registered external word"
def nativeVerdict (w : Word) : Except String Bool :=
 if validNative w then .ok (w.getLast? == some "held-upper")
 else .error "verdict requires one complete registered native word"
def decodeStates : List Word → Except String (List Word)
 | [] => .ok []
 | w::ws => do
   let v ← if w == emptyOne then .ok emptyOne else decodeNative w
   let vs ← decodeStates ws
   pure (v::vs)
def decodeTrace (trace : List Word) : Except String (List Word) :=
 if trace.isEmpty || trace.getLast? != some emptyOne then
 .error "a translated trace must terminate at structural empty One"
 else decodeStates trace

def externalSuffixTrace (w : Word) : Except String (List Word) :=
 if validExternal w then .ok (suffixTrace w)
 else .error "a source trace requires one complete registered external word"

def equalResult [BEq α] : Except String α → Except String α → Bool
 | .ok a, rhs => match rhs with
   | .ok b => a == b
   | .error _ => false
 | .error a, rhs => match rhs with
   | .error b => a == b
   | .ok _ => false

def transportWord (source : Word) : Bool :=
 match encodeExternal source with
 | .error _ => false
 | .ok encoded => match closingTrace encoded with
   | .error _ => false
   | .ok certificate =>
     equalResult (decodeNative encoded) (.ok source) &&
     equalResult (externalVerdict source) (nativeVerdict encoded) &&
     equalResult (verifyTrace encoded certificate) (.ok true) &&
     equalResult (decodeTrace certificate) (externalSuffixTrace source) &&
     encoded.length == source.length && certificate.length-1 == source.length

def transportHolds (depth : Int) : Bool :=
 (List.range depth.toNat).all (fun n => (words externalLabels (n+1)).all transportWord)
def changedEncodingRejects : Bool :=
 !(equalResult (decodeNative ["held-upper", "held-lower"]) (.ok ["external-lower", "external-upper"])) &&
 !(equalResult (externalVerdict ["external-lower", "external-upper"]) (nativeVerdict ["held-upper", "held-lower"]))

theorem labelRoundTrip (s : String) (h : s ∈ externalLabels) : decodeLabel (encodeLabel s) = s := by
 cases h with
 | head => rfl
 | tail _ h => cases h with
   | head => rfl
   | tail _ h => cases h

theorem nativeLabelRoundTrip (s : String) (h : s ∈ labels) : encodeLabel (decodeLabel s) = s := by
 cases h with
 | head => rfl
 | tail _ h => cases h with
   | head => rfl
   | tail _ h => cases h

theorem wordRoundTrip (w : Word) (h : ∀ s, s ∈ w → s ∈ externalLabels) : decode (encode w) = w := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   change decodeLabel (encodeLabel s) :: decode (encode ss) = s::ss
   rw [labelRoundTrip s (h s (.head _)), ih (fun x hx => h x (.tail _ hx))]

theorem nativeWordRoundTrip (w : Word) (h : ∀ s, s ∈ w → s ∈ labels) : encode (decode w) = w := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   change encodeLabel (decodeLabel s) :: encode (decode ss) = s::ss
   rw [nativeLabelRoundTrip s (h s (.head _)), ih (fun x hx => h x (.tail _ hx))]

theorem encodingInjective (a b : Word)
 (ha : ∀ s, s ∈ a → s ∈ externalLabels) (hb : ∀ s, s ∈ b → s ∈ externalLabels)
 (eq : encode a = encode b) : a=b := by
 have e := congrArg decode eq
 rw [wordRoundTrip a ha,wordRoundTrip b hb] at e
 exact e

theorem exactInputSize (w : Word) : (encode w).length = w.length := by
 induction w with
 | nil => rfl
 | cons s ss ih => exact congrArg Nat.succ ih
theorem exactTraceResource (w : Word) : (suffixTrace (encode w)).length-1 = w.length := by
 rw [exactHaltTime,exactInputSize]
theorem prependEncoding (s : String) (w : Word) : encode (s::w) = encodeLabel s :: encode w := rfl
theorem prependTrace (s : String) (w : Word) :
 suffixTrace (encode (s::w)) = encode (s::w) :: suffixTrace (encode w) := rfl

theorem changedEncodingControl : changedEncodingRejects = true := by decide

theorem encodedLabelHeld (s : String) (h : s ∈ externalLabels) : encodeLabel s ∈ labels := by
 cases h with
 | head => exact .head _
 | tail _ h => cases h with
   | head => exact .tail _ (.head _)
   | tail _ h => cases h

theorem externalCarrierAccepted (w : Word) (h : ∀ s, s ∈ w → s ∈ externalLabels) :
 w.all externalLabels.contains = true := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   have hs : externalLabels.contains s = true := by
     have held := h s (.head _)
     cases held with
     | head => rfl
     | tail _ held => cases held with
       | head => rfl
       | tail _ held => cases held
   rw [List.all_cons,hs,ih (fun x hx => h x (.tail _ hx))]
   rfl

theorem encodedCarrierAccepted (w : Word) (h : ∀ s, s ∈ w → s ∈ externalLabels) :
 (encode w).all labels.contains = true := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   change (labels.contains (encodeLabel s) && (encode ss).all labels.contains) = true
   rw [NativeClosingDomain.heldLabelAccepted _ (encodedLabelHeld s (h s (.head _))),
       ih (fun x hx => h x (.tail _ hx))]
   rfl

theorem externalEncodingAccepted (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) : encodeExternal (s::ss) = .ok (encode (s::ss)) := by
 unfold encodeExternal validExternal
 rw [externalCarrierAccepted _ h]
 rfl

theorem encodedClosingAccepted (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) :
 closingTrace (encode (s::ss)) = .ok (suffixTrace (encode (s::ss))) := by
 unfold closingTrace
 rw [encodedCarrierAccepted _ h]
 rfl

theorem decodedEncodingAccepted (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) : decodeNative (encode (s::ss)) = .ok (s::ss) := by
 unfold decodeNative validNative
 rw [encodedCarrierAccepted _ h]
 change Except.ok (decode (encode (s::ss))) = _
 rw [wordRoundTrip _ h]

theorem encodedCertificateAccepted (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) :
 verifyTrace (encode (s::ss)) (suffixTrace (encode (s::ss))) = .ok true :=
 evaluationAccepted _ (encodedClosingAccepted s ss h) (by intro e; cases e)

theorem encodedCertificateUnique (s : String) (ss : Word) (trace : List Word)
 (accepted : verifyTrace (encode (s::ss)) trace = .ok true) :
 trace = suffixTrace (encode (s::ss)) := acceptedTraceIsEvaluation _ _ accepted


theorem verdictDiagram (w : Word) (h : ∀ x, x ∈ w → x ∈ externalLabels) :
 ((encode w).getLast? == some "held-upper") = (w.getLast? == some "external-upper") := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   cases ss with
   | nil =>
     have hs := h s (.head _)
     cases hs with
     | head => rfl
     | tail _ hs => cases hs with
       | head => rfl
       | tail _ hs => cases hs
   | cons t ts => exact ih (fun x hx => h x (.tail _ hx))

theorem preservedVerdict (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) :
 externalVerdict (s::ss) = nativeVerdict (encode (s::ss)) := by
 unfold externalVerdict nativeVerdict validExternal validNative
 rw [externalCarrierAccepted _ h,encodedCarrierAccepted _ h]
 change Except.ok ((s::ss).getLast? == some "external-upper") =
   Except.ok ((encode (s::ss)).getLast? == some "held-upper")
 rw [verdictDiagram _ h]

theorem encodedNotEmptyOne (s : String) (ss : Word)
 (h : s ∈ externalLabels) : (encode (s::ss) == emptyOne) = false := by
 cases h with
 | head => cases ss <;> rfl
 | tail _ h => cases h with
   | head => cases ss <;> rfl
   | tail _ h => cases h

theorem decodedSuffixStates (w : Word) (h : ∀ x, x ∈ w → x ∈ externalLabels) :
 decodeStates (suffixTrace (encode w)) = .ok (suffixTrace w) := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   change (show Except String (List Word) from do
     let v ← if encode (s::ss) == emptyOne then .ok emptyOne else decodeNative (encode (s::ss))
     let vs ← decodeStates (suffixTrace (encode ss))
     pure (v::vs)) = .ok ((s::ss)::suffixTrace ss)
   rw [encodedNotEmptyOne s ss (h s (.head _))]
   change (show Except String (List Word) from do
     let v ← decodeNative (encode (s::ss))
     let vs ← decodeStates (suffixTrace (encode ss))
     pure (v::vs)) = _
   rw [decodedEncodingAccepted s ss h,ih (fun x hx => h x (.tail _ hx))]
   rfl

theorem suffixNeverEmpty (w : Word) : (suffixTrace w).isEmpty = false := by
 cases w <;> rfl

theorem decodedTrace (w : Word) (h : ∀ x, x ∈ w → x ∈ externalLabels) :
 decodeTrace (suffixTrace (encode w)) = .ok (suffixTrace w) := by
 unfold decodeTrace
 rw [suffixNeverEmpty,evaluationTerminal]
 change decodeStates (suffixTrace (encode w)) = _
 exact decodedSuffixStates w h

theorem externalTraceAccepted (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) :
 externalSuffixTrace (s::ss) = .ok (suffixTrace (s::ss)) := by
 unfold externalSuffixTrace validExternal
 rw [externalCarrierAccepted _ h]
 rfl

theorem traceDiagram (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) :
 decodeTrace (suffixTrace (encode (s::ss))) = externalSuffixTrace (s::ss) := by
 rw [decodedTrace _ h,externalTraceAccepted s ss h]


theorem externalWordSelf (w : Word) (h : ∀ x, x ∈ w → x ∈ externalLabels) : (w == w) = true := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   have rest := ih (fun x hx => h x (.tail _ hx))
   have hs := h s (.head _)
   cases hs with
   | head => change (true && (ss == ss)) = true; rw [rest]; rfl
   | tail _ hs => cases hs with
     | head => change (true && (ss == ss)) = true; rw [rest]; rfl
     | tail _ hs => cases hs

theorem suffixTraceSelf (w : Word) (h : ∀ x, x ∈ w → x ∈ externalLabels) :
 (suffixTrace w == suffixTrace w) = true := by
 induction w with
 | nil => rfl
 | cons s ss ih =>
   change (((s::ss) == (s::ss)) && (suffixTrace ss == suffixTrace ss)) = true
   rw [externalWordSelf _ h,ih (fun x hx => h x (.tail _ hx))]
   rfl

theorem boolSelf (b : Bool) : (b == b) = true := by cases b <;> rfl
theorem natSelf (n : Nat) : (n == n) = true := by
 induction n with
 | zero => rfl
 | succ n ih => exact ih

theorem everyRegisteredWordTransports (s : String) (ss : Word)
 (h : ∀ x, x ∈ s::ss → x ∈ externalLabels) : transportWord (s::ss) = true := by
 unfold transportWord
 rw [externalEncodingAccepted s ss h]
 dsimp only
 rw [encodedClosingAccepted s ss h]
 dsimp only
 rw [decodedEncodingAccepted s ss h,preservedVerdict s ss h,
     encodedCertificateAccepted s ss h,decodedTrace _ h,externalTraceAccepted s ss h,
     exactInputSize,exactTraceResource]
 unfold nativeVerdict validNative
 rw [encodedCarrierAccepted _ h]
 change (((s::ss) == (s::ss)) &&
   (((encode (s::ss)).getLast? == some "held-upper") == ((encode (s::ss)).getLast? == some "held-upper")) &&
   (true == true) && (suffixTrace (s::ss) == suffixTrace (s::ss)) &&
   ((s::ss).length == (s::ss).length) && ((s::ss).length == (s::ss).length)) = true
 rw [externalWordSelf _ h,boolSelf,suffixTraceSelf _ h,natSelf]
 rfl

theorem everyGeneratedWordTransports (n : Nat) (w : Word)
 (h : w ∈ words externalLabels (n+1)) : transportWord w = true := by
 have spec := (wordCharacterization _ _ _).mp h
 cases w with
 | nil => cases spec.1
 | cons s ss => exact everyRegisteredWordTransports s ss spec.2

theorem allTrue (ws : List Word) (h : ∀ w, w ∈ ws → transportWord w = true) :
 ws.all transportWord = true := by
 induction ws with
 | nil => rfl
 | cons w ws ih =>
   rw [List.all_cons,h w (.head _),ih (fun x hx => h x (.tail _ hx))]
   rfl

theorem everyDepthTransports (n : Nat) : (words externalLabels (n+1)).all transportWord = true :=
 allTrue _ (fun w hw => everyGeneratedWordTransports n w hw)

theorem allDepthsTransport (ns : List Nat) :
 ns.all (fun n => (words externalLabels (n+1)).all transportWord) = true := by
 induction ns with
 | nil => rfl
 | cons n ns ih => rw [List.all_cons,everyDepthTransports n,ih]; rfl

theorem transportHoldsEveryDepth (depth : Int) : transportHolds depth = true := allDepthsTransport _
theorem depthSevenPassed : transportHolds 7 = true := transportHoldsEveryDepth 7
theorem depthFourteenPassed : transportHolds 14 = true := transportHoldsEveryDepth 14
end SFT.Computation.ConventionalTranslation
