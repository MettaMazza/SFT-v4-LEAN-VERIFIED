# FoldProse Flagship Demo 1: Interactive Welcome & Live SFT Lab
# 100% Plain-English Fluid Prose — Zero Axioms | Zero '0' | Zero Floats | Zero Signed Negatives
# Designed for ErnosLabs.com (instant showcase + optional interactive sandbox)

A FibrePair has lower as Part, upper as Part.

A ParseCountRes can be ParseOk with num as Count, or ParseErr.

To find_fibres with target as Part returning FibrePair.
  Let lo be lower_preimage of target.
  Let hi be upper_preimage of target.
  Give back a new FibrePair with lower lo, upper hi.
Done.

To parse_count with txt as Text returning ParseCountRes.
  If text_empty of txt.
    Give back choice ParseCountRes ParseErr.
  Done.
  Let c1 be char_code of txt at 1.
  If (c1 is_below 49) or_else (c1 is_above 57).
    Give back choice ParseCountRes ParseErr.
  Done.
  Let acc be c1 minus 48.
  Let idx be 2.
  While text_has txt at idx.
    Let ch be char_code of txt at idx.
    If (ch is_below 48) or_else (ch is_above 57).
      Give back choice ParseCountRes ParseErr.
    Done.
    Let scaled be acc times 10.
    If ch equals 48.
      Set acc to scaled.
    Otherwise.
      Set acc to scaled plus (ch minus 48).
    Done.
    Set idx to idx plus 1.
  Done.
  Give back choice ParseCountRes ParseOk with acc.
Done.

