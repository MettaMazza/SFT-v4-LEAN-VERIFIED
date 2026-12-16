# FoldProse Flagship Demo 2: Fold Labyrinth — Path to the One (Version 2.0)
# Playable Interactive SFT Puzzle Game for ErnosLabs.com
# Written 100% in Plain-English Fluid Prose — Zero Axioms | Zero '0' | Zero Floats

A Chamber has id as Count, title as Text, start_pos as Part, goal_pos as Part, par as Count, lore as Text, hint_txt as Text, insight as Text.

A MoveCmd can be CmdFold, or CmdLower, or CmdUpper, or CmdMirror, or CmdProbe, or CmdHint, or CmdReset, or CmdHelp, or CmdQuit, or CmdUnknown with raw as Text.

A TurnOutcome can be Continue with next_pos as Part and used_step as Bool, or Cleared, or ResetChamber, or QuitGame.

To parse_cmd with raw as Text returning MoveCmd.
  If (raw equals "fold") or_else (raw equals "f").
    Give back choice MoveCmd CmdFold.
  Done.
  If (raw equals "lower") or_else (raw equals "l").
    Give back choice MoveCmd CmdLower.
  Done.
  If (raw equals "upper") or_else (raw equals "u").
    Give back choice MoveCmd CmdUpper.
  Done.
  If (raw equals "mirror") or_else (raw equals "m").
    Give back choice MoveCmd CmdMirror.
  Done.
  If (raw equals "probe") or_else (raw equals "p").
    Give back choice MoveCmd CmdProbe.
  Done.
  If (raw equals "hint") or_else (raw equals "i").
    Give back choice MoveCmd CmdHint.
  Done.
  If (raw equals "reset") or_else (raw equals "r").
    Give back choice MoveCmd CmdReset.
  Done.
  If (raw equals "help") or_else (raw equals "h") or_else (raw equals "?").
    Give back choice MoveCmd CmdHelp.
  Done.
  If (raw equals "quit") or_else (raw equals "q") or_else (text_empty of raw).
    Give back choice MoveCmd CmdQuit.
  Done.
  Give back choice MoveCmd CmdUnknown with raw.
Done.

To render_map with pos as Part and goal as Part returning Text.
  Let cells be empty list of Text.
  Set cells to list_prepend cells with "[".
  Let i be 1.
  While i is_at_most 16.
    Let hi be make_part i over 16.
    Let lo_ok be true.
    If i is_above 1.
      Let prev be make_part (i minus 1) over 16.
      Set lo_ok to pos is_above prev.
    Done.
    Let at_pos be lo_ok and_also (pos is_at_most hi).

    Let goal_lo_ok be true.
    If i is_above 1.
      Let gprev be make_part (i minus 1) over 16.
      Set goal_lo_ok to goal is_above gprev.
    Done.
    Let at_goal be goal_lo_ok and_also (goal is_at_most hi).

    Let sym be "-".
    If i equals 8.
      Set sym to "|".
    Done.
    If at_goal.
      Set sym to "*".
    Done.
    If at_pos.
      Set sym to "@".
    Done.
    If at_pos and_also at_goal.
      Set sym to "#".
    Done.
    Set cells to list_prepend cells with sym.
    Set i to i plus 1.
  Done.
  Set cells to list_prepend cells with "]".
  Give back text_join of (list_reverse of cells).
Done.

To show_next_preview with pos as Part returning Count.
  Let f_nxt be fold of pos.
  Let l_nxt be lower_preimage of pos.
  Let u_nxt be upper_preimage of pos.
  Let mir_txt be "GUARDED(1/1)".
  If is_proper of pos.
    Set mir_txt to show (mirror of pos).
  Done.
  Say ("  Moves: [f] fold->" joined_with ((show f_nxt) joined_with ("  [l] lower->" joined_with ((show l_nxt) joined_with ("  [u] upper->" joined_with ((show u_nxt) joined_with ("  [m] mirror->" joined_with mir_txt))))))).
  Give back 1.
Done.

To show_probe with pos as Part and goal as Part returning Count.
  Let folded be fold of pos.
  Let lo be lower_preimage of pos.
  Let hi be upper_preimage of pos.
  Say "  --- Exact SFT Fibre Probe ---".
  Say ("  Current Part x:         " joined_with (show pos)).
  Say ("  Tape Head Bit (x>1/2):  " joined_with (show (pos is_above (part 1 over 2)))).
  Say ("  Fold F(x):              " joined_with (show folded)).
  Say ("  Lower preimage (x/2):   " joined_with (show lo)).
  Say ("  Upper preimage (x+1)/2: " joined_with (show hi)).
  If is_proper of pos.
    Say ("  Riemann mirror (1-x):   " joined_with (show (mirror of pos))).
  Otherwise.
    Say "  Riemann mirror (1-x):   FORBIDDEN at 1/1 (There Is No Nothing)".
  Done.
  If pos equals goal.
    Say "  Distance to goal:       UNISON (exact match!)".
  Otherwise.
    If pos is_above goal.
      Let dist be take goal from pos.
      Say ("  Exact gap (pos - goal): " joined_with (show dist)).
    Otherwise.
      Let dist2 be take pos from goal.
      Say ("  Exact gap (goal - pos): " joined_with (show dist2)).
    Done.
  Done.
  Give back 1.
