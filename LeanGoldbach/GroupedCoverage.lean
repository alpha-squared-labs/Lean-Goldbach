/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic

/-! Counting the exceptional addends in the grouped signed coefficient. -/

noncomputable section

open Finset Finset.HasAntidiagonal Filter

namespace LeanGoldbach

/-- Positive integers through N that are divisible by the square of an integer at least P. -/
def largeSquareDivisorAddends (N P : ℕ) : Finset ℕ :=
  (Icc P N).biUnion fun p => (range (N + 1)).filter fun n => n ≠ 0 ∧ p ^ 2 ∣ n
/-- Characterize an addend having a square divisor with base at least P. -/
theorem mem_largeSquareDivisorAddends_iff {N P n : ℕ} :
    n ∈ largeSquareDivisorAddends N P ↔ n ∈ Icc 1 N ∧ ∃ p : ℕ, P ≤ p ∧ p ^ 2 ∣ n := by
  constructor
  · intro h
    obtain ⟨p, hp, hn⟩ := mem_biUnion.mp h
    obtain ⟨hN, hn₀, hdiv⟩ := mem_filter.mp hn
    exact ⟨mem_Icc.mpr ⟨Nat.one_le_iff_ne_zero.mpr hn₀, Nat.le_of_lt_succ (mem_range.mp hN)⟩,
      p, (mem_Icc.mp hp).1, hdiv⟩
  · rintro ⟨hn, p, hp, hdiv⟩
    obtain ⟨hn₀, hN⟩ := mem_Icc.mp hn
    have hBase : p ∣ p ^ 2 := ⟨p, pow_two p⟩
    have hpN := (Nat.le_of_dvd (zero_lt_one.trans_le hn₀) (hBase.trans hdiv)).trans hN
    exact mem_biUnion.mpr ⟨p, mem_Icc.mpr ⟨hp, hpN⟩,
      mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le hN), Nat.one_le_iff_ne_zero.mp hn₀, hdiv⟩⟩
/-- Bound a reciprocal square by a telescoping difference of reciprocals. -/
private theorem reciprocalSquare_le_sub {r : ℝ} (hr : 1 < r) :
    1 / r ^ 2 ≤ 1 / (r - 1) - 1 / r := by
  have hr₀ := zero_lt_one.trans hr
  have hr₁ := sub_pos.mpr hr
  have hFrac : 1 / (r - 1) - 1 / r = 1 / ((r - 1) * r) := by
    field_simp [hr₀.ne', hr₁.ne']
    ring
  rw [hFrac]
  exact one_div_le_one_div_of_le (mul_pos hr₁ hr₀)
    (by rw [pow_two]; exact mul_le_mul_of_nonneg_right (sub_le_self _ zero_le_one) hr₀.le)
