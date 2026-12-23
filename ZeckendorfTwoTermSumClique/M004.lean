/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import ZeckendorfTwoTermSumClique.Defs
public import ZeckendorfTwoTermSumClique.M003

import Mathlib.Tactic.Conv
import Mathlib.Tactic.Set

/-!
# Sporadic Common Neighbours of Two Top-Layer Vertices (`M004`)

Proves `sporadic_card_le_three`: at most `3` common neighbours of two top-layer
vertices `h₁ < h₂` in `[F_{k-1}, F_k)` lack a shared windowed top index.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique.M004

open ZeckendorfTwoTermSumClique.M003

/-- Canonical top representation of a positive `Fib + Fib` value: `n = F_t + F_a` with
`F_t ≤ n < F_{t+1}` and `a < t`. -/
theorem zr_canon_top {n : ℕ} (hn1 : 1 ≤ n) (hn : ∃ i j, n = Nat.fib i + Nat.fib j) :
    ∃ t a, 2 ≤ t ∧ Nat.fib t ≤ n ∧ n < Nat.fib (t + 1) ∧
      n = Nat.fib t + Nat.fib a ∧ a < t := by
  obtain ⟨t, ht2, h1, h2⟩ := zr_top_index hn1
  obtain ⟨a, ha⟩ := zr_sub_top_isFib hn ht2 h1 h2
  refine ⟨t, a, ht2, h1, h2, by omega, ?_⟩
  apply zr_fib_lt_of_fib_lt
  have e : Nat.fib (t + 1) = Nat.fib (t - 1) + Nat.fib t := by
    have h : t + 1 = (t - 1) + 2 := by omega
    rw [h, Nat.fib_add_two, show t - 1 + 1 = t by omega]
  have hm : Nat.fib (t - 1) ≤ Nat.fib t := Nat.fib_mono (by omega)
  omega

