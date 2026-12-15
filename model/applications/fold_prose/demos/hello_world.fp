# FoldProse Flagship Demo 1: Hello World & Live SFT Mathematics
# 100% Plain-English Fluid Prose — zero colons, zero indentation sensitivity,
# zero floats, zero signed ints, zero semantic zero.

A FibrePair has lower as Part, upper as Part.

To find_fibres with target as Part returning FibrePair.
  Let lo be lower_preimage of target.
  Let hi be upper_preimage of target.
  Give back a new FibrePair with lower lo, upper hi.
Done.

To main returning Count.
  Say "==================================================".
  Say "  Hello, World! Welcome to FoldProse (SFT v4)     ".
  Say "  Zero-Axiom | Self-Hosting | Plain-English SFT   ".
  Say "==================================================".

  Let half be part 1 over 2.
  Let fibres be call find_fibres with half.
  Let folded_lo be fold of (fibres's lower).
  Let folded_hi be fold of (fibres's upper).

  Say ("Target exact Part:      " joined_with (show half)).
  Say ("Lower Fold preimage:    " joined_with (show (fibres's lower))).
  Say ("Upper Fold preimage:    " joined_with (show (fibres's upper))).
  Say ("Fold of lower preimage: " joined_with (show folded_lo)).
  Say ("Fold of upper preimage: " joined_with (show folded_hi)).

  Let mirrored be mirror of (fibres's lower).
  Say ("Riemann mirror of 1/4:  " joined_with (show mirrored)).

  Let delta be take (fibres's lower) from (fibres's upper).
  Say ("Guarded Take 3/4 - 1/4: " joined_with (show delta)).

  Let fwd be forward (ratio 1 over 2).
  Let cancelled be fwd minus fwd.
  Say ("Oriented cancellation:  " joined_with (show cancelled)).
  Say ("Is empty_one:           " joined_with (show (is_empty_one of cancelled))).

  Let alpha_inv be ratio 503846395469 over 3676744786.
  Let alpha_whole be (ratio_num of alpha_inv) quotient_by (ratio_den of alpha_inv).
  Say ("Exact SFT alpha^-1:     " joined_with (show alpha_inv)).
  Say ("Integer part of alpha:  " joined_with (show alpha_whole)).

  Give back 1.
Done.