Done.

To show_help returning Count.
  Say "  How to Play (type just 1 letter or the full word):".
  Say "    f / fold   : Apply SFT Fold F(x) — doubles x (and casts out 1 if > 1/2)".
  Say "    l / lower  : Unfold to lower fibre x/2".
  Say "    u / upper  : Unfold to upper fibre (x+1)/2".
  Say "    m / mirror : Reflect across 1/2 (1 - x; blocked at 1/1 so zero never appears)".
  Say "    i / hint   : Get a mathematical hint for this chamber".
  Say "    p / probe  : Inspect exact fibres, tape bit, and guarded gap".
  Say "    r / reset  : Restart this chamber   |   q / quit : Exit".
  Give back 1.
Done.

To apply_turn with ch as Chamber and pos as Part and cmd as MoveCmd returning TurnOutcome.
  Let goal be ch's goal_pos.
  Check cmd.
    When CmdFold.
      Let nxt be fold of pos.
      Say ("  >> Fold: " joined_with ((show pos) joined_with (" -> " joined_with (show nxt)))).
      If nxt equals goal.
        Give back choice TurnOutcome Cleared.
      Done.
      Give back choice TurnOutcome Continue with nxt and true.
    When CmdLower.
      Let nxt be lower_preimage of pos.
      Say ("  >> Lower Preimage: " joined_with ((show pos) joined_with (" -> " joined_with (show nxt)))).
      If nxt equals goal.
        Give back choice TurnOutcome Cleared.
      Done.
      Give back choice TurnOutcome Continue with nxt and true.
    When CmdUpper.
      Let nxt be upper_preimage of pos.
      Say ("  >> Upper Preimage: " joined_with ((show pos) joined_with (" -> " joined_with (show nxt)))).
      If nxt equals goal.
        Give back choice TurnOutcome Cleared.
      Done.
      Give back choice TurnOutcome Continue with nxt and true.
    When CmdMirror.
      If is_proper of pos.
        Let nxt be mirror of pos.
        Say ("  >> Riemann Mirror: " joined_with ((show pos) joined_with (" -> " joined_with (show nxt)))).
        If nxt equals goal.
          Give back choice TurnOutcome Cleared.
        Done.
        Give back choice TurnOutcome Continue with nxt and true.
      Otherwise.
        Say "  !! SFT Positivity Guard: mirror of 1/1 is forbidden (There Is No Nothing).".
        Give back choice TurnOutcome Continue with pos and false.
      Done.
    When CmdProbe.
      Let ok be call show_probe with pos and goal.
      Give back choice TurnOutcome Continue with pos and false.
    When CmdHint.
      Say ("  [HINT] " joined_with (ch's hint_txt)).
      Give back choice TurnOutcome Continue with pos and false.
    When CmdReset.
      Say "  >> Resetting chamber to starting exact Part...".
      Give back choice TurnOutcome ResetChamber.
    When CmdHelp.
      Let ok be call show_help.
      Give back choice TurnOutcome Continue with pos and false.
    When CmdQuit.
      Give back choice TurnOutcome QuitGame.
    When CmdUnknown with raw.
      Say ("  ?? Unknown command: " joined_with (raw joined_with "  (try f, l, u, m, i, p, r, or q)")).
      Give back choice TurnOutcome Continue with pos and false.
  Done.
Done.

To play_chamber with ch as Chamber returning Count.
  Say "".
  Say ("=== Chamber " joined_with ((show (ch's id)) joined_with (" of 4: " joined_with ((ch's title) joined_with " ===")))).
  Say (ch's lore).
  Say ("  Start: " joined_with ((show (ch's start_pos)) joined_with ("   Goal: " joined_with ((show (ch's goal_pos)) joined_with ("   Par: " joined_with ((show (ch's par)) joined_with " move(s)")))))).

  Let pos be ch's start_pos.
  Let trail be show pos.
  Let step_num be 1.
  Let active be true.
  Let earned be 1.

  While active.
    Let bar be call render_map with pos and (ch's goal_pos).
    Say "  0       1/2       1".
    Say ("  " joined_with (bar joined_with ("  YOU=" joined_with ((show pos) joined_with ("  GOAL=" joined_with ((show (ch's goal_pos)) joined_with ("  Turn " joined_with (show step_num)))))))).
    Say ("  Path:  " joined_with trail).
    Let pv be call show_next_preview with pos.
    Say "  Action [f/l/u/m | i=hint | p=probe | r=reset | q=quit]>".
    Let line be read_line.
    Let cmd be call parse_cmd with line.
    Let outcome be call apply_turn with ch and pos and cmd.
    Check outcome.
      When Continue with next_pos and used_step.
        Set pos to next_pos.
        If used_step.
          Set trail to trail joined_with (" -> " joined_with (show next_pos)).
          Set step_num to step_num plus 1.
        Done.
      When Cleared.
        Set trail to trail joined_with (" -> " joined_with (show (ch's goal_pos))).
        Say ("  *** CHAMBER " joined_with ((show (ch's id)) joined_with (" CLEARED in " joined_with ((show step_num) joined_with " move(s)! ***")))).
        Say ("  Winning Path: " joined_with trail).
        Say ("  SFT Insight:  " joined_with (ch's insight)).
        If step_num is_at_most (ch's par).
          Say "  *** PAR-OPTIMAL SFT PATH! (+10 Resonance) ***".
          Set earned to 10.
        Otherwise.
          Say "  *** Chamber conquered! (+5 Resonance) ***".
          Set earned to 5.
        Done.
        Set active to false.
      When ResetChamber.
        Set pos to ch's start_pos.
        Set trail to show pos.
        Set step_num to 1.
      When QuitGame.
        Set earned to 1.
        Set active to false.
    Done.
  Done.
  Give back earned.
Done.

To make_chambers returning List of Chamber.
  Let c1 be a new Chamber with
    id 1,
    title "The Binary Awakening",
    start_pos (part 5 over 8),
    goal_pos (part 1 over 1),
    par 3,
    lore "  Dyadic fractions (denominator 2^k) collapse straight to Complete One (1/1).",
    hint_txt "Try pressing 'f' (fold) three times: 5/8 -> 1/4 -> 1/2 -> 1/1!",
    insight "Every dyadic fraction p/2^k halts at 1/1 in exact depth k (dyadic_halts_at_one).".

  Let c2 be a new Chamber with
    id 2,
    title "The Riemann Mirror Vault",
    start_pos (part 3 over 8),
    goal_pos (part 7 over 8),
    par 2,
    lore "  Jump from the lower half into the upper vault using Fold and an upper fibre.",
    hint_txt "First 'f' (fold) doubles 3/8 to 3/4, then 'u' (upper) lifts 3/4 to 7/8!",
    insight "Fold + Upper Preimage navigates exact dyadic levels without any floats.".

  Let c3 be a new Chamber with
    id 3,
    title "The Periodic Fibre Sanctum",
    start_pos (part 1 over 3),
    goal_pos (part 5 over 6),
    par 2,
    lore "  Odd denominators orbit forever under Fold (1/3 <-> 2/3) and NEVER reach 1/1!",
    hint_txt "Flip across 1/2 with 'm' (mirror: 1/3 -> 2/3), then 'u' (upper: 2/3 -> 5/6)!",
    insight "Non-dyadic parts never halt under Fold (nonDyadic_never_halts_at_one); unfolding introduces a 2-adic shift!".

  Let c4 be a new Chamber with
    id 4,
    title "The Autonomous Tape Lock",
    start_pos (part 7 over 16),
    goal_pos (part 1 over 1),
    par 4,
    lore "  The 4-bit autonomous tape [0,1,1,0] is encoded in ONE fraction: 7/16. Shift it to 1/1!",
    hint_txt "Press 'f' (fold) four times to shift all 4 tape bits autonomously into 1/1!",
    insight "One fraction p/2^n IS an autonomous Turing tape; n Folds read all n bits and halt at 1/1!".

  Let xs be empty list of Chamber.
  Set xs to list_prepend xs with c4.
  Set xs to list_prepend xs with c3.
  Set xs to list_prepend xs with c2.
  Set xs to list_prepend xs with c1.
  Give back xs.
Done.

To main returning Count.
  Say "========================================================".
  Say "      FOLD LABYRINTH: PATH TO THE ONE (SFT v4, v2.0)    ".
  Say "   Written 100% in FoldProse | Zero Floats | Zero '0'   ".
  Say "========================================================".
  Say "  Legend: @ = you, * = goal, | = 1/2 axis, # = unison".
  Let h be call show_help.

  Let chambers be call make_chambers.
  Let remaining be chambers.
  Let score be 1.
  Let cleared_all be true.

  While (not (list_empty of remaining)) and_also cleared_all.
    Let ch be list_head of remaining.
    Set remaining to list_tail of remaining.
    Let pts be call play_chamber with ch.
    If pts equals 1.
      Set cleared_all to false.
    Otherwise.
      Set score to score plus pts.
    Done.
  Done.

  Say "".
  If cleared_all.
    Say "========================================================".
    Say "   VICTORY! YOU MASTERED ALL 4 SFT FOLD CHAMBERS!       ".
    Say ("   Final Exact SFT Resonance Score: " joined_with ((show score) joined_with " / 41 (Par-Optimal!)")).
    Say "========================================================".
  Otherwise.
    Say ("  Journey paused. Current Exact SFT Score: " joined_with (show score)).
  Done.
  Give back score.
Done.
