# Comprehensive SFT Mathematics & Language Feature Parity Test

A Tree can be Leaf with val as Count, or Branch with left as Tree and right as Tree.

To sum_tree with t as Tree returning Count.
  Check t.
    When Leaf with v.
      Give back v.
    When Branch with l and r.
      Let ls be call sum_tree with l.
      Let rs be call sum_tree with r.
      Give back ls plus rs.
  Done.
Done.

To main returning Count.
  # 1. Exact Fold fibres
  Let lo be lower_preimage of (part 1 over 2).
  Let hi be upper_preimage of (part 1 over 2).
  Say ("fibres=" joined_with ((show lo) joined_with ("," joined_with (show hi)))).
  Say ("fold_lo=" joined_with (show (fold of lo))).
  Say ("fold_hi=" joined_with (show (fold of hi))).

  # 2. Exact binary transient depth for 5/8 -> 1/4 -> 1/2 -> 1/1
  Let p be part 5 over 8.
  Let steps be 1.
  While is_proper of p.
    Set p to fold of p.
    Set steps to steps plus 1.
  Done.
  Say ("depth_5_8=" joined_with (show (steps minus 1))).

  # 3. Exact Riemann mirror involution on 3/7
  Let x be part 3 over 7.
  Let m1 be mirror of x.
  Let m2 be mirror of m1.
  Say ("mirror_involution=" joined_with (show (m2 equals x))).

  # 4. Exact SFT alpha^-1
  Let ainv be ratio 503846395469 over 3676744786.
  Say ("alpha_inv=" joined_with (show ainv)).

  # 5. Oriented FoldScalar cancellation
  Let s1 be forward (ratio 3 over 5).
  Let s2 be counter (ratio 3 over 5).
  Say ("scalar_cancel=" joined_with (show (is_empty_one of (s1 plus s2)))).

  # 6. Recursive Choice AST traversal
  Let t1 be choice Tree Leaf with 7.
  Let t2 be choice Tree Leaf with 11.
  Let t3 be choice Tree Leaf with 19.
  Let root be choice Tree Branch with (choice Tree Branch with t1 and t2) and t3.
  Let total be call sum_tree with root.
  Say ("tree_sum=" joined_with (show total)).

  Give back total.
Done.
