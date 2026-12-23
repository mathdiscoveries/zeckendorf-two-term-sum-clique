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
# Proper `(K - 1)`-Colourings of the `Fib + Fib` Sum Graph at Levels `9 ≤ K ≤ 12` (`M006`)

Pure-kernel `decide +kernel` certificates proving proper `(K - 1)`-colourings exist
on `[0, F_K)` for `K ∈ {9, 10, 11, 12}`.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique.M006

/-- Boolean properness checker: for each candidate sum `s ∈ W` and each `a < n`, the pair
`(a, s - a)` is either out of range, a loop, or properly coloured. -/
def zrColCheck (n : ℕ) (c : ℕ → ℕ) (W : List ℕ) : Bool :=
  W.all fun s => (List.range n).all fun a =>
    decide (s < a) || decide (n ≤ s - a) || a == s - a || c a != c (s - a)

/-- Boolean range checker: every colour on `[0, n)` is `< m`. -/
def zrColRange (n m : ℕ) (c : ℕ → ℕ) : Bool :=
  (List.range n).all fun a => decide (c a < m)

theorem zr_range_of_check {n m : ℕ} {c : ℕ → ℕ} (h : zrColRange n m c = true) :
    ∀ a, a < n → c a < m := by
  intro a ha
  have h' := List.all_eq_true.mp h a (List.mem_range.mpr ha)
  simpa using h'

/-- Soundness of `zrColCheck`: a passing checker certifies a proper colouring of the graph on
`[0, n)` whose edges are the pairs with `a + b ∈ Fib + Fib`. -/
theorem zr_proper_of_check {n N : ℕ} {c : ℕ → ℕ} {W : List ℕ}
    (hN : 2 * n ≤ Nat.fib N)
    (hW : ∀ i, i < N → ∀ j, j < N → Nat.fib i + Nat.fib j < 2 * n →
      Nat.fib i + Nat.fib j ∈ W)
    (hchk : zrColCheck n c W = true) :
    ∀ a b, a < n → b < n → a ≠ b → (∃ i j, a + b = Nat.fib i + Nat.fib j) →
      c a ≠ c b := by
  rintro a b ha hb hab ⟨i, j, hij⟩
  have hi : i < N := by
    by_contra h
    have := Nat.fib_mono (show N ≤ i by omega)
    omega
  have hj : j < N := by
    by_contra h
    have := Nat.fib_mono (show N ≤ j by omega)
    omega
  have hs : a + b ∈ W := hij ▸ hW i hi j hj (by omega)
  have h1 := List.all_eq_true.mp hchk (a + b) hs
  have h2 := List.all_eq_true.mp h1 a (List.mem_range.mpr ha)
  rw [show a + b - a = b by omega] at h2
  have e1 : decide (a + b < a) = false := by simp
  have e2 : decide (n ≤ b) = false := by simp; omega
  have e3 : (a == b) = false := by simpa using hab
  rw [e1, e2, e3] at h2
  simpa using h2

/-- Explicit proper `8`-colouring of `[0, F_9) = [0, 34)`. -/
def zrCol9 (a : ℕ) : ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1, 5, 6, 6, 2, 1, 0, 2, 6, 5, 7, 3, 2, 3, 7, 5, 6, 0, 1, 1,
    0, 1, 0].getD a 0

/-- All sums `F_i + F_j < 2 F_9 = 68` with `i, j < 11`. -/
def zrW9 : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 18, 21, 22, 23, 24, 26, 29, 34, 35,
    36, 37, 39, 42, 47, 55, 56, 57, 58, 60, 63]

theorem zrW9_mem : ∀ i, i < 11 → ∀ j, j < 11 → Nat.fib i + Nat.fib j < 2 * 34 →
    Nat.fib i + Nat.fib j ∈ zrW9 := by
  decide +kernel

theorem zrCol9_check : zrColCheck 34 zrCol9 zrW9 = true := by
  decide +kernel

