/-
Copyright (c) 2026 Tyler B. Hughes. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Tyler B. Hughes
Generated and checked by AI systems.
-/
module

public import ZeckendorfTwoTermSumClique.Defs
public import ZeckendorfTwoTermSumClique.M001
public import ZeckendorfTwoTermSumClique.M002
public import ZeckendorfTwoTermSumClique.M003
public import ZeckendorfTwoTermSumClique.M004
public import ZeckendorfTwoTermSumClique.M005
public import ZeckendorfTwoTermSumClique.M006

import Mathlib.Data.Finset.Range
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.Lemma

/-!
# Main Universal Upper Bound (`ZeckendorfTwoTermSumClique.Main`)

Assembles the universal `∀ k ≥ 8` bound `zeckendorf_two_term_sum_clique_bound`:
1. Bridge (`M001`): `zeckWeight n ≤ 2 → IsFibSum n`.
2. Finite base levels `8 ≤ k ≤ 12` (`M002`, `M006`): kernel-checked proper `(k - 1)`-colourings.
3. Top-layer induction for `k ≥ 12` (`M003`, `M004`, `M005`): either `≤ 1` element in `[F_k, F_{k+1})`
   (induction), or `≥ 2` elements which share at most `10` common neighbours (`≤ 7` regular + `≤ 3`
   sporadic), forcing `|S| ≤ 12 ≤ k`.
-/

@[expose] public section

namespace ZeckendorfTwoTermSumClique

/-- `n` is a sum of two Fibonacci numbers, `F_0 = 0` allowed (so `0` and every `F_i` count). -/
def IsFibSum (n : ℕ) : Prop :=
  ∃ i j : ℕ, n = Nat.fib i + Nat.fib j

/-- Additive form of the clique condition: all pairwise sums of distinct elements are
sums of two Fibonacci numbers. -/
def IsFibSumClique (k : ℕ) (S : Finset ℕ) : Prop :=
  (∀ a ∈ S, a < Nat.fib k) ∧
  (∀ a ∈ S, ∀ b ∈ S, a ≠ b → IsFibSum (a + b))

/-- Bridge on integers: Zeckendorf weight `≤ 2` implies a sum of two Fibonacci numbers. -/
theorem isFibSum_of_zeckWeight_le_two (n : ℕ) (h : zeckWeight n ≤ 2) : IsFibSum n :=
  M001.zr_zeckWeight_le_two h

/-- Base `k = 8`: the compatibility graph on `[0, 21)` has the explicit proper 7-colouring
`M002.zrCol8`, so every clique has at most `7` elements. -/
theorem fibSumClique_card_le_seven (S : Finset ℕ) (hS : IsFibSumClique 8 S) :
    S.card ≤ 7 := by
  have hf8 : Nat.fib 8 = 21 := by decide
  have hlt : ∀ a ∈ S, a < 21 := fun a ha => hf8 ▸ hS.1 a ha
  have hcol : ∀ a, a < 21 → M002.zrCol8 a < 7 := by decide
  have hinj : Set.InjOn M002.zrCol8 (S : Set ℕ) := by
    intro a ha b hb hab
    by_contra hne
    obtain ⟨i, j, hij⟩ : ∃ i j, a + b = Nat.fib i + Nat.fib j := hS.2 a ha b hb hne
    have ha' := hlt a ha
    have hb' := hlt b hb
    have hi : Nat.fib i ≤ 40 := by omega
    have hj : Nat.fib j ≤ 40 := by omega
    exact M002.zrCol8_proper ha' hb' (M002.zr_fib_index_lt_ten hi)
      (M002.zr_fib_index_lt_ten hj) hne hij hab
  have himg : S.image M002.zrCol8 ⊆ Finset.range 7 := by
    intro c hc
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hc
    exact Finset.mem_range.mpr (hcol a (hlt a ha))
  have := Finset.card_le_card himg
  rw [Finset.card_image_of_injOn hinj, Finset.card_range] at this
  exact this

/-- `n = F_t + F_s` with top index `t` in the window `[k - 2, k + 1]` and `s ≤ t`. -/
def WindowRep (k n : ℕ) : Prop :=
  ∃ t s, k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ n = Nat.fib t + Nat.fib s

/-- Regular common neighbour of `h₁ < h₂`: both sums `v + h₁`, `v + h₂` have windowed
representations with the same top index `t`, so `F_{s'} - F_s = h₂ - h₁`. -/
def IsRegularCN (k h₁ h₂ v : ℕ) : Prop :=
  ∃ t s s', k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ s' ≤ t ∧
    v + h₁ = Nat.fib t + Nat.fib s ∧ v + h₂ = Nat.fib t + Nat.fib s'

