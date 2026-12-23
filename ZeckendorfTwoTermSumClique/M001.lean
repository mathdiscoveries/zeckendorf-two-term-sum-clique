/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import ZeckendorfTwoTermSumClique.Defs

import Mathlib.Tactic.ByContra

/-!
# Zeckendorf Weight `≤ 2` Means Sum of Two Fibonacci Numbers (`M001`)

Reusable characterisation lemmas: a number of Zeckendorf weight `≤ 1` is `0` or a
Fibonacci number, and a number of weight `≤ 2` is `F_i + F_j` for some `i, j`.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique.M001

theorem zr_maxFibLe_fib_le (n : ℕ) (hn : 1 ≤ n) :
    ∃ m, maxFibLe n = Nat.fib m ∧ maxFibLe n ≤ n := by
  obtain ⟨m, hm, hle, -⟩ := maxFibLe_spec n hn
  exact ⟨m, hm, hm ▸ hle⟩

theorem zr_zeckWeight_succ (n : ℕ) (hn : n ≠ 0) :
    zeckWeight n = 1 + zeckWeight (n - maxFibLe n) := by
  rw [zeckWeight]
  simp [hn]

theorem zr_zeckWeight_eq_zero {n : ℕ} (h : zeckWeight n = 0) : n = 0 := by
  by_contra hn
  rw [zr_zeckWeight_succ n hn] at h
  omega

theorem zr_zeckWeight_le_one {n : ℕ} (h : zeckWeight n ≤ 1) :
    ∃ m, n = Nat.fib m := by
  by_cases hn : n = 0
  · exact ⟨0, by simp [hn]⟩
  · rw [zr_zeckWeight_succ n hn] at h
    have h0 : n - maxFibLe n = 0 := zr_zeckWeight_eq_zero (by omega)
    obtain ⟨m, hm, hle⟩ := zr_maxFibLe_fib_le n (by omega)
    exact ⟨m, by omega⟩

/-- Weight at most two means a sum of two Fibonacci numbers (indices unrestricted;
`F_0 = 0` absorbs the weight-`≤ 1` cases). -/
theorem zr_zeckWeight_le_two {n : ℕ} (h : zeckWeight n ≤ 2) :
    ∃ i j, n = Nat.fib i + Nat.fib j := by
  by_cases hn : n = 0
  · exact ⟨0, 0, by simp [hn]⟩
  · rw [zr_zeckWeight_succ n hn] at h
    obtain ⟨j, hj⟩ := zr_zeckWeight_le_one (n := n - maxFibLe n) (by omega)
    obtain ⟨m, hm, hle⟩ := zr_maxFibLe_fib_le n (by omega)
    exact ⟨m, j, by omega⟩

/-- The clique hypothesis in additive form. -/
theorem zr_clique_sum_fib {k : ℕ} {S : Finset ℕ} (hS : IsZeckTwoSumClique k S)
    {a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b) :
    ∃ i j, a + b = Nat.fib i + Nat.fib j :=
  zr_zeckWeight_le_two (hS.2 a ha b hb hab)

end ZeckendorfTwoTermSumClique.M001
