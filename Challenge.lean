/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Nat.Fib.Basic

/-!
# Palomar Challenge: Sharp `k - 1` Bound for Pairwise Two-Term Zeckendorf-Sum Sets

Statement-first specification for the 3 compared theorems of `ZeckendorfTwoTermSumClique`:
1. `zeckendorf_two_term_sum_clique_bound`: `|S| ≤ k - 1` for all `k ≥ 8` and cliques `S ⊆ [0, F_k)`.
2. `fibSet_sharp`: universal sharpness for all `k ≥ 2` via `{0, F_2, ..., F_{k-1}}`.
3. `k7_exceeds_bound`: threshold sharpness at `k = 7`, exhibiting a size-`7 > 6` clique.

Totalization: `maxFibLe` is for `n ≥ 1` (returns `1` at `n = 0`, unused since `zeckWeight 0 = 0`);
`k - 1` is guarded by `8 ≤ k` or `2 ≤ k`, `n - maxFibLe n` by `n ≠ 0`. Proofs live in `Solution.lean`.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique

/-- Auxiliary loop computing the largest Fibonacci number `≤ n` starting from `(a, b) = (1, 1)`. -/
def maxFibLoop (n a b : ℕ) : ℕ :=
  if b ≤ n ∧ 0 < a then maxFibLoop n b (a + b) else a
termination_by n + 1 - b
decreasing_by omega

/-- Largest Fibonacci number `≤ n` (for `n ≥ 1`; returns `1` at `n = 0`, unused by `zeckWeight`). -/
def maxFibLe (n : ℕ) : ℕ :=
  maxFibLoop n 1 1

/-- Zeckendorf Hamming weight: number of non-consecutive Fibonacci summands in `n`. -/
def zeckWeight (n : ℕ) : ℕ :=
  if n = 0 then 0 else 1 + zeckWeight (n - maxFibLe n)
termination_by n
decreasing_by
  -- `step` is the equation of `maxFibLoop`, taken from the fixpoint operator that defines it.
  refine (fun step : ∀ a b, maxFibLoop n a b =
    if b ≤ n ∧ 0 < a then maxFibLoop n b (a + b) else a => ?_) ?_
  · refine (fun haux : ∀ fuel a b, n + 1 - b ≤ fuel → 0 < a → 0 < b → 0 < maxFibLoop n a b => ?_) ?_
    · have hpos : 0 < maxFibLe n :=
        haux (n + 1) 1 1 (Nat.sub_le (n + 1) 1) Nat.zero_lt_one Nat.zero_lt_one
      omega
    · intro fuel; induction fuel with
      | zero =>
        intro a b hle ha _; rw [step]
        by_cases h : b ≤ n ∧ 0 < a
        · omega
        · rw [ite_eq_right h]; exact ha
      | succ fuel ih =>
        intro a b hle ha hb; rw [step]
        by_cases h : b ≤ n ∧ 0 < a
        · rw [ite_eq_left h]
          suffices h1 : n + 1 - (a + b) ≤ fuel from ih b (a + b) h1 hb (Nat.add_pos_left ha b)
          omega
        · rw [ite_eq_right h]; exact ha
  · intro a b
    delta maxFibLoop maxFibLoop._unary
    exact WellFounded.Nat.fix_eq _ _ _

/-- A finite subset `S ⊆ {0, ..., F_k - 1}` whose pairwise distinct sums have Zeckendorf weight `≤ 2`. -/
def IsZeckTwoSumClique (k : ℕ) (S : Finset ℕ) : Prop :=
  (∀ a ∈ S, a < Nat.fib k) ∧ (∀ a ∈ S, ∀ b ∈ S, a ≠ b → zeckWeight (a + b) ≤ 2)

/-- Main theorem: for all `k ≥ 8`, every pairwise two-term Zeckendorf-sum clique below `F_k` has `|S| ≤ k - 1`. -/
theorem zeckendorf_two_term_sum_clique_bound (k : ℕ) (hk : 8 ≤ k)
    (S : Finset ℕ) (hS : IsZeckTwoSumClique k S) : S.card ≤ k - 1 := by
  sorry

/-- Universal sharpness: for every `k ≥ 2`, a clique of size `k - 1` exists below `F_k`. -/
theorem fibSet_sharp (k : ℕ) (hk : 2 ≤ k) :
    ∃ S : Finset ℕ, IsZeckTwoSumClique k S ∧ S.card = k - 1 := by
  sorry

/-- Threshold sharpness: at `k = 7` (`F_7 = 13`), a clique of cardinality `7 > 6` exists. -/
theorem k7_exceeds_bound :
    ∃ S : Finset ℕ, IsZeckTwoSumClique 7 S ∧ S.card = 7 := by
  sorry

end ZeckendorfTwoTermSumClique