/-- Bound the sum of reciprocal squares from P onward by 1/(P−1). -/
private theorem reciprocalSquare_sum_Icc_le (N P : ℕ) (hP : 2 ≤ P) :
    (∑ p ∈ Icc P N, 1 / (p : ℝ) ^ 2) ≤ 1 / ((P : ℝ) - 1) := by
  rw [← Finset.Ico_succ_right_eq_Icc, Finset.sum_Ico_eq_sum_range]
  let K := N + 1 - P
  let f (i : ℕ) : ℝ := 1 / ((P : ℝ) + (i : ℝ) - 1)
  have hP' : (2 : ℝ) ≤ P := by exact_mod_cast hP
  calc
    _ ≤ ∑ i ∈ range K, (f i - f (i + 1)) := by
      refine sum_le_sum (fun i _ => ?_)
      have hi : (0 : ℝ) ≤ i := Nat.cast_nonneg i
      have hPi : (1 : ℝ) < (P : ℝ) + (i : ℝ) := by linarith only [hP', hi]
      have hNext : (P : ℝ) + ((i : ℝ) + 1) - 1 = (P : ℝ) + (i : ℝ) := by ring
      simpa only [f, Nat.cast_add, Nat.cast_one, hNext] using
        reciprocalSquare_le_sub hPi
    _ = f 0 - f K := Finset.sum_range_sub' f K
    _ ≤ _ := by
      have hf : 0 ≤ f K := by
        apply one_div_nonneg.mpr
        have hK : (0 : ℝ) ≤ K := Nat.cast_nonneg K
        linarith only [hP', hK]
      simpa only [f, Nat.cast_zero, add_zero] using sub_le_self (f 0) hf

/-- The elementary square-divisor tail has cardinality at most N/(P-1). -/
theorem card_largeSquareDivisorAddends_le {N P : ℕ} (hP : 2 ≤ P) :
    ((largeSquareDivisorAddends N P).card : ℝ) ≤ (N : ℝ) / ((P : ℝ) - 1) := by
  have hUnion : (largeSquareDivisorAddends N P).card ≤ ∑ p ∈ Icc P N, N / p ^ 2 := by
    refine Finset.card_biUnion_le.trans (Finset.sum_le_sum fun p _ => ?_)
    exact (Nat.card_multiples' N (p ^ 2)).le
  calc
    _ ≤ ∑ p ∈ Icc P N, ((N / p ^ 2 : ℕ) : ℝ) := by exact_mod_cast hUnion
    _ ≤ ∑ p ∈ Icc P N, (N : ℝ) * (1 / (p : ℝ) ^ 2) := by
      refine sum_le_sum (fun p _ => ?_)
      rw [mul_one_div, ← Nat.cast_pow]
      exact Nat.cast_div_le
    _ ≤ _ := by
      rw [← Finset.mul_sum, ← mul_one_div]
      exact mul_le_mul_of_nonneg_left (reciprocalSquare_sum_Icc_le N P hP) (Nat.cast_nonneg N)
/-- At most 2N/T addends up to N have a square divisor with base at least T. -/
theorem card_largeSquareDivisorAddends_real_le {N : ℕ} {T : ℝ} (hT : 2 ≤ T) :
    ((largeSquareDivisorAddends N ⌈T⌉₊).card : ℝ) ≤ 2 * (N : ℝ) / T := by
  have hP : 2 ≤ ⌈T⌉₊ := by exact_mod_cast hT.trans (Nat.le_ceil T)
  have hDenom : T / 2 ≤ (⌈T⌉₊ : ℝ) - 1 := by linarith only [hT, Nat.le_ceil T]
  calc
    _ ≤ (N : ℝ) / ((⌈T⌉₊ : ℝ) - 1) := card_largeSquareDivisorAddends_le hP
    _ ≤ (N : ℝ) / (T / 2) := div_le_div_of_nonneg_left (Nat.cast_nonneg _) (by linarith only [hT]) hDenom
    _ = _ := by ring

/-- The small addends and the large-square-divisor addends in the grouped comparison. -/
def groupedBadAddends (N small P : ℕ) : Finset ℕ :=
  Icc 1 (min small N) ∪ largeSquareDivisorAddends N P
/-- The discarded addends are small or divisible by a square with sufficiently large base. -/
theorem mem_groupedBadAddends_iff {N small P n : ℕ} :
    n ∈ groupedBadAddends N small P ↔
      n ∈ Icc 1 N ∧ (n ≤ small ∨ ∃ p : ℕ, P ≤ p ∧ p ^ 2 ∣ n) := by
  simp only [groupedBadAddends, mem_union, mem_largeSquareDivisorAddends_iff, mem_Icc, le_min_iff]
  tauto
/-- Bound the total discarded addends by the small cutoff plus the large-square-divisor bound. -/
theorem card_groupedBadAddends_le {N small : ℕ} {T : ℝ} (hT : 2 ≤ T) :
    ((groupedBadAddends N small ⌈T⌉₊).card : ℝ) ≤ small + 2 * (N : ℝ) / T := by
  have hSmall : ((Icc 1 (min small N)).card : ℝ) ≤ small := by
    rw [Nat.card_Icc]
    exact_mod_cast (show min small N + 1 - 1 ≤ small by omega)
  have hUnion : ((groupedBadAddends N small ⌈T⌉₊).card : ℝ) ≤
      ((Icc 1 (min small N)).card : ℝ) + ((largeSquareDivisorAddends N ⌈T⌉₊).card : ℝ) := by
    exact_mod_cast Finset.card_union_le (Icc 1 (min small N)) (largeSquareDivisorAddends N ⌈T⌉₊)
  exact hUnion.trans (add_le_add hSmall (card_largeSquareDivisorAddends_real_le hT))

/-- The usual small-addend cutoff for passing to normalized prime exponents. -/
def groupedSmallAddendCutoff (x : Scale) : ℕ := ⌊x.X / x.log ^ 8⌋₊

/-- Pairs in which at least one positive addend meets a discarded window. -/
def groupedBadAddendPairs (N small P : ℕ) : Finset (ℕ × ℕ) :=
  (antidiagonal N).filter fun ij => ij.1 ∈ groupedBadAddends N small P ∨ ij.2 ∈ groupedBadAddends N small P

/-- Reflection across the fixed centre doubles the exceptional addend count at most. -/
theorem card_antidiagonal_badAddends_le (N : ℕ) (B : Finset ℕ) :
    ((antidiagonal N).filter fun ij => ij.1 ∈ B ∨ ij.2 ∈ B).card ≤ 2 * B.card := by
  let first := (antidiagonal N).filter fun ij => ij.1 ∈ B
  let second := (antidiagonal N).filter fun ij => ij.2 ∈ B
  have hFirst : first.card ≤ B.card := by
    refine Finset.card_le_card_of_injOn Prod.fst (fun ij hij => (mem_filter.mp hij).2) ?_
    rintro ⟨a, b⟩ hi ⟨c, d⟩ hj (h : a = c)
    have h₁ := mem_antidiagonal.mp (mem_filter.mp hi).1
    have h₂ := mem_antidiagonal.mp (mem_filter.mp hj).1
    exact Prod.ext h (by dsimp at h₁ h₂; omega)
  have hSecond : second.card ≤ B.card := by
    refine Finset.card_le_card_of_injOn Prod.snd (fun ij hij => (mem_filter.mp hij).2) ?_
    rintro ⟨a, b⟩ hi ⟨c, d⟩ hj (h : b = d)
    have h₁ := mem_antidiagonal.mp (mem_filter.mp hi).1
    have h₂ := mem_antidiagonal.mp (mem_filter.mp hj).1
    exact Prod.ext (by dsimp at h₁ h₂; omega) h
  calc
    _ = (first ∪ second).card := by rw [Finset.filter_or]
    _ ≤ first.card + second.card := Finset.card_union_le _ _
    _ ≤ _ := by omega

/-- The number of pairs meeting either bad-addend window on the dyadic segment. -/
theorem card_groupedBadAddendPairs_le {N small : ℕ} {X z : ℝ} (hX : 0 < X)
    (hT : 2 ≤ X ^ z) (hN : (N : ℝ) ≤ 2 * X) :
    ((groupedBadAddendPairs N small ⌈X ^ z⌉₊).card : ℝ) ≤ 2 * (small + 4 * X ^ (1 - z)) := by
  let B := groupedBadAddends N small ⌈X ^ z⌉₊
  have hCard : (((antidiagonal N).filter fun ij => ij.1 ∈ B ∨ ij.2 ∈ B).card : ℝ) ≤
      2 * (B.card : ℝ) := by exact_mod_cast card_antidiagonal_badAddends_le N B
  have hTail : 2 * (N : ℝ) / (X ^ z) ≤ 4 * X ^ (1 - z) := by
    rw [Real.rpow_sub hX, Real.rpow_one, ← mul_div_assoc]
    exact div_le_div_of_nonneg_right (by linarith only [hN]) (Real.rpow_nonneg hX.le _)
  exact hCard.trans (mul_le_mul_of_nonneg_left
    ((card_groupedBadAddends_le hT).trans (add_le_add le_rfl hTail)) (by norm_num))

/-- The discarded-addend count times two logarithmic weights is o(X). -/
theorem eventually_groupedCoverageBudget_le {z C ε : ℝ} (hz : 0 < z) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X → 2 ≤ x.X ^ z ∧
      2 * (x.X / x.log ^ 8 + 4 * x.X ^ (1 - z)) * (C * x.log) ^ 2 ≤ ε * x.X := by
  obtain ⟨X₁, hX₁⟩ := eventually_atTop.mp ((tendsto_rpow_atTop hz).eventually (eventually_ge_atTop (2 : ℝ)))
  obtain ⟨X₂, _, hX₂⟩ := Scale.eventually_log_pow_le_rpow 2 (z / 2) (half_pos hz)
  have hLog : Tendsto (fun X : ℝ => Real.log (2 * X)) atTop atTop :=
    Real.tendsto_log_atTop.comp (tendsto_id.const_mul_atTop (by norm_num : (0 : ℝ) < 2))
  have hSmallLimit := ((tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 6)).comp hLog).const_mul (2 * C ^ 2)
  have hTailLimit := (tendsto_rpow_neg_atTop (half_pos hz)).const_mul (8 * C ^ 2)
  have hSmallEvent : ∀ᶠ X : ℝ in atTop, (2 * C ^ 2) * Real.log (2 * X) ^ (-(6 : ℝ)) < ε / 2 :=
    hSmallLimit.eventually_lt_const (by simpa using half_pos hε)
  have hTailEvent : ∀ᶠ X : ℝ in atTop, (8 * C ^ 2) * X ^ (-(z / 2)) < ε / 2 :=
    hTailLimit.eventually_lt_const (by simpa using half_pos hε)
  obtain ⟨X₃, hX₃⟩ := eventually_atTop.mp hSmallEvent
  obtain ⟨X₄, hX₄⟩ := eventually_atTop.mp hTailEvent
  refine ⟨max 2 (max X₁ (max X₂ (max X₃ X₄))), le_max_left _ _, ?_⟩
  intro x hx
  simp only [max_le_iff] at hx
  refine ⟨hX₁ x.X hx.2.1, ?_⟩
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hLogPos : 0 < x.log := Real.log_pos (by linarith only [x.two_le])
  have hSmall : 2 * C ^ 2 * (x.X / x.log ^ 8) * x.log ^ 2 ≤ (ε / 2) * x.X := calc
    _ = (2 * C ^ 2 * x.log ^ (-(6 : ℝ))) * x.X := by
      rw [Real.rpow_neg hLogPos.le, show (6 : ℝ) = (6 : ℕ) by norm_num, Real.rpow_natCast]
      field_simp [hLogPos.ne']
    _ ≤ _ := mul_le_mul_of_nonneg_right (hX₃ x.X hx.2.2.2.1).le hX.le
  have hTail : 8 * C ^ 2 * x.X ^ (1 - z) * x.log ^ 2 ≤ (ε / 2) * x.X := calc
    _ ≤ 8 * C ^ 2 * x.X ^ (1 - z) * x.X ^ (z / 2) := by gcongr; exact hX₂ x hx.2.2.1
    _ = (8 * C ^ 2 * x.X ^ (-(z / 2))) * x.X := by
      rw [mul_assoc, ← Real.rpow_add hX, show 1 - z + z / 2 = -(z / 2) + 1 by ring,
        Real.rpow_add hX, Real.rpow_one, ← mul_assoc]
    _ ≤ _ := mul_le_mul_of_nonneg_right (hX₄ x.X hx.2.2.2.2).le hX.le
  calc
    _ = 2 * C ^ 2 * (x.X / x.log ^ 8) * x.log ^ 2 + 8 * C ^ 2 * x.X ^ (1 - z) * x.log ^ 2 := by ring
    _ ≤ ε * x.X := by linarith only [hSmall, hTail]

end LeanGoldbach
