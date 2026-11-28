/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLargeRowCompensation

/-! Stability of the cofactor density under a change of its roughness cutoff. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Admitting additional positive exponents can only increase the cofactor density. -/
theorem cubeRootCofactorDensity_mono {I J : Set ℝ} (hI : MeasurableSet I) (hJ : MeasurableSet J)
    {ℓ : ℝ} (hℓ : 0 < ℓ) (hLower : J ⊆ Set.Ici ℓ) (hIJ : I ⊆ J) (n : ℕ) (t : ℝ) :
    cubeRootCofactorDensity I n t ≤ cubeRootCofactorDensity J n t := by
  unfold cubeRootCofactorDensity
  refine sum_le_sum fun k _ => div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _)
  unfold cubeRootCofactorPowerDensity
  refine integral_mono (integrable_cubeRootCofactorHarmonic hI hℓ (hIJ.trans hLower) k t)
    (integrable_cubeRootCofactorHarmonic hJ hℓ hLower k t) (fun y => ?_)
  unfold cubeRootCofactorHarmonic
  have hNonneg {s : ℝ} (hs : s ∈ J) : 0 ≤ s⁻¹ := inv_nonneg.mpr (hℓ.le.trans (hLower hs))
  refine prod_le_prod₀ (fun i _ => Set.indicator_nonneg (fun s hs => hNonneg (hIJ hs)) _) (fun i _ => ?_)
  by_cases hi : cubeRootSimplexLift t y i ∈ I
  · rw [Set.indicator_of_mem hi, Set.indicator_of_mem (hIJ hi)]
  · rw [Set.indicator_of_notMem hi]
    exact Set.indicator_nonneg (fun _ hs => hNonneg hs) _
/-- The translated cofactor integral vanishes when the total mass cannot accommodate two allowed atoms. -/
private theorem cofactor_integral_eq_zero_of_lt_two_mul {I : Set ℝ} (hI : MeasurableSet I) {ℓ t : ℝ}
    (hℓ : 0 < ℓ) (hLower : I ⊆ Set.Ici ℓ) (ht : t < 2 * ℓ) (n : ℕ) :
    (∫ x in I, cubeRootCofactorDensity I n (t - x)) = 0 := by
  refine (setIntegral_congr_fun hI (g := fun _ => 0) (fun x hx => ?_)).trans (integral_zero _ _)
  have hxℓ : ℓ ≤ x := hLower hx
  exact cubeRootCofactorDensity_eq_zero_of_lt hℓ hLower n (by linarith only [ht, hxℓ])