/-- Regular common neighbour whose upper low summand has the prescribed value `X = F_{s'}`. -/
def IsRegularCNAt (k h₁ h₂ X v : ℕ) : Prop :=
  ∃ t s s', k - 2 ≤ t ∧ t ≤ k + 1 ∧ s' ≤ t ∧ Nat.fib s' = X ∧
    v + h₁ = Nat.fib t + Nat.fib s ∧ v + h₂ = Nat.fib t + Nat.fib s'

lemma regular_at_card_le (k : ℕ) (hk : 9 ≤ k) (h₁ h₂ : ℕ)
    (h₁lo : Nat.fib (k - 1) ≤ h₁) (h₁₂ : h₁ < h₂) (X : ℕ) (R : Finset ℕ)
    (hR : ∀ v ∈ R, v < Nat.fib k ∧ IsRegularCNAt k h₁ h₂ X v) :
    R.card ≤ 2 ∨ (X = Nat.fib (k - 2) ∧ R.card ≤ 3) :=
  M005.regular_at_card_le k hk h₁ h₂ h₁lo h₁₂ X R hR

/-- Regular common neighbours number at most `7` for every difference. -/
lemma regular_card_le_seven (k : ℕ) (hk : 9 ≤ k) (h₁ h₂ : ℕ)
    (h₁lo : Nat.fib (k - 1) ≤ h₁) (h₁₂ : h₁ < h₂) (R : Finset ℕ)
    (hR : ∀ v ∈ R, v < Nat.fib k ∧ IsRegularCN k h₁ h₂ v) :
    R.card ≤ 7 := by
  classical
  obtain ⟨p, hp, hp1, hp2⟩ := M003.zr_top_index (n := h₂ - h₁) (by omega)
  have hpart : ∀ X, (R.filter (IsRegularCNAt k h₁ h₂ X)).card ≤ 2 ∨
      (X = Nat.fib (k - 2) ∧ (R.filter (IsRegularCNAt k h₁ h₂ X)).card ≤ 3) := by
    intro X
    refine regular_at_card_le k hk h₁ h₂ h₁lo h₁₂ X _ ?_
    intro v hv
    rw [Finset.mem_filter] at hv
    exact ⟨(hR v hv.1).1, hv.2⟩
  have hsub : R ⊆ R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib p)) ∪
      R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib (p + 1))) ∪
      R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib (p + 2))) := by
    intro v hv
    obtain ⟨hvk, t, s, s', ht1, ht2, hst, hs't, he1, he2⟩ := hR v hv
    have hx := M003.zr_fib_diff_three (e := h₂ - h₁) (x := Nat.fib s') (by omega) hp1 hp2
      ⟨s', rfl⟩ (by omega) ⟨s, by omega⟩
    have hP : ∀ X, Nat.fib s' = X → IsRegularCNAt k h₁ h₂ X v :=
      fun X hX => ⟨t, s, s', ht1, ht2, hs't, hX, he1, he2⟩
    simp only [Finset.mem_union, Finset.mem_filter]
    rcases hx with h | h | h
    · exact Or.inl (Or.inl ⟨hv, hP _ h⟩)
    · exact Or.inl (Or.inr ⟨hv, hP _ h⟩)
    · exact Or.inr ⟨hv, hP _ h⟩
  have hu1 := Finset.card_union_le (R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib p)) ∪
      R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib (p + 1))))
    (R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib (p + 2))))
  have hu2 := Finset.card_union_le (R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib p)))
    (R.filter (IsRegularCNAt k h₁ h₂ (Nat.fib (p + 1))))
  have hle := Finset.card_le_card hsub
  have e1 : Nat.fib (p + 1) = Nat.fib (p - 1) + Nat.fib p := by
    have : p + 1 = (p - 1) + 2 := by omega
    rw [this, Nat.fib_add_two, show p - 1 + 1 = p by omega]
  have e2 : Nat.fib (p + 2) = Nat.fib p + Nat.fib (p + 1) := Nat.fib_add_two
  have q1 : 0 < Nat.fib (p - 1) := Nat.fib_pos.mpr (by omega)
  have q2 : 0 < Nat.fib p := Nat.fib_pos.mpr (by omega)
  rcases hpart (Nat.fib p) with h1 | h1 <;> rcases hpart (Nat.fib (p + 1)) with h2 | h2 <;>
    rcases hpart (Nat.fib (p + 2)) with h3 | h3 <;> omega

