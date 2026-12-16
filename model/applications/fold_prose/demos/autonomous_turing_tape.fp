# FoldProse Flagship Demo 3: Autonomous SFT Turing Tape & Integrated Halting Resolver
# 100% Plain-English Fluid Prose — Zero Axioms | Zero '0' | Zero Floats | Zero Signed Negatives
# Interactive Demo for ErnosLabs.com (exact boot0 == stage2 == eval parity)

A TapeReg has left_half as Part, right_half as Part.

A ParseNatRes can be ParseNatOk with val as Count, or ParseNatErr.

A DecompRes can be DecompImmediate with odd_core as Count, or DecompShift with depth as Count and odd_core as Count.

A HaltVerdict can be VerdictHalts with steps as Count, or VerdictHaltsNow, or VerdictPeriodicImmediate with odd_core as Count and period as Count, or VerdictPeriodicAfter with transient as Count and odd_core as Count and period as Count.

A TMMove can be TMLeft, or TMRight, or TMHaltAccept, or TMHaltReject.

A TMRule has cur_state as Count, read_bit as Bool, next_state as Count, write_bit as Bool, move as TMMove.

A TMConfig has st as Count, tape as TapeReg.

A TMStepRes can be TMStepped with cfg as TMConfig, or TMAccepted with cfg as TMConfig, or TMRejected with cfg as TMConfig.

A HistEntry has step_idx as Count, cfg as TMConfig.

# --- 1. Exact SFT Autonomous Tape Primitives ---

To tape_bit with x as Part returning Bool.
  Let half be part 1 over 2.
  Give back x is_above half.
Done.

To bit_char with b as Bool returning Text.
  If b.
    Give back "1".
  Done.
  Give back "0".
Done.

To tape_undo with y as Part and b as Bool returning Part.
  If b.
    Give back upper_preimage of y.
  Done.
  Give back lower_preimage of y.
Done.

To push_left with l as Part and b as Bool returning Part.
  Give back call tape_undo with l and (not b).
Done.

To top_left with l as Part returning Bool.
  Give back not (call tape_bit with l).
Done.

