/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import ZeckendorfTwoTermSumClique.Defs

import Mathlib.Data.Finset.Range
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.Set

/-!
# Base Case `k = 8` Colouring Certificate (`M002`)

Proper 7-colouring certificate for the `Fib + Fib` sum graph on `[0, F_8) = [0, 21)`,
bounding every clique at `k = 8` by `7`.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique.M002

theorem zr_weight_le_two_sum_fib {n : ℕ} (h : zeckWeight n ≤ 2) :
    ∃ i j, n = Nat.fib i + Nat.fib j := by
  by_cases hn : n = 0
  · exact ⟨0, 0, by simp [hn]⟩
  · have hu : zeckWeight n = 1 + zeckWeight (n - maxFibLe n) := by
      rw [zeckWeight]; simp [hn]
    obtain ⟨m, hm, hle, -⟩ := maxFibLe_spec n (by omega)
    set r := n - maxFibLe n with hr
    by_cases hr0 : r = 0
    · exact ⟨m, 0, by simp; omega⟩
    · have hu' : zeckWeight r = 1 + zeckWeight (r - maxFibLe r) := by
        rw [zeckWeight]; simp [hr0]
      obtain ⟨m', hm', hle', -⟩ := maxFibLe_spec r (by omega)
      have hz : zeckWeight (r - maxFibLe r) = 0 := by omega
      have hz0 : r - maxFibLe r = 0 := by
        by_contra hne
        have : zeckWeight (r - maxFibLe r) =
            1 + zeckWeight (r - maxFibLe r - maxFibLe (r - maxFibLe r)) := by
          rw [zeckWeight]; simp [hne]
        omega
      exact ⟨m, m', by omega⟩

/-- Colouring reduction: if `c` properly colours the two-Fibonacci-sum graph on
`[0, F_k)` with colours `< m`, every clique has at most `m` elements. -/
theorem zr_card_le_of_colouring {k m : ℕ} (c : ℕ → ℕ)
    (hc : ∀ a, a < Nat.fib k → c a < m)
    (hprop : ∀ a b, a < Nat.fib k → b < Nat.fib k → a ≠ b →
      (∃ i j, a + b = Nat.fib i + Nat.fib j) → c a ≠ c b)
    {S : Finset ℕ} (hS : IsZeckTwoSumClique k S) : S.card ≤ m := by
  have hinj : Set.InjOn c (S : Set ℕ) := by
    intro a ha b hb hab
    by_contra hne
    exact hprop a b (hS.1 a ha) (hS.1 b hb) hne
      (zr_weight_le_two_sum_fib (hS.2 a ha b hb hne)) hab
  have hmaps : Set.MapsTo c (S : Set ℕ) (Finset.range m : Set ℕ) := by
    intro a ha
    simpa using hc a (hS.1 a ha)
  simpa using Finset.card_le_card_of_injOn c hmaps hinj

/-- Fibonacci numbers `≤ 40` have index `< 10`. -/
theorem zr_fib_index_lt_ten {i : ℕ} (h : Nat.fib i ≤ 40) : i < 10 := by
  by_contra hi
  have : Nat.fib 10 ≤ Nat.fib i := Nat.fib_mono (by omega)
  have h55 : Nat.fib 10 = 55 := by decide
  omega

/-- Explicit proper 7-colouring of the graph on `[0, 21) = [0, F_8)`. -/
def zrCol8 (a : ℕ) : ℕ :=
  [0, 6, 5, 4, 3, 2, 1, 2, 3, 4, 5, 6, 2, 1, 1, 5, 6, 0, 5, 1, 2].getD a 0

/-- Sums of two Fibonacci numbers with indices `< 10`, as an explicit list. -/
def zrW10 : List ℕ :=
  (List.range 10).flatMap fun i => (List.range 10).map fun j => Nat.fib i + Nat.fib j

theorem zr_mem_W10 {i j : ℕ} (hi : i < 10) (hj : j < 10) :
    Nat.fib i + Nat.fib j ∈ zrW10 := by
  simp only [zrW10, List.mem_flatMap, List.mem_range, List.mem_map]
  exact ⟨i, hi, j, hj, rfl⟩

def zrCol8Check : Bool :=
  (List.range 21).all fun a => (List.range 21).all fun b =>
    a == b || !(zrW10.contains (a + b)) || zrCol8 a != zrCol8 b

theorem zrCol8Check_true : zrCol8Check = true := by decide

theorem zrCol8_proper {a b i j : ℕ} (ha : a < 21) (hb : b < 21) (hi : i < 10)
    (hj : j < 10) (hab : a ≠ b) (hs : a + b = Nat.fib i + Nat.fib j) :
    zrCol8 a ≠ zrCol8 b := by
  have h := zrCol8Check_true
  simp only [zrCol8Check, List.all_eq_true, List.mem_range] at h
  have h' := h a ha b hb
  have hmem : zrW10.contains (a + b) = true := by
    rw [hs, List.contains_iff_mem]; exact zr_mem_W10 hi hj
  simp only [hmem, Bool.or_eq_true, beq_iff_eq, Bool.not_true, Bool.false_eq_true,
    or_false, bne_iff_ne, ne_eq] at h'
  rcases h' with h' | h'
  · exact absurd h' hab
  · exact h'

/-- The case `k = 8` (`F_8 = 21`): certified by the explicit 7-colouring `zrCol8`. -/
theorem zr_clique_bound_eight (S : Finset ℕ) (hS : IsZeckTwoSumClique 8 S) :
    S.card ≤ 7 := by
  have hf8 : Nat.fib 8 = 21 := by decide
  refine zr_card_le_of_colouring zrCol8 ?_ ?_ hS
  · intro a ha
    rw [hf8] at ha
    revert a
    decide
  · intro a b ha hb hab ⟨i, j, hij⟩
    rw [hf8] at ha hb
    have hi : i < 10 := zr_fib_index_lt_ten (by omega)
    have hj : j < 10 := zr_fib_index_lt_ten (by omega)
    exact zrCol8_proper ha hb hi hj hab hij

end ZeckendorfTwoTermSumClique.M002