theorem zrCol9_range : zrColRange 34 8 zrCol9 = true := by
  decide +kernel

/-- Proper `8`-colouring of the `Fib + Fib` sum graph on `[0, F_9)`. -/
theorem level_colouring_nine :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 9 → c a < 8) ∧
      (∀ a b, a < Nat.fib 9 → b < Nat.fib 9 → a ≠ b →
        (∃ i j, a + b = Nat.fib i + Nat.fib j) → c a ≠ c b) := by
  have hF : Nat.fib 9 = 34 := by decide
  have hN : 2 * 34 ≤ Nat.fib 11 := by decide
  rw [hF]
  exact ⟨zrCol9, zr_range_of_check zrCol9_range, zr_proper_of_check hN zrW9_mem zrCol9_check⟩

/-- Explicit proper `9`-colouring of `[0, F_10) = [0, 55)`. -/
def zrCol10 (a : ℕ) : ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 7, 0, 6, 6, 2, 3, 2, 1, 6, 5, 7, 3, 2, 3, 5, 1, 1, 0, 3, 7,
    0, 6, 0, 8, 6, 2, 3, 0, 5, 4, 4, 4, 3, 2, 3, 4, 1, 1, 0, 0, 1, 1, 1, 5].getD a 0

/-- All sums `F_i + F_j < 2 F_10 = 110` with `i, j < 12`. -/
def zrW10 : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 18, 21, 22, 23, 24, 26, 29, 34, 35,
    36, 37, 39, 42, 47, 55, 56, 57, 58, 60, 63, 68, 76, 89, 90, 91, 92, 94, 97, 102]

theorem zrW10_mem : ∀ i, i < 12 → ∀ j, j < 12 → Nat.fib i + Nat.fib j < 2 * 55 →
    Nat.fib i + Nat.fib j ∈ zrW10 := by
  decide +kernel

theorem zrCol10_check : zrColCheck 55 zrCol10 zrW10 = true := by
  decide +kernel

theorem zrCol10_range : zrColRange 55 9 zrCol10 = true := by
  decide +kernel

/-- Proper `9`-colouring of the `Fib + Fib` sum graph on `[0, F_10)`. -/
theorem level_colouring_ten :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 10 → c a < 9) ∧
      (∀ a b, a < Nat.fib 10 → b < Nat.fib 10 → a ≠ b →
        (∃ i j, a + b = Nat.fib i + Nat.fib j) → c a ≠ c b) := by
  have hF : Nat.fib 10 = 55 := by decide
  have hN : 2 * 55 ≤ Nat.fib 12 := by decide
  rw [hF]
  exact ⟨zrCol10, zr_range_of_check zrCol10_range, zr_proper_of_check hN zrW10_mem zrCol10_check⟩

/-- Explicit proper `10`-colouring of `[0, F_11) = [0, 89)`. -/
def zrCol11 (a : ℕ) : ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 7, 0, 6, 6, 2, 8, 7, 1, 0, 5, 7, 3, 4, 3, 5, 1, 1, 2, 3, 8,
    0, 6, 0, 8, 6, 2, 3, 2, 2, 3, 4, 3, 3, 2, 3, 4, 1, 1, 2, 7, 1, 0, 0, 0, 9, 3, 2, 3, 5, 2,
    6, 0, 4, 3, 0, 6, 0, 2, 1, 2, 3, 6, 2, 0, 4, 4, 3, 4, 3, 4, 1, 1, 2, 3, 1, 0, 1, 0].getD a 0

/-- All sums `F_i + F_j < 2 F_11 = 178` with `i, j < 13`. -/
def zrW11 : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 18, 21, 22, 23, 24, 26, 29, 34, 35,
    36, 37, 39, 42, 47, 55, 56, 57, 58, 60, 63, 68, 76, 89, 90, 91, 92, 94, 97, 102, 110, 123,
    144, 145, 146, 147, 149, 152, 157, 165]

