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
# Fibonacci Value and Difference Lemmas (`M003`)

Building blocks for the top-pair common-neighbour bound: gap exclusion, top index
extraction, `F + F` normal form, and the Fibonacci difference constraints.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique.M003

/-- Monotonicity of `Nat.fib`, read backwards on strict inequalities. -/
theorem zr_fib_lt_of_fib_lt {a b : ℕ} (h : Nat.fib a < Nat.fib b) : a < b := by
  by_contra hab
  exact absurd (Nat.fib_mono (not_lt.mp hab)) (not_le.mpr h)

/-- No Fibonacci value lies strictly between `F_a` and `F_{a+1}`. -/
theorem zr_not_fib_between {a x : ℕ} (h1 : Nat.fib a < x) (h2 : x < Nat.fib (a + 1)) :
    ¬ ∃ i, x = Nat.fib i := by
  rintro ⟨i, rfl⟩
  have hai : a < i := zr_fib_lt_of_fib_lt h1
  have := Nat.fib_mono (show a + 1 ≤ i by omega)
  omega

/-- A Fibonacci value in `[F_a, F_{a+2})` is `F_a` or `F_{a+1}`. -/
theorem zr_fib_of_two {a x : ℕ} (hx : ∃ i, x = Nat.fib i) (h1 : Nat.fib a ≤ x)
    (h2 : x < Nat.fib (a + 2)) : x = Nat.fib a ∨ x = Nat.fib (a + 1) := by
  by_cases hlt : x < Nat.fib (a + 1)
  · left
    by_contra hne
    exact zr_not_fib_between (by omega) hlt hx
  · right
    by_contra hne
    exact zr_not_fib_between (a := a + 1) (by omega) h2 hx

/-- A Fibonacci value in `[F_a, F_{a+3})` is `F_a`, `F_{a+1}`, or `F_{a+2}`. -/
theorem zr_fib_of_three {a x : ℕ} (hx : ∃ i, x = Nat.fib i) (h1 : Nat.fib a ≤ x)
    (h3 : x < Nat.fib (a + 3)) :
    x = Nat.fib a ∨ x = Nat.fib (a + 1) ∨ x = Nat.fib (a + 2) := by
  by_cases hlt : x < Nat.fib (a + 2)
  · rcases zr_fib_of_two hx h1 hlt with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · right; right
    by_contra hne
    exact zr_not_fib_between (a := a + 2) (by omega) h3 hx

/-- Every `n ≥ 1` has a top Fibonacci index `t ≥ 2`. -/
theorem zr_top_index {n : ℕ} (hn : 1 ≤ n) :
    ∃ t, 2 ≤ t ∧ Nat.fib t ≤ n ∧ n < Nat.fib (t + 1) := by
  obtain ⟨m, -, hle, hlt⟩ := maxFibLe_spec n hn
  rcases m with _ | _ | m
  · simp at hlt; omega
  · simp at hlt; omega
  · exact ⟨m + 2, by omega, hle, hlt⟩

private theorem zr_sub_top_aux {n t a b : ℕ} (ha : ∃ i, a = Nat.fib i)
    (hb : ∃ j, b = Nat.fib j) (hba : b ≤ a) (hn : n = a + b) (ht : 2 ≤ t)
    (h1 : Nat.fib t ≤ n) (h2 : n < Nat.fib (t + 1)) : ∃ i, n - Nat.fib t = Nat.fib i := by
  obtain ⟨s, rfl⟩ : ∃ s, t = s + 2 := ⟨t - 2, by omega⟩
  have r1 : Nat.fib (s + 2) = Nat.fib s + Nat.fib (s + 1) := Nat.fib_add_two
  have r2 : Nat.fib (s + 3) = Nat.fib (s + 1) + Nat.fib (s + 2) := Nat.fib_add_two
  have hale : a ≤ Nat.fib (s + 2) := by
    by_contra hgt
    exact zr_not_fib_between (a := s + 2) (by omega) (by omega) ha
  by_cases hat : a = Nat.fib (s + 2)
  · obtain ⟨j, hj⟩ := hb
    exact ⟨j, by omega⟩
  have hale' : a ≤ Nat.fib (s + 1) := by
    by_contra hgt
    exact zr_not_fib_between (a := s + 1) (by omega) (show a < Nat.fib (s + 2) by omega) ha
  by_cases has : a = Nat.fib (s + 1)
  · by_cases hbs : b = Nat.fib (s + 1)
    · rcases s with _ | s
      · have e3 : Nat.fib (0 + 2 + 1) = 2 := by decide
        have e1 : Nat.fib (0 + 1) = 1 := by decide
        omega
      · have r3 : Nat.fib (s + 1 + 1) = Nat.fib s + Nat.fib (s + 1) := Nat.fib_add_two
        exact ⟨s, by omega⟩
    · have hb' : b = Nat.fib s := by
        rcases zr_fib_of_two (a := s) hb (by omega) (by omega) with h | h
        · exact h
        · exact absurd h hbs
      exact ⟨0, by simp; omega⟩
  · have hb' : b ≤ Nat.fib s := by
      by_contra hgt
      exact zr_not_fib_between (a := s) (by omega) (by omega) ha
    omega