To read_head with r as TapeReg returning Bool.
  Give back call tape_bit with (r's right_half).
Done.

To write_head with r as TapeReg and b as Bool returning TapeReg.
  Let new_right be call tape_undo with (fold of (r's right_half)) and b.
  Give back a new TapeReg with left_half (r's left_half), right_half new_right.
Done.

To step_right with r as TapeReg returning TapeReg.
  Let hd be call tape_bit with (r's right_half).
  Let nl be call push_left with (r's left_half) and hd.
  Let nr be fold of (r's right_half).
  Give back a new TapeReg with left_half nl, right_half nr.
Done.

To step_left with r as TapeReg returning TapeReg.
  Let nl be fold of (r's left_half).
  Let lb be call top_left with (r's left_half).
  Let nr be call tape_undo with (r's right_half) and lb.
  Give back a new TapeReg with left_half nl, right_half nr.
Done.

To empty_tape returning TapeReg.
  Let one_part be part 1 over 1.
  Give back a new TapeReg with left_half one_part, right_half one_part.
Done.

To encode_bits with bs as List of Bool returning Part.
  Let rev be list_reverse of bs.
  Let acc be part 1 over 1.
  Let rem be rev.
  While not (list_empty of rem).
    Let b be list_head of rem.
    Set rem to list_tail of rem.
    Set acc to call tape_undo with acc and b.
  Done.
  Give back acc.
Done.

To render_tape_window with r as TapeReg returning Text.
  # Read 4 cells to the left of head (closest first, then reverse)
  Let lcur be r's left_half.
  Let lcells be empty list of Text.
  Let i be 1.
  While i is_at_most 4.
    Let b be call top_left with lcur.
    Let tok be ("[" joined_with ((call bit_char with b) joined_with "]")).
    Set lcells to list_prepend lcells with tok.
    Set lcur to fold of lcur.
    Set i to i plus 1.
  Done.
  Let left_str be text_join of lcells.

  # Read head cell + 4 cells to the right
  Let rcur be r's right_half.
  Let hb be call tape_bit with rcur.
  Let head_str be (">[" joined_with ((call bit_char with hb) joined_with "]<")).
  Set rcur to fold of rcur.

  Let rcells be empty list of Text.
  Let j be 1.
  While j is_at_most 4.
    Let rb be call tape_bit with rcur.
    Let rtok be ("[" joined_with ((call bit_char with rb) joined_with "]")).
    Set rcells to list_prepend rcells with rtok.
    Set rcur to fold of rcur.
    Set j to j plus 1.
  Done.
  Let right_str be text_join of (list_reverse of rcells).
  Give back ("... " joined_with (left_str joined_with (" " joined_with (head_str joined_with (" " joined_with (right_str joined_with " ...")))))).
Done.

# --- 2. Friendly Positive-Count Input Parser ---

To parse_pos_count with s as Text returning ParseNatRes.
  If text_empty of s.
    Give back choice ParseNatRes ParseNatErr.
  Done.
  Let first_code be char_code of s at 1.
  # Must start with '1'..'9' (ASCII 49..57) — forbids '0' and '-'
  If (first_code is_below 49) or_else (first_code is_above 57).
    Give back choice ParseNatRes ParseNatErr.
  Done.
  Let acc be first_code minus 48.
  Let pos be 2.
  While text_has s at pos.
    Let ch be char_code of s at pos.
    If (ch is_below 48) or_else (ch is_above 57).
      Give back choice ParseNatRes ParseNatErr.
    Done.
    Let scaled be acc times 10.
    If ch equals 48.
      Set acc to scaled.
    Otherwise.
      Let digit be ch minus 48.
      Set acc to scaled plus digit.
    Done.
    Set pos to pos plus 1.
  Done.
  Give back choice ParseNatRes ParseNatOk with acc.
Done.

To parse_bit_string with s as Text returning List of Bool.
  Let out be empty list of Bool.
  Let pos be 1.
  While text_has s at pos.
    Let ch be char_code of s at pos.
    If ch equals 49.
      Set out to list_prepend out with true.
    Done.
    If ch equals 48.
      Set out to list_prepend out with false.
    Done.
    Set pos to pos plus 1.
  Done.
  Give back list_reverse of out.
Done.

# --- 3. Exact 2-Adic Decomposition & Total Autonomous-Tape Halting Resolver ---

To decompose_two with q as Count returning DecompRes.
  Let cur be q.
  Let has_shift be false.
  Let depth be 1.
  While cur is_multiple_of 2.
    Set cur to cur quotient_by 2.
    If has_shift.
      Set depth to depth plus 1.
    Otherwise.
      Set has_shift to true.
    Done.
  Done.
  If has_shift.
    Give back choice DecompRes DecompShift with depth and cur.
  Done.
  Give back choice DecompRes DecompImmediate with cur.
Done.

To binary_order_odd with m as Count returning Count.
  # Compute exact minimal T >= 1 such that 2^T = 1 (mod m) using positive held remainders.
  # For odd m > 1: heldRem(2^k, m) = 1 iff (2^k) mod m = 1.
  Let rem be 2 held_remainder_by m.
  Let k be 1.
  While (not (rem equals 1)) and_also (k is_below m).
    Set rem to (rem times 2) held_remainder_by m.
    Set k to k plus 1.
  Done.
  Give back k.
Done.

To decide_autonomous_tape with x as Part returning HaltVerdict.
  Let q be part_den of x.
  Let dec be call decompose_two with q.
  Check dec.
    When DecompImmediate with m.
      If m equals 1.
        Give back choice HaltVerdict VerdictHaltsNow.
      Done.
      Let per be call binary_order_odd with m.
      Give back choice HaltVerdict VerdictPeriodicImmediate with m and per.
    When DecompShift with d and m.
      If m equals 1.
        Give back choice HaltVerdict VerdictHalts with d.
      Done.
      Let per be call binary_order_odd with m.
      Give back choice HaltVerdict VerdictPeriodicAfter with d and m and per.
  Done.
Done.

To run_halt_report with x as Part returning Count.
  Let verdict be call decide_autonomous_tape with x.
  Say "  ----------------------------------------------------------".
  Say ("  Autonomous Tape Fraction:  " joined_with (show x)).
  Say ("  Head Bit (x > 1/2):        " joined_with (call bit_char with (call tape_bit with x))).
  Check verdict.
    When VerdictHaltsNow.
      Say "  HALTS IMMEDIATELY:         Already at structural One (1/1)!".
      Say "  Proof Certificate:         q = 1 = 2^0 * 1 (dyadic fixed point).".
    When VerdictHalts with steps.
      Say ("  VERDICT:                   HALTS AT 1/1 in exact depth " joined_with ((show steps) joined_with "!")).
      Say ("  Proof Certificate:         q = 2^" joined_with ((show steps) joined_with " * 1 (pure dyadic -> exact finite collapse).")).
      Say "  Live Autonomous Fold Shift Trace:".
      Let cur be x.
      Let i be 1.
      While i is_at_most steps.
        Let b be call tape_bit with cur.
        Let nxt be fold of cur.
        Say ("    step " joined_with ((show i) joined_with (": " joined_with ((show cur) joined_with ("  [bit=" joined_with ((call bit_char with b) joined_with ("]  --Fold-->  " joined_with (show nxt)))))))).
        Set cur to nxt.
        Set i to i plus 1.
      Done.
      Say "    ==> HALTED AT COMPLETE ONE (1/1)!".
    When VerdictPeriodicImmediate with m and per.
      Say ("  VERDICT:                   NEVER HALTS — EXACT PERIODIC CYCLE (period " joined_with ((show per) joined_with ")!")).
      Say ("  Proof Certificate:         q = " joined_with ((show m) joined_with (" (odd core > 1), minimal ord_" joined_with ((show m) joined_with ("(2) = " joined_with (show per)))))).
      Say "  Live Autonomous Orbit Trace (returns identically):".
      Let cur be x.
      Let i be 1.
      While i is_at_most per.
        Let b be call tape_bit with cur.
        Let nxt be fold of cur.
        Say ("    cycle " joined_with ((show i) joined_with (": " joined_with ((show cur) joined_with ("  [bit=" joined_with ((call bit_char with b) joined_with ("]  --Fold-->  " joined_with (show nxt)))))))).
        Set cur to nxt.
        Set i to i plus 1.
      Done.
      Say ("    ==> EXACT RETURN TO " joined_with ((show x) joined_with " — PROVEN NEVER TO REACH 1/1!")).
    When VerdictPeriodicAfter with tr and m and per.
      Say ("  VERDICT:                   NEVER HALTS — TRANSIENT " joined_with ((show tr) joined_with (" + CYCLE PERIOD " joined_with (show per)))).
      Say ("  Proof Certificate:         q = 2^" joined_with ((show tr) joined_with (" * " joined_with ((show m) joined_with (" (odd core > 1), ord_" joined_with ((show m) joined_with ("(2) = " joined_with (show per)))))))).
      Say "  Live Autonomous Fold Trace (transient -> exact cycle):".
      Let cur be x.
      Let i be 1.
      While i is_at_most tr.
        Let b be call tape_bit with cur.
        Let nxt be fold of cur.
        Say ("    transient " joined_with ((show i) joined_with (": " joined_with ((show cur) joined_with ("  [bit=" joined_with ((call bit_char with b) joined_with ("]  --Fold-->  " joined_with (show nxt)))))))).
        Set cur to nxt.
        Set i to i plus 1.
      Done.
      Let entry be cur.
      Say ("    -- Entered Odd Core (den=" joined_with ((show m) joined_with (") at " joined_with ((show entry) joined_with " --")))).
      Let j be 1.
      While j is_at_most per.
        Let b2 be call tape_bit with cur.
        Let nxt2 be fold of cur.
        Say ("    cycle " joined_with ((show j) joined_with (":     " joined_with ((show cur) joined_with ("  [bit=" joined_with ((call bit_char with b2) joined_with ("]  --Fold-->  " joined_with (show nxt2)))))))).
        Set cur to nxt2.
        Set j to j plus 1.
      Done.
      Say ("    ==> EXACT RETURN TO " joined_with ((show entry) joined_with " — PROVEN NEVER TO REACH 1/1!")).
  Done.
  Say "  ----------------------------------------------------------".
  Give back 1.
Done.

# --- 4. Multi-State Reversible SFT Turing Machine & Certified Cycle Resolver ---

To cfg_eq with lhs as TMConfig and rhs as TMConfig returning Bool.
  Let ta be lhs's tape.
  Let tb be rhs's tape.
  Give back ((lhs's st) equals (rhs's st)) and_also ((ta's left_half) equals (tb's left_half)) and_also ((ta's right_half) equals (tb's right_half)).
Done.

To tm_step with rules as List of TMRule and cfg as TMConfig returning TMStepRes.
  Let hd be call read_head with (cfg's tape).
  Let rem be rules.
  While not (list_empty of rem).
    Let r be list_head of rem.
    Set rem to list_tail of rem.
    If ((r's cur_state) equals (cfg's st)) and_also ((r's read_bit) equals hd).
      Let written be call write_head with (cfg's tape) and (r's write_bit).
      Check (r's move).
        When TMLeft.
          Let nt be call step_left with written.
          Let nc be a new TMConfig with st (r's next_state), tape nt.
          Give back choice TMStepRes TMStepped with nc.
        When TMRight.
          Let nt be call step_right with written.
          Let nc be a new TMConfig with st (r's next_state), tape nt.
          Give back choice TMStepRes TMStepped with nc.
        When TMHaltAccept.
          Let nc be a new TMConfig with st (r's next_state), tape written.
          Give back choice TMStepRes TMAccepted with nc.
        When TMHaltReject.
          Let nc be a new TMConfig with st (r's next_state), tape written.
          Give back choice TMStepRes TMRejected with nc.
      Done.
    Done.
  Done.
  Give back choice TMStepRes TMRejected with cfg.
Done.

To find_in_hist with target as TMConfig and hist as List of HistEntry returning ParseNatRes.
  Let rem be hist.
  While not (list_empty of rem).
    Let entry be list_head of rem.
    Set rem to list_tail of rem.
    If call cfg_eq with (entry's cfg) and target.
      Give back choice ParseNatRes ParseNatOk with (entry's step_idx).
    Done.
  Done.
  Give back choice ParseNatRes ParseNatErr.
Done.

To format_tm_row with tag as Text and c as TMConfig returning Text.
  Let tp be c's tape.
  Let win be call render_tape_window with tp.
  Let s1 be tag joined_with (" | q" joined_with (show (c's st))).
  Let s2 be " | " joined_with (win joined_with " | L=").
  Let s3 be (show (tp's left_half)) joined_with (" R=" joined_with (show (tp's right_half))).
  Give back s1 joined_with (s2 joined_with s3).
Done.

To run_certified_tm with title as Text and rules as List of TMRule and init as TMConfig and budget as Count returning Count.
  Say "  ==========================================================".
  Say ("  SFT Turing Machine: " joined_with title).
  Say "  ==========================================================".
  Let cur be init.
  Let hist be empty list of HistEntry.
  # 1-based step index: step 1 is initial config; transitions occur at steps 2, 3, ...
  Let e0 be a new HistEntry with step_idx 1, cfg init.
  Set hist to list_prepend hist with e0.
  Say (call format_tm_row with "  t=start" and init).

  Let step_num be 1.
  Let running be true.
  While running and_also (step_num is_at_most budget).
    Let res be call tm_step with rules and cur.
    Check res.
      When TMAccepted with fin.
        Let tag be "  step " joined_with (show step_num).
        Say (call format_tm_row with tag and fin).
        Say ("  ==> CERTIFIED VERDICT: HALTED ACCEPT in " joined_with ((show step_num) joined_with " step(s)!")).
        Set running to false.
      When TMRejected with fin.
        Let tag be "  step " joined_with (show step_num).
        Say (call format_tm_row with tag and fin).
        Say ("  ==> CERTIFIED VERDICT: HALTED REJECT in " joined_with ((show step_num) joined_with " step(s)!")).
        Set running to false.
      When TMStepped with nxt.
        Let tag be "  step " joined_with (show step_num).
        Say (call format_tm_row with tag and nxt).
        Let next_idx be step_num plus 1.
        Let seen be call find_in_hist with nxt and hist.
        Check seen.
          When ParseNatOk with prev_idx.
            Let period be next_idx minus prev_idx.
            Say ("  ==> CERTIFIED VERDICT: PERPETUAL INFINITE LOOP (period=" joined_with ((show period) joined_with ")!")).
            Say "      Exact (state, Left, Right) configuration repeated -> PROVABLY NEVER HALTS!".
            Set running to false.
          When ParseNatErr.
            Let ne be a new HistEntry with step_idx next_idx, cfg nxt.
            Set hist to list_prepend hist with ne.
            Set cur to nxt.
            Set step_num to next_idx.
        Done.
    Done.
  Done.
  Give back 1.
Done.

To make_incrementer_rules returning List of TMRule.
  Let r2 be a new TMRule with cur_state 1, read_bit false, next_state 2, write_bit true, move (choice TMMove TMHaltAccept).
  Let r1 be a new TMRule with cur_state 1, read_bit true, next_state 1, write_bit false, move (choice TMMove TMRight).
  Let xs be empty list of TMRule.
  Set xs to list_prepend xs with r2.
  Set xs to list_prepend xs with r1.
  Give back xs.
Done.

To make_parity_rules returning List of TMRule.
  Let r6 be a new TMRule with cur_state 3, read_bit true,  next_state 4, write_bit true,  move (choice TMMove TMHaltAccept).
  Let r5 be a new TMRule with cur_state 3, read_bit false, next_state 5, write_bit false, move (choice TMMove TMHaltReject).
  Let r4 be a new TMRule with cur_state 2, read_bit true,  next_state 5, write_bit true,  move (choice TMMove TMHaltReject).
  Let r3 be a new TMRule with cur_state 2, read_bit false, next_state 4, write_bit false, move (choice TMMove TMHaltAccept).
  Let r2 be a new TMRule with cur_state 1, read_bit true,  next_state 3, write_bit true,  move (choice TMMove TMRight).
  Let r1 be a new TMRule with cur_state 1, read_bit false, next_state 2, write_bit false, move (choice TMMove TMRight).
  Let xs be empty list of TMRule.
  Set xs to list_prepend xs with r6.
  Set xs to list_prepend xs with r5.
  Set xs to list_prepend xs with r4.
  Set xs to list_prepend xs with r3.
  Set xs to list_prepend xs with r2.
  Set xs to list_prepend xs with r1.
  Give back xs.
Done.

To make_oscillator_rules returning List of TMRule.
  Let r4 be a new TMRule with cur_state 2, read_bit true,  next_state 1, write_bit false, move (choice TMMove TMLeft).
  Let r3 be a new TMRule with cur_state 2, read_bit false, next_state 1, write_bit false, move (choice TMMove TMLeft).
  Let r2 be a new TMRule with cur_state 1, read_bit true,  next_state 2, write_bit true,  move (choice TMMove TMRight).
  Let r1 be a new TMRule with cur_state 1, read_bit false, next_state 2, write_bit true,  move (choice TMMove TMRight).
  Let xs be empty list of TMRule.
  Set xs to list_prepend xs with r4.
  Set xs to list_prepend xs with r3.
  Set xs to list_prepend xs with r2.
  Set xs to list_prepend xs with r1.
  Give back xs.
Done.

To show_diagonal_boundary returning Count.
  Say "  ==========================================================".
  Say "  SFT Halting Boundary Law (SFT-COMP-CBL-HALTING-001)".
  Say "  ==========================================================".
  Say "  Why does classical Turing undecidability arise?".
  Say "  Suppose an internal predictor P claims to decide every machine".
  Say "  in an open self-referential registry containing its own".
  Say "  self-negating complement (accept <-> reject):".
  Say "    * If P(self) = accept -> complement loops forever (contradiction).".
  Say "    * If P(self) = reject -> complement halts immediately (contradiction).".
  Say "  SFT formally proves BOTH halves at zero axioms:".
  Say "    1. Unbounded self-negating internal predictors are structurally".
  Say "       excluded (HaltingBoundary.totalInternalPredictionExcluded).".
  Say "    2. Every actual positive SFT tape p/q (no infinite zero array!)".
  Say "       is 100% constructively decided: dyadic -> halts at 1/1 in".
  Say "       exact depth a; non-dyadic -> exact cycle ord_m(2) forever!".
  Say "    3. Every reversible SFT Turing machine cycle is certified".
  Say "       perpetually non-halting for all t in N (tmRunCertified_sound).".
  Give back 1.
Done.

# --- 5. Interactive Modes for ErnosLabs.com ---

To mode_encode returning Count.
  Say "".
  Say "  [ENCODE TAPE] Enter bits (e.g. 1101110, or Enter for 1101110):".
  Let raw be read_line.
  Let input_str be raw.
  If text_empty of raw.
    Set input_str to "1101110".
  Done.
  Let bs be call parse_bit_string with input_str.
  If list_empty of bs.
    Say "  Please enter at least one bit (0 or 1). Using 1101110.".
    Set bs to call parse_bit_string with "1101110".
  Done.
  Let frac be call encode_bits with bs.
  Say ("  Encoded entire tape into ONE exact SFT Part: " joined_with (show frac)).
  Let ok be call run_halt_report with frac.
  Give back 1.
Done.

To mode_halt returning Count.
  Say "".
  Say "  [HALTING RESOLVER] Enter positive numerator p (e.g. 3 for 3/20):".
  Let p_raw be read_line.
  Let p_res be call parse_pos_count with p_raw.
  Check p_res.
    When ParseNatErr.
      Say "  SFT Guard: numerator must be a strictly positive Count (1, 2, 3, ...; no zero!).".
      Give back 1.
    When ParseNatOk with p.
      Say "  Enter positive denominator q >= p (e.g. 20 for 3/20):".
      Let q_raw be read_line.
      Let q_res be call parse_pos_count with q_raw.
      Check q_res.
        When ParseNatErr.
          Say "  SFT Guard: denominator must be a strictly positive Count (1, 2, 3, ...).".
          Give back 1.
        When ParseNatOk with q.
          If p is_above q.
            Say "  SFT Part Guard: numerator p must not exceed denominator q (0 < p/q <= 1).".
            Give back 1.
          Done.
          Let frac be make_part p over q.
          Let ok be call run_halt_report with frac.
          Give back 1.
      Done.
  Done.
Done.

To mode_tape returning Count.
  Say "".
  Say "  [REVERSIBLE 2-FRACTION TAPE SANDBOX]".
  Say "  Controls: r (right), l (left), 1 (write 1), 0 (write 0), back (menu)".
  Let t be call empty_tape.
  Let active be true.
  While active.
    Say ("  " joined_with ((call render_tape_window with t) joined_with ("  |  L=" joined_with ((show (t's left_half)) joined_with ("  R=" joined_with (show (t's right_half))))))).
    Say "  Tape [r/l/1/0/back]>".
    Let cmd be read_line.
    If (cmd equals "r") or_else (cmd equals "right").
      Set t to call step_right with t.
      Say "  >> Moved head RIGHT (exact Fold on R, preimage push on L).".
    Otherwise.
      If (cmd equals "l") or_else (cmd equals "left").
        Set t to call step_left with t.
        Say "  >> Moved head LEFT (exact Fold pop on L, preimage push on R).".
      Otherwise.
        If cmd equals "1".
          Set t to call write_head with t and true.
          Say "  >> Wrote [1] at head cell.".
        Otherwise.
          If cmd equals "0".
            Set t to call write_head with t and false.
            Say "  >> Wrote [0] at head cell.".
          Otherwise.
            Set active to false.
          Done.
        Done.
      Done.
    Done.
  Done.
  Give back 1.
Done.

To run_machine_choice with pick as Text returning Count.
  Let one_p be part 1 over 1.
  If pick equals "1".
    Let rules be call make_incrementer_rules.
    Let bs be call parse_bit_string with "110".
    Let init_t be a new TapeReg with left_half one_p, right_half (call encode_bits with bs).
    Let init_c be a new TMConfig with st 1, tape init_t.
    Let ok be call run_certified_tm with "Binary Incrementer on [1,1,0] (R=7/8)" and rules and init_c and 20.
    Give back 1.
  Done.
  If pick equals "2".
    Let rules be call make_parity_rules.
    Let bs1 be call parse_bit_string with "11".
    Let init1 be a new TMConfig with st 1, tape (a new TapeReg with left_half one_p, right_half (call encode_bits with bs1)).
    Let ok1 be call run_certified_tm with "Even-Ones Recognizer on [1,1] (even)" and rules and init1 and 10.
    Let bs2 be call parse_bit_string with "10".
    Let init2 be a new TMConfig with st 1, tape (a new TapeReg with left_half one_p, right_half (call encode_bits with bs2)).
    Let ok2 be call run_certified_tm with "Even-Ones Recognizer on [1,0] (odd)" and rules and init2 and 10.
    Give back 1.
  Done.
  If pick equals "3".
    Let rules be call make_oscillator_rules.
    Let init_c be a new TMConfig with st 1, tape (call empty_tape).
    Let ok be call run_certified_tm with "2-State Autonomous Oscillator on (1/1, 1/1)" and rules and init_c and 20.
    Give back 1.
  Done.
  Let ok be call show_diagonal_boundary.
  Give back 1.
Done.

To mode_machine returning Count.
  Say "".
  Say "  [AUTONOMOUS TURING MACHINES] Choose 1..4:".
  Say "    1 : Binary Incrementer (HALTS ACCEPT in 3 steps)".
  Say "    2 : Even-Ones Parity Recognizer (HALTS ACCEPT & REJECT)".
  Say "    3 : 2-State Perpetual Oscillator (CERTIFIED INFINITE LOOP!)".
  Say "    4 : Diagonal Self-Negation Boundary (SFT-COMP-CBL-HALTING-001)".
  Say "  Machine [1/2/3/4]>".
  Let pick be read_line.
  Let ok be call run_machine_choice with pick.
  Give back 1.
Done.

To mode_tour returning Count.
  Say "".
  Say "  >>> GUIDED TOUR: ALL 4 AUTONOMOUS TAPE & HALTING PROOFS <<<".
  Say "".
  Say "  [PROOF 1/4] Single-Fraction Tape Encoding: [1,1,0,1,1,1,0] -> 111/128".
  Let bs be call parse_bit_string with "1101110".
  Let t111 be call encode_bits with bs.
  Let ok1 be call run_halt_report with t111.

  Say "".
  Say "  [PROOF 2/4] Non-Dyadic Autonomous Tape: 3/20 (2^2 * 5 -> transient 2, period 4)".
  Let ok2 be call run_halt_report with (part 3 over 20).

  Say "".
  Say "  [PROOF 3/4] Reversible 2-Fraction Tape Round-Trip (step_left o step_right = id)".
  Let r0 be a new TapeReg with left_half (part 1 over 1), right_half (part 5 over 8).
  Let r1 be call step_right with r0.
  Let r2 be call step_right with r1.
  Let r_back be call step_left with (call step_left with r2).
  Say ("    Start (R=5/8):    " joined_with ((call render_tape_window with r0) joined_with (" | L=" joined_with ((show (r0's left_half)) joined_with (" R=" joined_with (show (r0's right_half))))))).
  Say ("    After 1 Right:    " joined_with ((call render_tape_window with r1) joined_with (" | L=" joined_with ((show (r1's left_half)) joined_with (" R=" joined_with (show (r1's right_half))))))).
  Say ("    After 2 Rights:   " joined_with ((call render_tape_window with r2) joined_with (" | L=" joined_with ((show (r2's left_half)) joined_with (" R=" joined_with (show (r2's right_half))))))).
  Say ("    After 2 Lefts:    " joined_with ((call render_tape_window with r_back) joined_with (" | L=" joined_with ((show (r_back's left_half)) joined_with (" R=" joined_with (show (r_back's right_half))))))).
  Say ("    Exact (L,R) match?" joined_with (" " joined_with (show (((r_back's left_half) equals (r0's left_half)) and_also ((r_back's right_half) equals (r0's right_half)))))).

  Say "".
  Say "  [PROOF 4/4] Multi-State SFT Turing Machines & Halting Boundary".
  Let m1 be call run_machine_choice with "1".
  Let m3 be call run_machine_choice with "3".
  Let m4 be call run_machine_choice with "4".
  Give back 1.
Done.

To show_menu returning Count.
  Say "  Choose a mode:".
  Say "    tour    (a) : Guided 1-click walkthrough of all 4 proofs".
  Say "    encode  (e) : Encode any bit string into ONE exact fraction".
  Say "    halt    (h) : Run SFT Halting Resolver on any fraction p/q".
  Say "    tape    (t) : Drive the reversible 2-fraction tape (L, R)".
  Say "    machine (m) : Run certified SFT Turing machines (halt & loop)".
  Say "    quit    (q) : Exit".
  Give back 1.
Done.

To main returning Count.
  Say "================================================================".
  Say "  SFT AUTONOMOUS TURING TAPE & HALTING RESOLVER (FoldProse v2)  ".
  Say "  Zero Axioms | Zero '0' | Zero Floats | Exact SFT Parts Only   ".
  Say "================================================================".
  Say "  No infinite zero tape. No head pointer. One fraction p/q IS".
  Say "  the tape, Fold F(x) shifts it, and 2-adic structure decides".
  Say "  halting vs. periodic cycle with zero classical axioms.".
  Say "".
  Let sm be call show_menu.

  Let active be true.
  While active.
    Say "".
    Say "  Command [tour/encode/halt/tape/machine/help/quit]>".
    Let cmd be read_line.
    If (cmd equals "tour") or_else (cmd equals "a").
      Let ok be call mode_tour.
    Otherwise.
      If (cmd equals "encode") or_else (cmd equals "e").
        Let ok be call mode_encode.
      Otherwise.
        If (cmd equals "halt") or_else (cmd equals "h").
          Let ok be call mode_halt.
        Otherwise.
          If (cmd equals "tape") or_else (cmd equals "t").
            Let ok be call mode_tape.
          Otherwise.
            If (cmd equals "machine") or_else (cmd equals "m").
              Let ok be call mode_machine.
            Otherwise.
              If (cmd equals "help") or_else (cmd equals "?").
                Let ok be call show_menu.
              Otherwise.
                If (cmd equals "quit") or_else (cmd equals "q") or_else (text_empty of cmd).
                  Set active to false.
                Otherwise.
                  Say ("  Unknown command: " joined_with cmd).
                  Let ok be call show_menu.
                Done.
              Done.
            Done.
          Done.
        Done.
      Done.
    Done.
  Done.
  Say "  Goodbye from the SFT Autonomous Turing Tape!".
  Give back 1.
Done.