/-- Sporadic location: a common neighbour `v` of `h₁ < h₂` in `[F_{k-1}, F_k)` whose
two windowed representations never share a top index satisfies either
`v + h₁ = F_k + F_{k-2}`, or `v + h₁ = F_{k-1} + F_a` with `F_a = F_b + (F_{k-2} - d)`, `F_b ≥ 1`. -/
theorem zr_sporadic_location (k : ℕ) (hk : 9 ≤ k) (h₁ h₂ : ℕ)
    (h₁lo : Nat.fib (k - 1) ≤ h₁) (h₁₂ : h₁ < h₂) (h₂hi : h₂ < Nat.fib k)
    (v : ℕ) (hv : v < Nat.fib k)
    (hnr : ¬ ∃ t s s', k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ s' ≤ t ∧
      v + h₁ = Nat.fib t + Nat.fib s ∧ v + h₂ = Nat.fib t + Nat.fib s')
    (hw1 : ∃ t s, k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ v + h₁ = Nat.fib t + Nat.fib s)
    (hw2 : ∃ t s, k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ v + h₂ = Nat.fib t + Nat.fib s) :
    v + h₁ = Nat.fib k + Nat.fib (k - 2) ∨
      ∃ a b, v + h₁ = Nat.fib (k - 1) + Nat.fib a ∧
        Nat.fib a = Nat.fib b + (Nat.fib (k - 2) - (h₂ - h₁)) ∧ 1 ≤ Nat.fib b := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 3 := ⟨k - 3, by omega⟩
  rw [show j + 3 - 1 = j + 2 by omega] at h₁lo ⊢
  rw [show j + 3 - 2 = j + 1 by omega] at hnr ⊢
  have r1 : Nat.fib (j + 2) = Nat.fib j + Nat.fib (j + 1) := Nat.fib_add_two
  have r2 : Nat.fib (j + 3) = Nat.fib (j + 1) + Nat.fib (j + 2) := Nat.fib_add_two
  have r3 : Nat.fib (j + 4) = Nat.fib (j + 2) + Nat.fib (j + 3) := Nat.fib_add_two
  have r4 : Nat.fib (j + 5) = Nat.fib (j + 3) + Nat.fib (j + 4) := Nat.fib_add_two
  have hj : 1 ≤ Nat.fib j := Nat.fib_pos.mpr (by omega)
  have hfs1 : ∃ i i', v + h₁ = Nat.fib i + Nat.fib i' := by
    obtain ⟨t, s, -, -, -, h⟩ := hw1; exact ⟨t, s, h⟩
  have hfs2 : ∃ i i', v + h₂ = Nat.fib i + Nat.fib i' := by
    obtain ⟨t, s, -, -, -, h⟩ := hw2; exact ⟨t, s, h⟩
  obtain ⟨τ, a, hτ2, hτ1, hτ3, ha, haτ⟩ := zr_canon_top (by omega) hfs1
  obtain ⟨σ, b, hσ2, hσ1, hσ3, hb, hbσ⟩ := zr_canon_top (by omega) hfs2
  have hτlo : j + 2 ≤ τ := by
    have := zr_fib_lt_of_fib_lt (show Nat.fib (j + 2) < Nat.fib (τ + 1) by omega)
    omega
  have hτhi : τ ≤ j + 4 := by
    have := zr_fib_lt_of_fib_lt (show Nat.fib τ < Nat.fib (j + 5) by omega)
    omega
  have hστ : τ ≤ σ := by
    have := zr_fib_lt_of_fib_lt (show Nat.fib τ < Nat.fib (σ + 1) by omega)
    omega
  have hσhi : σ ≤ j + 4 := by
    have := zr_fib_lt_of_fib_lt (show Nat.fib σ < Nat.fib (j + 5) by omega)
    omega
  have hστ1 : σ ≤ τ + 1 := by
    have hm : Nat.fib (j + 1) ≤ Nat.fib τ := Nat.fib_mono (by omega)
    have e : Nat.fib (τ + 2) = Nat.fib τ + Nat.fib (τ + 1) := Nat.fib_add_two
    have := zr_fib_lt_of_fib_lt (show Nat.fib σ < Nat.fib (τ + 2) by omega)
    omega
  rcases (show σ = τ ∨ σ = τ + 1 by omega) with hs | hs
  · rw [hs] at hb hbσ
    exact absurd ⟨τ, a, b, by omega, by omega, by omega, by omega, ha, hb⟩ hnr
  · rw [hs] at hb hbσ hσ3
    have e : Nat.fib (τ + 1) = Nat.fib (τ - 1) + Nat.fib τ := by
      have h : τ + 1 = (τ - 1) + 2 := by omega
      rw [h, Nat.fib_add_two, show τ - 1 + 1 = τ by omega]
    by_cases hb0 : Nat.fib b = 0
    · exact absurd ⟨τ, a, τ - 1, by omega, by omega, by omega, by omega, ha, by omega⟩ hnr
    rcases (show τ = j + 2 ∨ τ = j + 3 by omega) with hτ | hτ
    · have e1 : Nat.fib τ = Nat.fib (j + 2) := by rw [hτ]
      have e2 : Nat.fib (τ + 1) = Nat.fib (j + 3) := by rw [hτ]
      right
      exact ⟨a, b, by omega, by omega, by omega⟩
    · have e1 : Nat.fib τ = Nat.fib (j + 3) := by rw [hτ]
      have e2 : Nat.fib (τ + 1) = Nat.fib (j + 4) := by rw [hτ]
      left
      have hx : Nat.fib a = Nat.fib j ∨ Nat.fib a = Nat.fib (j + 1) :=
        zr_fib_of_two ⟨a, rfl⟩ (by omega) (by omega)
      rcases hx with hx | hx
      · omega
      · omega

/-- At most `3` common neighbours of `h₁ < h₂` have no shared windowed top index. -/
theorem sporadic_card_le_three (k : ℕ) (hk : 9 ≤ k) (h₁ h₂ : ℕ)
    (h₁lo : Nat.fib (k - 1) ≤ h₁) (h₁₂ : h₁ < h₂) (h₂hi : h₂ < Nat.fib k)
    (U : Finset ℕ)
    (hU : ∀ v ∈ U, v < Nat.fib k ∧
      ¬ (∃ t s s', k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ s' ≤ t ∧
        v + h₁ = Nat.fib t + Nat.fib s ∧ v + h₂ = Nat.fib t + Nat.fib s') ∧
      (∃ t s, k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ v + h₁ = Nat.fib t + Nat.fib s) ∧
      (∃ t s, k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ v + h₂ = Nat.fib t + Nat.fib s)) :
    U.card ≤ 3 := by
  have r : Nat.fib k = Nat.fib (k - 2) + Nat.fib (k - 1) := by
    have h : k = (k - 2) + 2 := by omega
    conv_lhs => rw [h]
    rw [Nat.fib_add_two, show k - 2 + 1 = k - 1 by omega]
  set e := Nat.fib (k - 2) - (h₂ - h₁) with he
  have he1 : 1 ≤ e := by omega
  obtain ⟨p, -, hp1, hp2⟩ := zr_top_index he1
  have hsub : U.image (· + h₁) ⊆
      {Nat.fib k + Nat.fib (k - 2), Nat.fib (k - 1) + Nat.fib (p + 1),
        Nat.fib (k - 1) + Nat.fib (p + 2)} := by
    intro n hn
    obtain ⟨v, hvU, rfl⟩ := Finset.mem_image.mp hn
    obtain ⟨hv, hnr, hw1, hw2⟩ := hU v hvU
    rcases zr_sporadic_location k hk h₁ h₂ h₁lo h₁₂ h₂hi v hv hnr hw1 hw2 with h | h
    · simp [h]
    · obtain ⟨a, b, hn1, hab, hb1⟩ := h
      rcases zr_fib_diff_three he1 hp1 hp2 ⟨a, rfl⟩ (by omega) ⟨b, by omega⟩ with
        hx | hx | hx
      · omega
      · simp [hn1, hx]
      · simp [hn1, hx]
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ (add_left_injective h₁)] at hcard
  exact hcard.trans Finset.card_le_three

end ZeckendorfTwoTermSumClique.M004
