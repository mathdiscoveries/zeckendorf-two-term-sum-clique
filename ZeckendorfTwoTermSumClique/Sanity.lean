/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import ZeckendorfTwoTermSumClique

import Mathlib.Tactic

/-!
# Hypothesis-Satisfiability Witnesses and Definition Tests (`ZeckendorfTwoTermSumClique.Sanity`)

Exercises every definition exposed by `Challenge.lean` (`maxFibLoop`, `maxFibLe`,
`zeckWeight`, `IsZeckTwoSumClique`) with affirmative and negative kernel-checked
theorems, and provides exact `∃ …, True` hypothesis-satisfiability witnesses for both
binder-bearing compared theorems (`zeckendorf_two_term_sum_clique_bound` and
`fibSet_sharp`; `k7_exceeds_bound` has zero leading binders).
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique

/-! ### Hypothesis-satisfiability witnesses for binder-bearing compared theorems -/

theorem zeckendorf_two_term_sum_clique_bound_nonvacuous :
    ∃ k : ℕ, ∃ _ : 8 ≤ k, ∃ S : Finset ℕ, ∃ _ : IsZeckTwoSumClique k S, True := by
  obtain ⟨S, hS, -⟩ := fibSet_sharp 8 (by decide)
  exact ⟨8, by decide, S, hS, trivial⟩

theorem fibSet_sharp_nonvacuous :
    ∃ k : ℕ, ∃ _ : 2 ≤ k, True :=
  ⟨2, by decide, trivial⟩

/-! ### Affirmative and negative definition tests -/

theorem sanity_maxFibLoop_eval_10 : maxFibLoop 10 1 1 = 8 := by
  rw [maxFibLoop_eq_fast 11 10 1 1 (by omega)]
  decide

theorem sanity_maxFibLoop_eval_10_ne_13 : maxFibLoop 10 1 1 ≠ 13 := by
  rw [sanity_maxFibLoop_eval_10]
  decide

theorem sanity_maxFibLe_10 : maxFibLe 10 = 8 := by
  simpa [maxFibLe] using sanity_maxFibLoop_eval_10

theorem sanity_maxFibLe_10_ne_13 : maxFibLe 10 ≠ 13 := by
  rw [sanity_maxFibLe_10]
  decide

theorem sanity_maxFibLe_zero : maxFibLe 0 = 1 := by
  rw [maxFibLe, maxFibLoop_eq_fast 1 0 1 1 (by omega)]
  decide

theorem sanity_zeckWeight_zero : zeckWeight 0 = 0 := by
  rw [zeckWeight_eq_fast 0 0 le_rfl]
  decide

theorem sanity_zeckWeight_11 : zeckWeight 11 = 2 := by
  rw [zeckWeight_eq_fast 11 11 le_rfl]
  decide

theorem sanity_zeckWeight_12 : zeckWeight 12 = 3 := by
  rw [zeckWeight_eq_fast 12 12 le_rfl]
  decide

theorem sanity_zeckWeight_12_ne_two : zeckWeight 12 ≠ 2 := by
  rw [sanity_zeckWeight_12]
  decide

/-- Concrete non-Fibonacci extremal 7-clique at `k = 8` (`F_8 = 21`). -/
theorem sanity_isZeckTwoSumClique_k8_nonfib :
    IsZeckTwoSumClique 8 {0, 1, 3, 5, 8, 10, 13} := by
  refine ⟨?_, ?_⟩
  · intro a ha
    have h8 : Nat.fib 8 = 21 := by decide
    rw [h8]
    revert a ha
    decide
  · intro a ha b hb hab
    have hle : a + b ≤ 23 := by
      revert a ha b hb
      decide
    rw [zeckWeight_eq_fast 23 (a + b) hle]
    revert a ha b hb hab
    decide

/-- Negative test: `{4, 8}` fails `IsZeckTwoSumClique 8` because `4 + 8 = 12` has weight `3`. -/
theorem sanity_not_isZeckTwoSumClique_weight3 :
    ¬ IsZeckTwoSumClique 8 {4, 8} := by
  intro h
  have hw := h.2 4 (by simp) 8 (by simp) (by decide)
  have h12 : zeckWeight (4 + 8) = 3 := sanity_zeckWeight_12
  omega

/-- Negative test: `{21}` fails `IsZeckTwoSumClique 8` because `21 = F_8` is out of range. -/
theorem sanity_not_isZeckTwoSumClique_oob :
    ¬ IsZeckTwoSumClique 8 {21} := by
  intro h
  have hlt := h.1 21 (by simp)
  have h8 : Nat.fib 8 = 21 := by decide
  omega

end ZeckendorfTwoTermSumClique