To show_part_lab with target as Part returning Count.
  Let fib be call find_fibres with target.
  Let folded be fold of target.
  Say "  --------------------------------------------------".
  Say ("  Exact SFT Part x:         " joined_with (show target)).
  Say ("  Fold F(x):                " joined_with (show folded)).
  Say ("  Lower preimage (x/2):     " joined_with (show (fib's lower))).
  Say ("  Upper preimage (x+1)/2:   " joined_with (show (fib's upper))).
  If is_proper of target.
    Say ("  Riemann mirror (1 - x):   " joined_with (show (mirror of target))).
  Otherwise.
    Say "  Riemann mirror (1 - x):   GUARDED AT 1/1 (SFT forbids zero!)".
  Done.
  # Quick halting / periodic classification by removing factors of 2 from denominator
  Let q be part_den of target.
  Let odd_core be q.
  Let has_shift be false.
  Let depth be 1.
  While odd_core is_multiple_of 2.
    Set odd_core to odd_core quotient_by 2.
    If has_shift.
      Set depth to depth plus 1.
    Otherwise.
      Set has_shift to true.
    Done.
  Done.
  If odd_core equals 1.
    If has_shift.
      Say ("  Autonomous Tape Verdict:  HALTS AT 1/1 in " joined_with ((show depth) joined_with " Fold step(s)!")).
    Otherwise.
      Say "  Autonomous Tape Verdict:  ALREADY AT COMPLETE ONE (1/1)!".
    Done.
  Otherwise.
    Say ("  Autonomous Tape Verdict:  PERIODIC ORBIT (odd core " joined_with ((show odd_core) joined_with ", never reaches 1/1!)")).
  Done.
  Say "  --------------------------------------------------".
  Give back 1.
Done.

To prompt_part returning Part.
  Say "  Enter positive numerator p (e.g. 3 for 3/8):".
  Let p_raw be read_line.
  Let pr be call parse_count with p_raw.
  Check pr.
    When ParseErr.
      Say "  (Using default 3/8 — SFT counts are strictly positive 1, 2, 3, ...)".
      Give back part 3 over 8.
    When ParseOk with p.
      Say "  Enter positive denominator q >= p (e.g. 8 for 3/8):".
      Let q_raw be read_line.
      Let qr be call parse_count with q_raw.
      Check qr.
        When ParseErr.
          Say "  (Using default 3/8 — denominator must be a positive Count)".
          Give back part 3 over 8.
        When ParseOk with q.
          If p is_above q.
            Say "  (SFT Part requires p <= q; using default 3/8)".
            Give back part 3 over 8.
          Done.
          Give back make_part p over q.
      Done.
  Done.
Done.

To show_welcome_showcase returning Count.
  Say "========================================================".
  Say "    Hello, World! Welcome to FoldProse (SFT v4, v2.0)   ".
  Say "   Zero Axioms | Self-Hosting | Plain-English SFT Lab   ".
  Say "========================================================".
  Say "".
  Say "  [1] Exact Fold & 2-Fibre Preimages (no floats!):".
  Let half be part 1 over 2.
  Let fibres be call find_fibres with half.
  Say ("      Target exact Part:      " joined_with (show half)).
  Say ("      Lower / Upper fibres:   " joined_with ((show (fibres's lower)) joined_with (" and " joined_with (show (fibres's upper))))).
  Say ("      Fold of both fibres:    " joined_with ((show (fold of (fibres's lower))) joined_with (" and " joined_with (show (fold of (fibres's upper)))))).
  Say "".
  Say "  [2] Riemann Mirror & Guarded Take (no semantic zero!):".
  Say ("      mirror of 1/4:          " joined_with (show (mirror of (fibres's lower)))).
  Say ("      take 1/4 from 3/4:      " joined_with (show (take (fibres's lower) from (fibres's upper)))).
  Say "".
  Say "  [3] Oriented FoldScalar Cancellation & Exact SFT Physics:".
  Let fwd be forward (ratio 1 over 2).
  Let cancelled be fwd minus fwd.
  Say ("      forward(1/2) - fwd(1/2): " joined_with ((show cancelled) joined_with ("  (is_empty_one = " joined_with ((show (is_empty_one of cancelled)) joined_with ")")))).
  Let alpha_inv be ratio 503846395469 over 3676744786.
  Let alpha_whole be (ratio_num of alpha_inv) quotient_by (ratio_den of alpha_inv).
  Let alpha_rem be (ratio_num of alpha_inv) held_remainder_by (ratio_den of alpha_inv).
  Say ("      Exact SFT alpha^-1:     " joined_with (show alpha_inv)).
  Say ("      Integer quotient / rem: " joined_with ((show alpha_whole) joined_with (" (held rem " joined_with ((show alpha_rem) joined_with ")")))).
  Say "".
  Say "  [4] Autonomous SFT Tape Preview:".
  Let t1 be part 5 over 8.
  Let t2 be fold of t1.
  Let t3 be fold of t2.
  Let t4 be fold of t3.
  Say ("      Dyadic 5/8 halts:       " joined_with ((show t1) joined_with (" -> " joined_with ((show t2) joined_with (" -> " joined_with ((show t3) joined_with (" -> " joined_with (show t4)))))))).
  Let o1 be part 1 over 3.
  Let o2 be fold of o1.
  Let o3 be fold of o2.
  Say ("      Odd-core 1/3 orbits:    " joined_with ((show o1) joined_with (" -> " joined_with ((show o2) joined_with (" -> " joined_with ((show o3) joined_with " (period 2!)")))))).
  Give back 1.
Done.

To main returning Count.
  Let ok be call show_welcome_showcase.
  Say "".
  Say "  Try Live SFT Sandbox! Type: inspect (i) | cancel (c) | quit (q)".

  Let active be true.
  While active.
    Say "  FoldProse [inspect/cancel/quit]>".
    Let cmd be read_line.
    If (cmd equals "inspect") or_else (cmd equals "i") or_else (cmd equals "fold") or_else (cmd equals "f").
      Let target be call prompt_part.
      Let done_lab be call show_part_lab with target.
    Otherwise.
      If (cmd equals "cancel") or_else (cmd equals "c").
        Let target be call prompt_part.
        Let rat be part_to_ratio of target.
        Let f_sc be forward rat.
        Let c_sc be counter rat.
        Let sum_sc be f_sc plus c_sc.
        Say ("  >> forward(" joined_with ((show rat) joined_with (") plus counter(" joined_with ((show rat) joined_with (") = " joined_with (show sum_sc)))))).
        Say ("  >> Exact zero-free cancellation: is_empty_one = " joined_with (show (is_empty_one of sum_sc))).
      Otherwise.
        If (cmd equals "quit") or_else (cmd equals "q") or_else (text_empty of cmd).
          Set active to false.
        Otherwise.
          Say "  Commands: inspect (i) to test any fraction | cancel (c) for scalar cancellation | quit (q)".
        Done.
      Done.
    Done.
  Done.
  Say "  Thanks for exploring FoldProse at ErnosLabs.com!".
  Give back 1.
Done.