/-- At most one undamped indicator of the strip can survive, from the one-prime term.
The other contributions are bounded uniformly in the number of primes. -/
theorem cubeRootCofactorDensity_cutoff_error_le {I : Set ℝ} (hI : MeasurableSet I) {ℓ w₀ w : ℝ}
    (hℓ : 0 < ℓ) (hℓ₀ : ℓ ≤ w₀) (hLower : I ⊆ Set.Ici w₀) (h₀w : w₀ ≤ w) (n : ℕ) (t : ℝ) :
    cubeRootCofactorDensity I n t - cubeRootCofactorDensity (I ∩ Set.Ici w) n t ≤
      (Set.Ico w₀ w).indicator (fun _ => ℓ⁻¹) t + ℓ⁻¹ ^ 2 * (w - w₀) := by
  let J := I ∩ Set.Ici w
  let A := Set.Ico w₀ w
  let L := ℓ⁻¹
  let δ := w - w₀
  have hL : 0 ≤ L := inv_nonneg.mpr hℓ.le
  have hδ : 0 ≤ δ := sub_nonneg.mpr h₀w
  have hJ : MeasurableSet J := hI.inter measurableSet_Ici
  have hJSub : J ⊆ I := Set.inter_subset_left
  have hILower : I ⊆ Set.Ici ℓ := fun _ hx => hℓ₀.trans (hLower hx)
  have hJLower : J ⊆ Set.Ici ℓ := hJSub.trans hILower
  have hRemoved : I \ J ⊆ A := fun x hx =>
    ⟨hLower hx.1, lt_of_not_ge (fun h => hx.2 ⟨hx.1, h⟩)⟩
  have hIndicator (v : ℝ) : I.indicator (fun _ => (1 : ℝ)) v - J.indicator (fun _ => 1) v ≤
      A.indicator (fun _ => 1) v := by
    by_cases hv : v ∈ I
    · by_cases hw : w ≤ v
      · simp only [Set.indicator_of_mem hv, Set.indicator_of_mem (show v ∈ J from ⟨hv, hw⟩), sub_self]
        exact Set.indicator_nonneg (fun _ _ => zero_le_one) _
      · have hvJ : v ∉ J := fun h => hw h.2
        simp only [Set.indicator_of_mem hv, Set.indicator_of_notMem hvJ, Set.indicator_of_mem (hRemoved ⟨hv, hvJ⟩),
          sub_zero, le_refl]
    · have hvJ : v ∉ J := fun h => hv (hJSub h)
      simp only [Set.indicator_of_notMem hv, Set.indicator_of_notMem hvJ, sub_zero]
      exact Set.indicator_nonneg (fun _ _ => zero_le_one) _
  have hIndicator_mul (v : ℝ) (hv : ℓ ≤ v) : A.indicator (fun _ => (1 : ℝ)) v ≤
      v * A.indicator (fun _ => L) v := by
    by_cases h : v ∈ A
    · simp only [Set.indicator_of_mem h]
      exact le_of_eq (mul_inv_cancel₀ hℓ.ne').symm |>.trans (mul_le_mul_of_nonneg_right hv hL)
    · simp only [Set.indicator_of_notMem h, mul_zero, le_refl]
  change cubeRootCofactorDensity I n t - cubeRootCofactorDensity J n t ≤
    A.indicator (fun _ => L) t + L ^ 2 * δ
  induction n generalizing t with
  | zero =>
    simp only [cubeRootCofactorDensity, range_zero, sum_empty, sub_zero]
    exact add_nonneg (Set.indicator_nonneg (fun _ _ => hL) _) (mul_nonneg (sq_nonneg L) hδ)
  | succ n ih =>
    by_cases ht : t < ℓ
    · rw [cubeRootCofactorDensity_eq_zero_of_lt hℓ hILower _ ht,
        cubeRootCofactorDensity_eq_zero_of_lt hℓ hJLower _ ht, sub_zero]
      exact add_nonneg (Set.indicator_nonneg (fun _ _ => hL) _) (mul_nonneg (sq_nonneg L) hδ)
    have hℓt : ℓ ≤ t := le_of_not_gt ht
    have ht₀ : 0 < t := hℓ.trans_le hℓt
    rw [← mul_le_mul_iff_of_pos_left ht₀, mul_sub, mul_add,
      cubeRootCofactorDensity_recurrence hI hℓ hILower n t, cubeRootCofactorDensity_recurrence hJ hℓ hJLower n t]
    have hConv : (∫ x in I, cubeRootCofactorDensity I n (t - x)) -
        (∫ x in J, cubeRootCofactorDensity J n (t - x)) ≤ t * (L ^ 2 * δ) := by
      by_cases hShort : t < 2 * ℓ
      · rw [cofactor_integral_eq_zero_of_lt_two_mul hI hℓ hILower hShort n,
          cofactor_integral_eq_zero_of_lt_two_mul hJ hℓ hJLower hShort n, sub_zero]
        exact mul_nonneg ht₀.le (mul_nonneg (sq_nonneg L) hδ)
      let F (x : ℝ) := cubeRootCofactorDensity I n (t - x)
      let G (x : ℝ) := cubeRootCofactorDensity J n (t - x)
      let S := Set.Ioc (t - w) (t - w₀)
      let B := Set.Icc ℓ (t - ℓ)
      have hBt : ℓ ≤ t - ℓ := by linarith only [le_of_not_gt hShort]
      have hFInt : IntegrableOn F I := integrableOn_cubeRootCofactorDensity_sub hI hℓ hILower n t
      have hGInt : IntegrableOn G J := integrableOn_cubeRootCofactorDensity_sub hJ hℓ hJLower n t
      have hSplit : (∫ x in I, F x) - (∫ x in J, G x) =
          (∫ x in I \ J, F x) + ∫ x in J, F x - G x := by
        rw [setIntegral_sdiff hJ hFInt hJSub, integral_sub (hFInt.mono_set hJSub) hGInt]
        ring
      have hBand : (∫ x in I \ J, F x) ≤ δ * L := by
        have hFinite : (volume : Measure ℝ) (I \ J) < ⊤ :=
          (measure_mono hRemoved).trans_lt measure_Ico_lt_top
        calc
          _ ≤ ∫ _ in I \ J, L :=
            setIntegral_mono_on (hFInt.mono_set Set.sdiff_subset) (integrableOn_const hFinite.ne) (hI.diff hJ)
              (fun x _ => cubeRootCofactorDensity_le_inv hI hℓ hILower n (t - x))
          _ = volume.real (I \ J) * L := by rw [setIntegral_const, smul_eq_mul]
          _ ≤ volume.real A * L := by
            exact mul_le_mul_of_nonneg_right
              (ENNReal.toReal_mono measure_Ico_lt_top.ne (measure_mono hRemoved)) hL
          _ = _ := by rw [show volume.real A = δ from Real.volume_real_Ico_of_le h₀w]
      have hRemain : (∫ x in J, F x - G x) ≤ δ * L + (t - 2 * ℓ) * (L ^ 2 * δ) := by
        let U := S.indicator (fun _ : ℝ => L)
        let V := B.indicator (fun _ : ℝ => L ^ 2 * δ)
        have hU : Integrable U :=
          (integrable_indicator_iff measurableSet_Ioc).mpr (integrableOn_const measure_Ioc_lt_top.ne)
        have hV : Integrable V :=
          (integrable_indicator_iff measurableSet_Icc).mpr (integrableOn_const measure_Icc_lt_top.ne)
        have hU₀ (x : ℝ) : 0 ≤ U x := Set.indicator_nonneg (fun _ _ => hL) _
        have hV₀ (x : ℝ) : 0 ≤ V x := Set.indicator_nonneg (fun _ _ => mul_nonneg (sq_nonneg L) hδ) _
        rw [← integral_indicator hJ]
        calc
          _ ≤ ∫ x, U x + V x := by
            refine integral_mono ((integrable_indicator_iff hJ).mpr ((hFInt.mono_set hJSub).sub hGInt))
              (hU.add hV) (fun x => ?_)
            by_cases hx : x ∈ J
            · rw [Set.indicator_of_mem hx]
              by_cases hxB : x ∈ B
              · have he : t - x ∈ A ↔ x ∈ S := by
                  change w₀ ≤ t - x ∧ t - x < w ↔ t - w < x ∧ x ≤ t - w₀
                  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith only [h1, h2], by linarith only [h1, h2]⟩
                have he' : A.indicator (fun _ => L) (t - x) = U x := by
                  unfold U
                  by_cases hxS : x ∈ S <;> simp [he, hxS]
                rw [show V x = L ^ 2 * δ from Set.indicator_of_mem hxB _]
                simpa only [F, G, he'] using ih (t - x)
              · have hOut : t - x < ℓ := by
                  have h := lt_of_not_ge (fun h => hxB ⟨hJLower hx, h⟩)
                  linarith only [h]
                simp only [F, G, cubeRootCofactorDensity_eq_zero_of_lt hℓ hILower n hOut,
                  cubeRootCofactorDensity_eq_zero_of_lt hℓ hJLower n hOut, sub_zero]
                exact add_nonneg (hU₀ x) (hV₀ x)
            · rw [Set.indicator_of_notMem hx]
              exact add_nonneg (hU₀ x) (hV₀ x)
          _ = _ := by
            rw [integral_add hU hV, show (∫ x, U x) = ∫ _ in S, L from integral_indicator measurableSet_Ioc,
              show (∫ x, V x) = ∫ _ in B, L ^ 2 * δ from integral_indicator measurableSet_Icc,
              setIntegral_const, setIntegral_const, smul_eq_mul, smul_eq_mul]
            rw [show volume.real S = (t - w₀) - (t - w) from Real.volume_real_Ioc_of_le (by linarith only [h₀w]),
              show volume.real B = (t - ℓ) - ℓ from Real.volume_real_Icc_of_le hBt]
            dsimp only [δ]
            ring
      change (∫ x in I, F x) - (∫ x in J, G x) ≤ _
      rw [hSplit]
      calc
        _ ≤ δ * L + (δ * L + (t - 2 * ℓ) * (L ^ 2 * δ)) := add_le_add hBand hRemain
        _ = _ := by
          dsimp only [L]
          field_simp [hℓ.ne']
          ring
    linarith only [(hIndicator t).trans (hIndicator_mul t hℓt), hConv]

/-- Above the new cutoff the single-prime term is unchanged. The density penalty
is linear in the removed width with a constant depending only on the common lower bound. -/
theorem cubeRootCofactorDensity_le_cutoff_add_strip {I : Set ℝ} (hI : MeasurableSet I) {ℓ w₀ w : ℝ}
    (hℓ : 0 < ℓ) (hℓ₀ : ℓ ≤ w₀) (hLower : I ⊆ Set.Ici w₀) (h₀w : w₀ ≤ w) (n : ℕ) {t : ℝ} (hwt : w ≤ t) :
    cubeRootCofactorDensity I n t ≤ cubeRootCofactorDensity (I ∩ Set.Ici w) n t + ℓ⁻¹ ^ 2 * (w - w₀) := by
  have h := cubeRootCofactorDensity_cutoff_error_le hI hℓ hℓ₀ hLower h₀w n t
  have hOut : t ∉ Set.Ico w₀ w := fun ht => (not_lt_of_ge hwt) ht.2
  rw [Set.indicator_of_notMem hOut, zero_add] at h
  exact sub_le_iff_le_add'.mp h

end LeanGoldbach