lemma sporadic_card_le_three (k : ℕ) (hk : 9 ≤ k) (h₁ h₂ : ℕ)
    (h₁lo : Nat.fib (k - 1) ≤ h₁) (h₁₂ : h₁ < h₂) (h₂hi : h₂ < Nat.fib k)
    (U : Finset ℕ)
    (hU : ∀ v ∈ U, v < Nat.fib k ∧ ¬ IsRegularCN k h₁ h₂ v ∧
      WindowRep k (v + h₁) ∧ WindowRep k (v + h₂)) :
    U.card ≤ 3 :=
  M004.sporadic_card_le_three k hk h₁ h₂ h₁lo h₁₂ h₂hi U hU

lemma fibSum_window_rep (k : ℕ) (hk : 9 ≤ k) (n : ℕ) (hlo : Nat.fib (k - 1) ≤ n)
    (hhi : n < 2 * Nat.fib k) (hn : IsFibSum n) :
    ∃ t s, k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ n = Nat.fib t + Nat.fib s := by
  have key : ∀ i j, j ≤ i → Nat.fib (k - 1) ≤ Nat.fib i + Nat.fib j →
      Nat.fib i + Nat.fib j < 2 * Nat.fib k →
      ∃ t s, k - 2 ≤ t ∧ t ≤ k + 1 ∧ s ≤ t ∧ Nat.fib i + Nat.fib j = Nat.fib t + Nat.fib s := by
    intro i j hji hl hh
    have hfj : Nat.fib j ≤ Nat.fib i := Nat.fib_mono hji
    refine ⟨i, j, ?_, ?_, hji, rfl⟩
    · by_contra hc
      have h1 : Nat.fib i ≤ Nat.fib (k - 3) := Nat.fib_mono (by omega)
      have h2 : Nat.fib (k - 1) = Nat.fib (k - 3) + Nat.fib (k - 2) := by
        have e1 : k - 1 = (k - 3) + 2 := by omega
        have e2 : k - 3 + 1 = k - 2 := by omega
        rw [e1, Nat.fib_add_two, e2]
      have h3 : Nat.fib (k - 3) < Nat.fib (k - 2) := by
        have e1 : k - 3 = (k - 5) + 2 := by omega
        have e2 : k - 2 = (k - 4) + 2 := by omega
        rw [e1, e2]
        exact Nat.fib_add_two_strictMono (by omega)
      omega
    · by_contra hc
      have h1 : Nat.fib (k + 2) ≤ Nat.fib i := Nat.fib_mono (by omega)
      have h2 : Nat.fib (k + 2) = Nat.fib k + Nat.fib (k + 1) := Nat.fib_add_two
      have h3 : Nat.fib k ≤ Nat.fib (k + 1) := Nat.fib_mono (by omega)
      omega
  obtain ⟨i, j, rfl⟩ := hn
  rcases le_total j i with h | h
  · exact key i j h hlo hhi
  · obtain ⟨t, s, h1, h2, h3, h4⟩ := key j i h (by omega) (by omega)
    exact ⟨t, s, h1, h2, h3, by omega⟩

/-- Two top-layer vertices have at most `10` common neighbours (`≤ 7` regular + `≤ 3` sporadic). -/
theorem top_pair_common_card_le_ten (k : ℕ) (hk : 9 ≤ k) (h₁ h₂ : ℕ)
    (h₁lo : Nat.fib (k - 1) ≤ h₁) (h₁₂ : h₁ < h₂) (h₂hi : h₂ < Nat.fib k)
    (T : Finset ℕ)
    (hT : ∀ v ∈ T, v < Nat.fib k ∧ IsFibSum (v + h₁) ∧ IsFibSum (v + h₂)) :
    T.card ≤ 10 := by
  classical
  have hsplit : (T.filter (fun v => IsRegularCN k h₁ h₂ v)).card +
      (T.filter (fun v => ¬ IsRegularCN k h₁ h₂ v)).card = T.card :=
    Finset.card_filter_add_card_filter_not _
  have hA := regular_card_le_seven k hk h₁ h₂ h₁lo h₁₂
    (T.filter (fun v => IsRegularCN k h₁ h₂ v)) (by
      intro v hv
      rw [Finset.mem_filter] at hv
      exact ⟨(hT v hv.1).1, hv.2⟩)
  have hB := sporadic_card_le_three k hk h₁ h₂ h₁lo h₁₂ h₂hi
    (T.filter (fun v => ¬ IsRegularCN k h₁ h₂ v)) (by
      intro v hv
      rw [Finset.mem_filter] at hv
      obtain ⟨h1, h4, h5⟩ := hT v hv.1
      exact ⟨h1, hv.2, fibSum_window_rep k hk (v + h₁) (by omega) (by omega) h4,
        fibSum_window_rep k hk (v + h₂) (by omega) (by omega) h5⟩)
  omega

