/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import ZeckendorfTwoTermSumClique.Defs
public import ZeckendorfTwoTermSumClique.M003

import Mathlib.Tactic

/-!
# Regular Common Neighbours with a Prescribed Upper Low Summand (`M005`)

Proves `regular_at_card_le`: regular common neighbours of `h₁ < h₂` whose upper low
summand equals `X` number at most `2`, or at most `3` when `X = F_{k-2}`.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique.M005

open ZeckendorfTwoTermSumClique.M003

/-- Regular common neighbours of `h₁ < h₂` whose upper low summand equals `X` number
at most `2`, or at most `3` when `X = F_{k-2}`. -/
theorem regular_at_card_le (k : ℕ) (hk : 9 ≤ k) (h₁ h₂ : ℕ)
    (h₁lo : Nat.fib (k - 1) ≤ h₁) (h₁₂ : h₁ < h₂) (X : ℕ) (R : Finset ℕ)
    (hR : ∀ v ∈ R, v < Nat.fib k ∧
      ∃ t s s', k - 2 ≤ t ∧ t ≤ k + 1 ∧ s' ≤ t ∧ Nat.fib s' = X ∧
        v + h₁ = Nat.fib t + Nat.fib s ∧ v + h₂ = Nat.fib t + Nat.fib s') :
    R.card ≤ 2 ∨ (X = Nat.fib (k - 2) ∧ R.card ≤ 3) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 3 := ⟨k - 3, by omega⟩
  rw [show j + 3 - 1 = j + 2 by omega] at h₁lo
  rw [show j + 3 - 2 = j + 1 by omega] at hR ⊢
  have r2 : Nat.fib (j + 2) = Nat.fib j + Nat.fib (j + 1) := Nat.fib_add_two
  have r3 : Nat.fib (j + 3) = Nat.fib (j + 1) + Nat.fib (j + 2) := Nat.fib_add_two
  have r4 : Nat.fib (j + 4) = Nat.fib (j + 2) + Nat.fib (j + 3) := Nat.fib_add_two
  have hj : 1 ≤ Nat.fib j := Nat.fib_pos.mpr (by omega)
  have hpos : ∀ v ∈ R, (v + h₂ = Nat.fib (j + 1) + X ∧ X = Nat.fib (j + 1)) ∨
      v + h₂ = Nat.fib (j + 2) + X ∨ v + h₂ = Nat.fib (j + 3) + X ∨
      v + h₂ = Nat.fib (j + 4) + X := by
    intro v hv
    obtain ⟨-, t, s, s', ht1, ht2, hs't, hX, he1, he2⟩ := hR v hv
    rw [hX] at he2
    rcases (show t = j + 1 ∨ t = j + 2 ∨ t = j + 3 ∨ t = j + 4 by omega) with
      rfl | rfl | rfl | rfl
    · left
      refine ⟨he2, ?_⟩
      have hXle : X ≤ Nat.fib (j + 1) := hX ▸ Nat.fib_mono hs't
      have hXlo : Nat.fib j ≤ X := by omega
      have hXhi : X < Nat.fib (j + 2) := by omega
      rcases zr_fib_of_two (a := j) ⟨s', hX.symm⟩ hXlo hXhi with h | h
      · omega
      · exact h
    · exact Or.inr (Or.inl he2)
    · exact Or.inr (Or.inr (Or.inl he2))
    · exact Or.inr (Or.inr (Or.inr he2))
  have hcard : (R.image (· + h₂)).card = R.card :=
    Finset.card_image_of_injective R (add_left_injective h₂)
  rw [← hcard]
  by_cases hA : ∃ w ∈ R, w + h₂ = Nat.fib (j + 1) + X ∧ X = Nat.fib (j + 1)
  · obtain ⟨w, hwR, hw, hXf⟩ := hA
    have hwk := (hR w hwR).1
    right
    refine ⟨hXf, ?_⟩
    have hsub : R.image (· + h₂) ⊆
        {Nat.fib (j + 1) + X, Nat.fib (j + 2) + X, Nat.fib (j + 3) + X} := by
      intro n hn
      obtain ⟨v, hvR, rfl⟩ := Finset.mem_image.mp hn
      have hvk := (hR v hvR).1
      rcases hpos v hvR with h | h | h | h
      · simp [h.1]
      · simp [h]
      · simp [h]
      · omega
    exact (Finset.card_le_card hsub).trans Finset.card_le_three
  · left
    by_cases hB : ∃ w ∈ R, w + h₂ = Nat.fib (j + 4) + X
    · obtain ⟨w, hwR, hw⟩ := hB
      have hwk := (hR w hwR).1
      have hsub : R.image (· + h₂) ⊆ {Nat.fib (j + 3) + X, Nat.fib (j + 4) + X} := by
        intro n hn
        obtain ⟨v, hvR, rfl⟩ := Finset.mem_image.mp hn
        have hvk := (hR v hvR).1
        rcases hpos v hvR with h | h | h | h
        · exact absurd ⟨v, hvR, h⟩ hA
        · omega
        · simp [h]
        · simp [h]
      exact (Finset.card_le_card hsub).trans Finset.card_le_two
    · have hsub : R.image (· + h₂) ⊆ {Nat.fib (j + 2) + X, Nat.fib (j + 3) + X} := by
        intro n hn
        obtain ⟨v, hvR, rfl⟩ := Finset.mem_image.mp hn
        rcases hpos v hvR with h | h | h | h
        · exact absurd ⟨v, hvR, h⟩ hA
        · simp [h]
        · simp [h]
        · exact absurd ⟨v, hvR, h⟩ hB
      exact (Finset.card_le_card hsub).trans Finset.card_le_two

end ZeckendorfTwoTermSumClique.M005