theorem zrW11_mem : ∀ i, i < 13 → ∀ j, j < 13 → Nat.fib i + Nat.fib j < 2 * 89 →
    Nat.fib i + Nat.fib j ∈ zrW11 := by
  decide +kernel

theorem zrCol11_check : zrColCheck 89 zrCol11 zrW11 = true := by
  decide +kernel

theorem zrCol11_range : zrColRange 89 10 zrCol11 = true := by
  decide +kernel

/-- Proper `10`-colouring of the `Fib + Fib` sum graph on `[0, F_11)`. -/
theorem level_colouring_eleven :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 11 → c a < 10) ∧
      (∀ a b, a < Nat.fib 11 → b < Nat.fib 11 → a ≠ b →
        (∃ i j, a + b = Nat.fib i + Nat.fib j) → c a ≠ c b) := by
  have hF : Nat.fib 11 = 89 := by decide
  have hN : 2 * 89 ≤ Nat.fib 13 := by decide
  rw [hF]
  exact ⟨zrCol11, zr_range_of_check zrCol11_range, zr_proper_of_check hN zrW11_mem zrCol11_check⟩

/-- Explicit proper `11`-colouring of `[0, F_12) = [0, 144)`. -/
def zrCol12 (a : ℕ) : ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 7, 0, 6, 6, 2, 8, 7, 1, 0, 5, 7, 3, 4, 3, 5, 1, 1, 2, 3, 8,
    0, 6, 0, 8, 6, 2, 3, 2, 2, 3, 4, 3, 3, 2, 3, 4, 1, 1, 2, 7, 1, 0, 0, 0, 9, 3, 2, 3, 5, 2,
    6, 0, 4, 3, 0, 6, 0, 2, 1, 2, 6, 6, 2, 0, 4, 3, 3, 4, 3, 4, 1, 1, 2, 3, 1, 0, 6, 0, 10, 6,
    2, 3, 2, 2, 3, 4, 3, 3, 2, 5, 0, 5, 6, 2, 6, 0, 1, 0, 0, 4, 1, 1, 3, 5, 1, 1, 0, 4, 3, 0,
    6, 0, 2, 6, 2, 3, 4, 2, 3, 4, 0, 1, 1, 3, 4, 1, 1, 2, 0, 1, 0, 0, 0].getD a 0

/-- All sums `F_i + F_j < 2 F_12 = 288` with `i, j < 14`. -/
def zrW12 : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 18, 21, 22, 23, 24, 26, 29, 34, 35,
    36, 37, 39, 42, 47, 55, 56, 57, 58, 60, 63, 68, 76, 89, 90, 91, 92, 94, 97, 102, 110, 123,
    144, 145, 146, 147, 149, 152, 157, 165, 178, 199, 233, 234, 235, 236, 238, 241, 246, 254,
    267]

theorem zrW12_mem : ∀ i, i < 14 → ∀ j, j < 14 → Nat.fib i + Nat.fib j < 2 * 144 →
    Nat.fib i + Nat.fib j ∈ zrW12 := by
  decide +kernel

theorem zrCol12_check : zrColCheck 144 zrCol12 zrW12 = true := by
  decide +kernel

theorem zrCol12_range : zrColRange 144 11 zrCol12 = true := by
  decide +kernel

/-- Proper `11`-colouring of the `Fib + Fib` sum graph on `[0, F_12)`. -/
theorem level_colouring_twelve :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 12 → c a < 11) ∧
      (∀ a b, a < Nat.fib 12 → b < Nat.fib 12 → a ≠ b →
        (∃ i j, a + b = Nat.fib i + Nat.fib j) → c a ≠ c b) := by
  have hF : Nat.fib 12 = 144 := by decide
  have hN : 2 * 144 ≤ Nat.fib 14 := by decide
  rw [hF]
  exact ⟨zrCol12, zr_range_of_check zrCol12_range, zr_proper_of_check hN zrW12_mem zrCol12_check⟩

end ZeckendorfTwoTermSumClique.M006
