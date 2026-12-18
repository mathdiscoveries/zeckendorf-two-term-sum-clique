/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import ZeckendorfTwoTermSumClique

/-!
# Axiom Verification Audit (`ZeckendorfTwoTermSumClique.Verify`)

Prints the Lean 4 kernel axioms used by the 68 explicitly listed public library theorems across
`ZeckendorfTwoTermSumClique`. A clean pure-kernel audit must show
ONLY Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`).
-/

-- Defs.lean (5 public theorems)
#print axioms ZeckendorfTwoTermSumClique.maxFibLe_spec
#print axioms ZeckendorfTwoTermSumClique.fibSet_sharp
#print axioms ZeckendorfTwoTermSumClique.maxFibLoop_eq_fast
#print axioms ZeckendorfTwoTermSumClique.zeckWeight_eq_fast
#print axioms ZeckendorfTwoTermSumClique.k7_exceeds_bound

-- M001.lean (6 public theorems)
#print axioms ZeckendorfTwoTermSumClique.M001.zr_maxFibLe_fib_le
#print axioms ZeckendorfTwoTermSumClique.M001.zr_zeckWeight_succ
#print axioms ZeckendorfTwoTermSumClique.M001.zr_zeckWeight_eq_zero
#print axioms ZeckendorfTwoTermSumClique.M001.zr_zeckWeight_le_one
#print axioms ZeckendorfTwoTermSumClique.M001.zr_zeckWeight_le_two
#print axioms ZeckendorfTwoTermSumClique.M001.zr_clique_sum_fib

-- M002.lean (7 public theorems)
#print axioms ZeckendorfTwoTermSumClique.M002.zr_weight_le_two_sum_fib
#print axioms ZeckendorfTwoTermSumClique.M002.zr_card_le_of_colouring
#print axioms ZeckendorfTwoTermSumClique.M002.zr_fib_index_lt_ten
#print axioms ZeckendorfTwoTermSumClique.M002.zr_mem_W10
#print axioms ZeckendorfTwoTermSumClique.M002.zrCol8Check_true
#print axioms ZeckendorfTwoTermSumClique.M002.zrCol8_proper
#print axioms ZeckendorfTwoTermSumClique.M002.zr_clique_bound_eight

-- M003.lean (8 public theorems)
#print axioms ZeckendorfTwoTermSumClique.M003.zr_fib_lt_of_fib_lt
#print axioms ZeckendorfTwoTermSumClique.M003.zr_not_fib_between
#print axioms ZeckendorfTwoTermSumClique.M003.zr_fib_of_two
#print axioms ZeckendorfTwoTermSumClique.M003.zr_fib_of_three
#print axioms ZeckendorfTwoTermSumClique.M003.zr_top_index
#print axioms ZeckendorfTwoTermSumClique.M003.zr_sub_top_isFib
#print axioms ZeckendorfTwoTermSumClique.M003.zr_fib_diff_three
#print axioms ZeckendorfTwoTermSumClique.M003.zr_fib_diff_one

-- M004.lean (3 public theorems)
#print axioms ZeckendorfTwoTermSumClique.M004.zr_canon_top
#print axioms ZeckendorfTwoTermSumClique.M004.zr_sporadic_location
#print axioms ZeckendorfTwoTermSumClique.M004.sporadic_card_le_three

-- M005.lean (1 public theorem)
#print axioms ZeckendorfTwoTermSumClique.M005.regular_at_card_le

-- M006.lean (18 public theorems)
#print axioms ZeckendorfTwoTermSumClique.M006.zr_range_of_check
#print axioms ZeckendorfTwoTermSumClique.M006.zr_proper_of_check
#print axioms ZeckendorfTwoTermSumClique.M006.zrW9_mem
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol9_check
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol9_range
#print axioms ZeckendorfTwoTermSumClique.M006.level_colouring_nine
#print axioms ZeckendorfTwoTermSumClique.M006.zrW10_mem
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol10_check
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol10_range
#print axioms ZeckendorfTwoTermSumClique.M006.level_colouring_ten
#print axioms ZeckendorfTwoTermSumClique.M006.zrW11_mem
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol11_check
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol11_range
#print axioms ZeckendorfTwoTermSumClique.M006.level_colouring_eleven
#print axioms ZeckendorfTwoTermSumClique.M006.zrW12_mem
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol12_check
#print axioms ZeckendorfTwoTermSumClique.M006.zrCol12_range
#print axioms ZeckendorfTwoTermSumClique.M006.level_colouring_twelve

-- Main.lean (20 public theorems)
#print axioms ZeckendorfTwoTermSumClique.isFibSum_of_zeckWeight_le_two
#print axioms ZeckendorfTwoTermSumClique.fibSumClique_card_le_seven
#print axioms ZeckendorfTwoTermSumClique.regular_at_card_le
#print axioms ZeckendorfTwoTermSumClique.regular_card_le_seven
#print axioms ZeckendorfTwoTermSumClique.sporadic_card_le_three
#print axioms ZeckendorfTwoTermSumClique.fibSum_window_rep
#print axioms ZeckendorfTwoTermSumClique.top_pair_common_card_le_ten
#print axioms ZeckendorfTwoTermSumClique.isFibSumClique_of_isZeckTwoSumClique
#print axioms ZeckendorfTwoTermSumClique.card_le_twelve_of_two_top
#print axioms ZeckendorfTwoTermSumClique.fibSumClique_card_le_of_colouring
#print axioms ZeckendorfTwoTermSumClique.level_colouring_nine
#print axioms ZeckendorfTwoTermSumClique.level_colouring_ten
#print axioms ZeckendorfTwoTermSumClique.level_colouring_eleven
#print axioms ZeckendorfTwoTermSumClique.level_colouring_twelve
#print axioms ZeckendorfTwoTermSumClique.small_level_colouring
#print axioms ZeckendorfTwoTermSumClique.fibSumClique_card_le_small
#print axioms ZeckendorfTwoTermSumClique.isFibSumClique_filter_lt
#print axioms ZeckendorfTwoTermSumClique.fibSumClique_card_le_large
#print axioms ZeckendorfTwoTermSumClique.fibSumClique_card_le
#print axioms ZeckendorfTwoTermSumClique.zeckendorf_two_term_sum_clique_bound