/-- Bridge: a Zeckendorf two-sum clique is an additive `Fib + Fib` clique. -/
theorem isFibSumClique_of_isZeckTwoSumClique {k : ℕ} {S : Finset ℕ}
    (hS : IsZeckTwoSumClique k S) : IsFibSumClique k S :=
  ⟨hS.1, fun _ ha _ hb hab => M001.zr_clique_sum_fib hS ha hb hab⟩

/-- Two top-layer elements force `|S| ≤ 12`. -/
theorem card_le_twelve_of_two_top {k : ℕ} (hk : 9 ≤ k) {S : Finset ℕ}
    (hS : IsFibSumClique k S) {a b : ℕ} (ha : a ∈ S) (hb : b ∈ S)
    (hka : Nat.fib (k - 1) ≤ a) (hab : a < b) : S.card ≤ 12 := by
  have hbS : b ∈ S.erase a := Finset.mem_erase.mpr ⟨hab.ne', hb⟩
  have h1 : (S.erase a).card + 1 = S.card := Finset.card_erase_add_one ha
  have h2 : ((S.erase a).erase b).card + 1 = (S.erase a).card :=
    Finset.card_erase_add_one hbS
  have hT := top_pair_common_card_le_ten k hk a b hka hab (hS.1 b hb)
    ((S.erase a).erase b) (by
      intro v hv
      have hvb : v ≠ b := Finset.ne_of_mem_erase hv
      have hv' : v ∈ S.erase a := Finset.mem_of_mem_erase hv
      have hva : v ≠ a := Finset.ne_of_mem_erase hv'
      have hvS : v ∈ S := Finset.mem_of_mem_erase hv'
      exact ⟨hS.1 v hvS, hS.2 v hvS a ha hva, hS.2 v hvS b hb hvb⟩)
  omega

/-- Colouring reduction for additive cliques. -/
theorem fibSumClique_card_le_of_colouring {k m : ℕ} (c : ℕ → ℕ)
    (hc : ∀ a, a < Nat.fib k → c a < m)
    (hprop : ∀ a b, a < Nat.fib k → b < Nat.fib k → a ≠ b → IsFibSum (a + b) → c a ≠ c b)
    {S : Finset ℕ} (hS : IsFibSumClique k S) : S.card ≤ m := by
  have hinj : Set.InjOn c (S : Set ℕ) := by
    intro a ha b hb hab
    by_contra hne
    exact hprop a b (hS.1 a ha) (hS.1 b hb) hne (hS.2 a ha b hb hne) hab
  have hmaps : Set.MapsTo c (S : Set ℕ) (Finset.range m : Set ℕ) := by
    intro a ha
    simpa using hc a (hS.1 a ha)
  simpa using Finset.card_le_card_of_injOn c hmaps hinj

lemma level_colouring_nine :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 9 → c a < 8) ∧
      (∀ a b, a < Nat.fib 9 → b < Nat.fib 9 → a ≠ b → IsFibSum (a + b) → c a ≠ c b) :=
  M006.level_colouring_nine

lemma level_colouring_ten :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 10 → c a < 9) ∧
      (∀ a b, a < Nat.fib 10 → b < Nat.fib 10 → a ≠ b → IsFibSum (a + b) → c a ≠ c b) :=
  M006.level_colouring_ten

lemma level_colouring_eleven :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 11 → c a < 10) ∧
      (∀ a b, a < Nat.fib 11 → b < Nat.fib 11 → a ≠ b → IsFibSum (a + b) → c a ≠ c b) :=
  M006.level_colouring_eleven

lemma level_colouring_twelve :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib 12 → c a < 11) ∧
      (∀ a b, a < Nat.fib 12 → b < Nat.fib 12 → a ≠ b → IsFibSum (a + b) → c a ≠ c b) :=
  M006.level_colouring_twelve

/-- Proper `(K - 1)`-colourings at the finite levels `9 ≤ K ≤ 12`. -/
theorem small_level_colouring (K : ℕ) (h9 : 9 ≤ K) (h12 : K ≤ 12) :
    ∃ c : ℕ → ℕ, (∀ a, a < Nat.fib K → c a < K - 1) ∧
      (∀ a b, a < Nat.fib K → b < Nat.fib K → a ≠ b → IsFibSum (a + b) → c a ≠ c b) := by
  rcases (show K = 9 ∨ K = 10 ∨ K = 11 ∨ K = 12 by omega) with rfl | rfl | rfl | rfl
  · exact level_colouring_nine
  · exact level_colouring_ten
  · exact level_colouring_eleven
  · exact level_colouring_twelve