/-- `F + F` normal form: if `n = F_i + F_j` has top index `t` (`F_t ≤ n < F_{t+1}`),
then `n - F_t` is again a Fibonacci value. -/
theorem zr_sub_top_isFib {n t : ℕ} (hn : ∃ i j, n = Nat.fib i + Nat.fib j) (ht : 2 ≤ t)
    (h1 : Nat.fib t ≤ n) (h2 : n < Nat.fib (t + 1)) : ∃ i, n - Nat.fib t = Nat.fib i := by
  obtain ⟨i, j, hij⟩ := hn
  rcases le_total (Nat.fib j) (Nat.fib i) with h | h
  · exact zr_sub_top_aux ⟨i, rfl⟩ ⟨j, rfl⟩ h hij ht h1 h2
  · exact zr_sub_top_aux ⟨j, rfl⟩ ⟨i, rfl⟩ h (by omega) ht h1 h2

/-- Fibonacci differences: if `x` and `x - e` are Fibonacci values, `e ≥ 1`, and
`F_p ≤ e < F_{p+1}`, then `x ∈ {F_p, F_{p+1}, F_{p+2}}`. -/
theorem zr_fib_diff_three {e x p : ℕ} (he : 1 ≤ e) (hp1 : Nat.fib p ≤ e)
    (hp2 : e < Nat.fib (p + 1)) (hx : ∃ i, x = Nat.fib i) (hxe : e ≤ x)
    (hx' : ∃ i, x - e = Nat.fib i) :
    x = Nat.fib p ∨ x = Nat.fib (p + 1) ∨ x = Nat.fib (p + 2) := by
  by_cases hlt : x < Nat.fib (p + 3)
  · exact zr_fib_of_three hx (by omega) hlt
  · exfalso
    obtain ⟨a, rfl⟩ := hx
    have r3 : Nat.fib (p + 3) = Nat.fib (p + 1) + Nat.fib (p + 2) := Nat.fib_add_two
    have hpos : 0 < Nat.fib (p + 1) := Nat.fib_pos.mpr (by omega)
    have hpa : p + 2 < a := zr_fib_lt_of_fib_lt (by omega)
    obtain ⟨b, rfl⟩ : ∃ b, a = b + 2 := ⟨a - 2, by omega⟩
    have rb : Nat.fib (b + 2) = Nat.fib b + Nat.fib (b + 1) := Nat.fib_add_two
    have hmono : Nat.fib (p + 1) ≤ Nat.fib b := Nat.fib_mono (by omega)
    exact zr_not_fib_between (a := b + 1) (by omega)
      (show Nat.fib (b + 2) - e < Nat.fib (b + 2) by omega) hx'

/-- Refinement of `zr_fib_diff_three` when `e` is not itself a Fibonacci number. -/
theorem zr_fib_diff_one {e x p : ℕ} (he : 1 ≤ e) (hp1 : Nat.fib p ≤ e)
    (hp2 : e < Nat.fib (p + 1)) (hx : ∃ i, x = Nat.fib i) (hxe : e ≤ x)
    (hx' : ∃ i, x - e = Nat.fib i) (hne : ¬ ∃ i, e = Nat.fib i) : x = Nat.fib (p + 1) := by
  rcases zr_fib_diff_three he hp1 hp2 hx hxe hx' with h | h | h
  · exact absurd ⟨p, by omega⟩ hne
  · exact h
  · exfalso
    have r2 : Nat.fib (p + 2) = Nat.fib p + Nat.fib (p + 1) := Nat.fib_add_two
    by_cases heq : x - e = Nat.fib (p + 1)
    · exact hne ⟨p, by omega⟩
    · exact zr_not_fib_between (a := p) (by omega) (by omega) hx'

end ZeckendorfTwoTermSumClique.M003
