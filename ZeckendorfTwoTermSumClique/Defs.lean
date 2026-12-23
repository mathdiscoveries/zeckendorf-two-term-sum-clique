/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Nat.Fib.Basic

import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.SplitIfs

/-!
# Core Definitions and Sharpness Lemmas (`ZeckendorfTwoTermSumClique.Defs`)

Defines `maxFibLoop`, `maxFibLe`, `zeckWeight`, and `IsZeckTwoSumClique` byte-identically
to `Challenge.lean`, and proves:
* `maxFibLe_spec`: for every `n ≥ 1`, `maxFibLe n` is the largest Fibonacci number `≤ n`;
* `fibSet_sharp`: for every `k ≥ 2`, `{0, F_2, ..., F_{k-1}}` has size `k - 1` and
  satisfies `IsZeckTwoSumClique k`;
* `k7_exceeds_bound`: at `k = 7`, `{0, 1, 2, 4, 6, 7, 9}` has size `7 > 6` and satisfies
  `IsZeckTwoSumClique 7`.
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

private theorem maxFibLoop_pos (n a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    0 < maxFibLoop n a b := by
  unfold maxFibLoop
  split_ifs with h
  · exact maxFibLoop_pos n b (a + b) hb (by omega)
  · exact ha
termination_by n + 1 - b
decreasing_by omega

private theorem maxFibLoop_spec (n k : ℕ) (h1 : Nat.fib k ≤ n) (hpos : 0 < Nat.fib k) :
    ∃ m, maxFibLoop n (Nat.fib k) (Nat.fib (k + 1)) = Nat.fib m ∧
      Nat.fib m ≤ n ∧ n < Nat.fib (m + 1) := by
  unfold maxFibLoop
  split_ifs with h
  · have hstep : Nat.fib k + Nat.fib (k + 1) = Nat.fib (k + 2) := by
      rw [Nat.fib_add_two]
    rw [hstep]
    have hpos' : 0 < Nat.fib (k + 1) := by
      rcases k with _ | k
      · simp at hpos
      · exact Nat.fib_pos.mpr (Nat.succ_pos _)
    exact maxFibLoop_spec n (k + 1) h.1 hpos'
  · refine ⟨k, rfl, h1, ?_⟩
    by_contra hle
    exact h ⟨Nat.not_lt.mp hle, hpos⟩
termination_by n + 1 - Nat.fib (k + 1)
decreasing_by
  have hlt : Nat.fib (k + 1) < Nat.fib (k + 1 + 1) := by
    rw [Nat.fib_add_two]
    omega
  omega

/-- Specification check: for every `n ≥ 1`, `maxFibLe n` is the largest Fibonacci number `≤ n`. -/
theorem maxFibLe_spec (n : ℕ) (hn : 1 ≤ n) :
    ∃ m, maxFibLe n = Nat.fib m ∧ Nat.fib m ≤ n ∧ n < Nat.fib (m + 1) := by
  simpa [maxFibLe] using maxFibLoop_spec n 1 (by simpa using hn) (by decide)

private theorem maxFibLe_eq_of_bounds {n m : ℕ} (hn : 1 ≤ n)
    (hle : Nat.fib m ≤ n) (hlt : n < Nat.fib (m + 1)) :
    maxFibLe n = Nat.fib m := by
  rcases maxFibLe_spec n hn with ⟨r, hr, hrle, hrlt⟩
  rw [hr]
  by_contra hne
  rcases lt_or_gt_of_ne (fun h => hne (congr_arg Nat.fib h)) with hrm | hmr
  · have h1 : Nat.fib (r + 1) ≤ Nat.fib m := Nat.fib_mono hrm
    omega
  · have h1 : Nat.fib (m + 1) ≤ Nat.fib r := Nat.fib_mono hmr
    omega

private theorem zeckWeight_zero : zeckWeight 0 = 0 := by
  rw [zeckWeight]; simp

private theorem fib_lt_fib_succ {m : ℕ} (hm : 2 ≤ m) : Nat.fib m < Nat.fib (m + 1) := by
  have heq : m + 1 = (m - 1) + 2 := by omega
  rw [heq, Nat.fib_add_two]
  have h1 : m - 1 + 1 = m := by omega
  rw [h1]
  have hpos : 0 < Nat.fib (m - 1) := Nat.fib_pos.mpr (by omega)
  omega

private theorem zeckWeight_fib {m : ℕ} (hm : 2 ≤ m) : zeckWeight (Nat.fib m) = 1 := by
  have hpos : 1 ≤ Nat.fib m := Nat.fib_pos.mpr (by omega)
  have hmf : maxFibLe (Nat.fib m) = Nat.fib m :=
    maxFibLe_eq_of_bounds hpos le_rfl (fib_lt_fib_succ hm)
  rw [zeckWeight]
  simp [show Nat.fib m ≠ 0 by omega, hmf, zeckWeight_zero]

private theorem zeckWeight_fib_add_fib {i j : ℕ} (hi : 2 ≤ i) (hij : i < j) :
    zeckWeight (Nat.fib i + Nat.fib j) ≤ 2 := by
  by_cases hconsec : j = i + 1
  · subst hconsec
    have hsum : Nat.fib i + Nat.fib (i + 1) = Nat.fib (i + 2) := (Nat.fib_add_two).symm
    rw [hsum, zeckWeight_fib (by omega)]
    omega
  · have hgap : i + 2 ≤ j := by omega
    have h1 : Nat.fib i < Nat.fib (j - 1) := by
      have hle : Nat.fib i ≤ Nat.fib (j - 2) := Nat.fib_mono (by omega)
      have hlt : Nat.fib (j - 2) < Nat.fib (j - 1) := by
        have hpos : 0 < Nat.fib (j - 3) := Nat.fib_pos.mpr (by omega)
        have heq : Nat.fib (j - 1) = Nat.fib (j - 3) + Nat.fib (j - 2) := by
          have : j - 1 = (j - 3) + 2 := by omega
          rw [this, Nat.fib_add_two]
          have : j - 3 + 1 = j - 2 := by omega
          rw [this]
        omega
      omega
    have hsum_lt : Nat.fib i + Nat.fib j < Nat.fib (j + 1) := by
      have heq : Nat.fib (j + 1) = Nat.fib (j - 1) + Nat.fib j := by
        have : j + 1 = (j - 1) + 2 := by omega
        rw [this, Nat.fib_add_two]
        have : j - 1 + 1 = j := by omega
        rw [this]
      omega
    have hpos : 1 ≤ Nat.fib i + Nat.fib j := by
      have := Nat.fib_pos.mpr (show 0 < i by omega)
      omega
    have hmf : maxFibLe (Nat.fib i + Nat.fib j) = Nat.fib j :=
      maxFibLe_eq_of_bounds hpos (Nat.le_add_left _ _) hsum_lt
    rw [zeckWeight]
    simp only [show Nat.fib i + Nat.fib j ≠ 0 by omega, ↓reduceIte, hmf, add_tsub_cancel_right,
      zeckWeight_fib hi]
    omega

/-- Universal sharpness: for every `k ≥ 2`, the canonical Fibonacci set
`{0, F_2, F_3, ..., F_{k-1}}` has size `k - 1` and satisfies `IsZeckTwoSumClique k`. -/
theorem fibSet_sharp (k : ℕ) (hk : 2 ≤ k) :
    ∃ S : Finset ℕ, IsZeckTwoSumClique k S ∧ S.card = k - 1 := by
  let fibs : Finset ℕ := (Finset.Ico 2 k).image Nat.fib
  let S : Finset ℕ := insert 0 fibs
  have hfib_strict : Set.InjOn Nat.fib (Finset.Ico 2 k : Set ℕ) := by
    intro a ha b hb hab
    simp only [Finset.coe_Ico, Set.mem_Ico] at ha hb
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : Nat.fib a < Nat.fib b :=
        lt_of_lt_of_le (fib_lt_fib_succ ha.1) (Nat.fib_mono hlt)
      omega
    · have h1 : Nat.fib b < Nat.fib a :=
        lt_of_lt_of_le (fib_lt_fib_succ hb.1) (Nat.fib_mono hgt)
      omega
  have h0_not_mem : (0 : ℕ) ∉ fibs := by
    intro hmem
    rcases Finset.mem_image.mp hmem with ⟨m, hm, hm0⟩
    have hm2 : 2 ≤ m := (Finset.mem_Ico.mp hm).1
    have hpos : 0 < Nat.fib m := Nat.fib_pos.mpr (by omega)
    omega
  refine ⟨S, ⟨?_, ?_⟩, ?_⟩
  · intro a ha
    rcases Finset.mem_insert.mp ha with rfl | hmem
    · exact Nat.fib_pos.mpr (by omega)
    · rcases Finset.mem_image.mp hmem with ⟨m, hm, rfl⟩
      rcases Finset.mem_Ico.mp hm with ⟨hm2, hmk⟩
      exact lt_of_lt_of_le (fib_lt_fib_succ hm2) (Nat.fib_mono hmk)
  · intro a ha b hb hab
    rcases Finset.mem_insert.mp ha with rfl | ha' <;>
    rcases Finset.mem_insert.mp hb with rfl | hb'
    · exact absurd rfl hab
    · rcases Finset.mem_image.mp hb' with ⟨j, hj, rfl⟩
      have hj2 : 2 ≤ j := (Finset.mem_Ico.mp hj).1
      rw [zero_add, zeckWeight_fib hj2]; omega
    · rcases Finset.mem_image.mp ha' with ⟨i, hi, rfl⟩
      have hi2 : 2 ≤ i := (Finset.mem_Ico.mp hi).1
      rw [add_zero, zeckWeight_fib hi2]; omega
    · rcases Finset.mem_image.mp ha' with ⟨i, hi, rfl⟩
      rcases Finset.mem_image.mp hb' with ⟨j, hj, rfl⟩
      have hi2 : 2 ≤ i := (Finset.mem_Ico.mp hi).1
      have hj2 : 2 ≤ j := (Finset.mem_Ico.mp hj).1
      have hij : i ≠ j := fun h => hab (congr_arg Nat.fib h)
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact zeckWeight_fib_add_fib hi2 hlt
      · rw [add_comm]; exact zeckWeight_fib_add_fib hj2 hgt
  · rw [Finset.card_insert_of_notMem h0_not_mem, Finset.card_image_of_injOn hfib_strict,
        Nat.card_Ico]
    omega

/-- Fuel-bounded evaluator matching `maxFibLoop` for kernel `decide` checks. -/
def maxFibFast : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, a, _ => a
  | fuel + 1, n, a, b => if b ≤ n ∧ 0 < a then maxFibFast fuel n b (a + b) else a

/-- Equivalence between `maxFibLoop` and `maxFibFast` when `n + 1 - b ≤ fuel`. -/
theorem maxFibLoop_eq_fast : ∀ fuel n a b, n + 1 - b ≤ fuel →
    maxFibLoop n a b = maxFibFast fuel n a b
  | 0, n, a, b, hle => by
    rw [maxFibLoop, maxFibFast]
    have : ¬ (b ≤ n ∧ 0 < a) := by omega
    simp [this]
  | fuel + 1, n, a, b, hle => by
    rw [maxFibLoop, maxFibFast]
    split_ifs with h
    · exact maxFibLoop_eq_fast fuel n b (a + b) (by omega)
    · rfl

/-- Fuel-bounded evaluator matching `zeckWeight` for kernel `decide` checks. -/
def zeckFast : ℕ → ℕ → ℕ
  | 0, _ => 0
  | fuel + 1, n =>
    if n = 0 then 0
    else 1 + zeckFast fuel (n - maxFibFast (n + 1) n 1 1)

/-- Equivalence between `zeckWeight` and `zeckFast` when `n ≤ fuel`. -/
theorem zeckWeight_eq_fast : ∀ fuel n, n ≤ fuel → zeckWeight n = zeckFast fuel n
  | 0, n, hn => by
    have h0 : n = 0 := by omega
    subst h0; rw [zeckWeight]; rfl
  | fuel + 1, n, hn => by
    rw [zeckWeight, zeckFast]
    split_ifs with h0
    · rfl
    · have hmf : maxFibLe n = maxFibFast (n + 1) n 1 1 :=
        maxFibLoop_eq_fast (n + 1) n 1 1 (by omega)
      have hpos : 0 < maxFibLe n := maxFibLoop_pos n 1 1 (by omega) (by omega)
      rw [← hmf, zeckWeight_eq_fast fuel (n - maxFibLe n) (by omega)]

/-- Sharpness of the threshold `k ≥ 8`: at `k = 7` (`F_7 = 13`), the non-Fibonacci set
`{0, 1, 2, 4, 6, 7, 9}` has cardinality `7 > 6 = 7 - 1` and satisfies `IsZeckTwoSumClique 7`. -/
theorem k7_exceeds_bound :
    ∃ S : Finset ℕ, IsZeckTwoSumClique 7 S ∧ S.card = 7 := by
  refine ⟨{0, 1, 2, 4, 6, 7, 9}, ⟨?_, ?_⟩, by decide⟩
  · intro a ha
    have h7 : Nat.fib 7 = 13 := by decide
    rw [h7]
    revert a ha
    decide
  · intro a ha b hb hab
    have hle : a + b ≤ 16 := by
      revert a ha b hb
      decide
    rw [zeckWeight_eq_fast 16 (a + b) hle]
    revert a ha b hb hab
    decide

end ZeckendorfTwoTermSumClique