/-- The bound at the finitely many levels `8 ≤ k ≤ 12`. -/
theorem fibSumClique_card_le_small (k : ℕ) (hk : 8 ≤ k) (hk' : k ≤ 12) (S : Finset ℕ)
    (hS : IsFibSumClique k S) : S.card ≤ k - 1 := by
  rcases Nat.lt_or_ge k 9 with h | h
  · obtain rfl : k = 8 := by omega
    exact fibSumClique_card_le_seven S hS
  · obtain ⟨c, hc, hprop⟩ := small_level_colouring k h hk'
    exact fibSumClique_card_le_of_colouring c hc hprop hS

/-- Restricting a clique to the elements below `F_k` gives a clique at level `k`. -/
theorem isFibSumClique_filter_lt {k : ℕ} {S : Finset ℕ} (hS : IsFibSumClique (k + 1) S) :
    IsFibSumClique k (S.filter (· < Nat.fib k)) := by
  refine ⟨fun a ha => (Finset.mem_filter.mp ha).2, fun a ha b hb hab => ?_⟩
  exact hS.2 a (Finset.mem_filter.mp ha).1 b (Finset.mem_filter.mp hb).1 hab

/-- Levels `k ≥ 12`, by induction from the base `k = 12`: either at most one element lies in
the top layer `[F_k, F_{k+1})` (induction), or two do and `|S| ≤ 12 ≤ k`. -/
theorem fibSumClique_card_le_large (k : ℕ) (hk : 12 ≤ k) (S : Finset ℕ)
    (hS : IsFibSumClique k S) : S.card ≤ k - 1 := by
  induction k, hk using Nat.le_induction generalizing S with
  | base => exact fibSumClique_card_le_small 12 (by omega) le_rfl S hS
  | succ k hk ih =>
    by_cases htwo : ∃ a ∈ S, ∃ b ∈ S, Nat.fib k ≤ a ∧ a < b
    · obtain ⟨a, ha, b, hb, hka, hab⟩ := htwo
      have h12 := card_le_twelve_of_two_top (k := k + 1) (by omega) hS ha hb
        (by simpa using hka) hab
      omega
    · simp only [not_exists, not_and, not_lt] at htwo
      have hL := ih (S.filter (· < Nat.fib k)) (isFibSumClique_filter_lt hS)
      have hH : (S.filter (fun x => ¬ x < Nat.fib k)).card ≤ 1 := by
        refine Finset.card_le_one.mpr fun a ha b hb => ?_
        rw [Finset.mem_filter] at ha hb
        rcases lt_trichotomy a b with h | h | h
        · exact absurd h (not_lt.mpr (htwo a ha.1 b hb.1 (not_lt.mp ha.2)))
        · exact h
        · exact absurd h (not_lt.mpr (htwo b hb.1 a ha.1 (not_lt.mp hb.2)))
      have hsplit : (S.filter (· < Nat.fib k)).card +
          (S.filter (fun x => ¬ x < Nat.fib k)).card = S.card :=
        Finset.card_filter_add_card_filter_not _
      omega

/-- Additive form of the main bound: finite levels by colourings, large levels by induction. -/
theorem fibSumClique_card_le (k : ℕ) (hk : 8 ≤ k) (S : Finset ℕ)
    (hS : IsFibSumClique k S) : S.card ≤ k - 1 := by
  rcases Nat.lt_or_ge k 13 with h | h
  · exact fibSumClique_card_le_small k hk (by omega) S hS
  · exact fibSumClique_card_le_large k (by omega) S hS

/-- Main theorem: for every integer `k ≥ 8` and every finite set `S ⊆ {0, 1, ..., F_k - 1}`
such that `zeckWeight (a + b) ≤ 2` for all distinct `a, b ∈ S`, `|S| ≤ k - 1`. -/
theorem zeckendorf_two_term_sum_clique_bound (k : ℕ) (hk : 8 ≤ k)
    (S : Finset ℕ) (hS : IsZeckTwoSumClique k S) : S.card ≤ k - 1 :=
  fibSumClique_card_le k hk S (isFibSumClique_of_isZeckTwoSumClique hS)

end ZeckendorfTwoTermSumClique
