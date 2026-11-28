/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.ArcEstimates

/-! The support-sensitive continuous density bound (DLV-E11). -/

noncomputable section

open MeasureTheory Set
open scoped BigOperators

namespace LeanGoldbach

/-- A rational upper bound for \((22/27)(\log(9/4))^3\). -/
def densityConstant : ℝ := (22 / 27 : ℝ) * (13 / 16) ^ 3
/-- The quartic density bound leaves a retained fraction strictly above four fifths. -/
theorem densityConstant_margin : (4 / 5 : ℝ) < 1 - densityConstant ^ 2 := by
  norm_num [densityConstant]
/-- The explicit bound log(9/4) < 13/16 used to control the logarithmic window. -/
private theorem log_nineQuarters_lt : Real.log (9 / 4) < 13 / 16 := by
  rw [Real.log_lt_iff_lt_exp (by norm_num : (0 : ℝ) < 9 / 4)]
  refine lt_of_lt_of_le ?_ (Real.sum_le_exp_of_nonneg (by norm_num : 0 ≤ (13 / 16 : ℝ)) 5)
  norm_num [Finset.sum_range_succ, Nat.factorial]

/-- Two uniform coordinates have at most three quarters of their mass in a sum window of the
same length as their common support. -/
theorem uniformPair_sum_interval_le (l u a b : ℝ) (hlu : l < u) (hlen : b - a = u - l) :
    (∫ r in Icc l u, ∫ t in Icc l u, (Icc a b).indicator (fun _ => (1 : ℝ)) (r + t)) ≤
      (3 / 4) * (u - l) ^ 2 := by
  let c := min u (max l (a - l))
  have hlc : l ≤ c := le_min hlu.le (le_max_left _ _)
  have hcu : c ≤ u := min_le_left _ _
  have hslice (r : ℝ) :
      (∫ t in Icc l u, (Icc a b).indicator (fun _ => (1 : ℝ)) (r + t)) =
        max (min u (b - r) - max l (a - r)) 0 := by
    have hshift : (fun t => (Icc a b).indicator (fun _ => (1 : ℝ)) (r + t)) =
        (Icc (a - r) (b - r)).indicator (fun _ => (1 : ℝ)) := by
      funext t
      have hmem : r + t ∈ Icc a b ↔ t ∈ Icc (a - r) (b - r) := by
        simp only [mem_Icc]
        constructor <;> intro h <;> exact ⟨by linarith [h.1], by linarith [h.2]⟩
      simp only [indicator, hmem]
    rw [hshift, integral_indicator_const _ measurableSet_Icc,
      measureReal_restrict_apply measurableSet_Icc, inter_comm, Icc_inter_Icc]
    simp [measureReal_def, Real.volume_Icc, ENNReal.toReal_ofReal', smul_eq_mul]
  have hbound (r : ℝ) (hr : r ∈ Icc l u) :
      max (min u (b - r) - max l (a - r)) 0 ≤ u - l - |r - c| := by
    have hclamp : |r - c| ≤ |r - (a - l)| := by
      rw [abs_le]
      constructor
      · have hc : c ≤ r + |r - (a - l)| := (min_le_right _ _).trans
          (max_le (by linarith [hr.1, abs_nonneg (r - (a - l))]) (by
            linarith [neg_abs_le (r - (a - l))]))
        linarith
      · have hc : r - |r - (a - l)| ≤ c := le_min
          (by linarith [hr.2, abs_nonneg (r - (a - l))])
          ((by linarith [le_abs_self (r - (a - l))] : r - |r - (a - l)| ≤ a - l).trans
            (le_max_right _ _))
        linarith
    have hleft : min u (b - r) - max l (a - r) ≤ u - (a - r) :=
      sub_le_sub (min_le_left _ _) (le_max_right _ _)
    have hright : min u (b - r) - max l (a - r) ≤ b - r - l :=
      sub_le_sub (min_le_right _ _) (le_max_left _ _)
    have hwidth : |r - (a - l)| ≤ u - l - (min u (b - r) - max l (a - r)) := by
      rw [abs_le]
      exact ⟨by linarith, by linarith⟩
    have hcwidth : |r - c| ≤ u - l := by
      rw [abs_le]
      exact ⟨by linarith [hr.1], by linarith [hr.2]⟩
    exact max_le (by linarith) (by linarith)
  have htent : Continuous (fun r => u - l - |r - c|) := by fun_prop
  have hsliceC : Continuous (fun r => max (min u (b - r) - max l (a - r)) 0) := by fun_prop
  have hleft : (∫ r in l..c, u - l - |r - c|) = (u - l) * (c - l) - (c - l) ^ 2 / 2 := by
    calc
      _ = ∫ r in l..c, (u - l - c) + r := by
        apply intervalIntegral.integral_congr
        intro r hr
        rw [uIcc_of_le hlc] at hr
        change u - l - |r - c| = u - l - c + r
        rw [abs_of_nonpos (sub_nonpos.mpr hr.2)]
        ring
      _ = _ := by
        have hId : IntervalIntegrable (fun r : ℝ => r) volume l c := continuous_id.intervalIntegrable _ _
        rw [intervalIntegral.integral_add (f := fun _ => u - l - c) intervalIntegrable_const hId,
          intervalIntegral.integral_const, integral_id]
        simp only [smul_eq_mul]
        ring
  have hright : (∫ r in c..u, u - l - |r - c|) = (u - l) * (u - c) - (u - c) ^ 2 / 2 := by
    calc
      _ = ∫ r in c..u, (u - l + c) - r := by
        apply intervalIntegral.integral_congr
        intro r hr
        rw [uIcc_of_le hcu] at hr
        change u - l - |r - c| = u - l + c - r
        rw [abs_of_nonneg (sub_nonneg.mpr hr.1)]
        ring
      _ = _ := by
        have hId : IntervalIntegrable (fun r : ℝ => r) volume c u := continuous_id.intervalIntegrable _ _
        rw [intervalIntegral.integral_sub (f := fun _ => u - l + c) intervalIntegrable_const hId,
          intervalIntegral.integral_const, integral_id]
        simp only [smul_eq_mul]
        ring
  simp_rw [hslice]
  calc
    _ ≤ ∫ r in Icc l u, u - l - |r - c| := setIntegral_mono_on
      (hsliceC.continuousOn.integrableOn_compact isCompact_Icc)
      (htent.continuousOn.integrableOn_compact isCompact_Icc) measurableSet_Icc hbound
    _ = ∫ r in l..u, u - l - |r - c| := by
      rw [intervalIntegral.integral_of_le hlu.le, setIntegral_congr_set Ioc_ae_eq_Icc]
    _ = (∫ r in l..c, u - l - |r - c|) + (∫ r in c..u, u - l - |r - c|) :=
      (intervalIntegral.integral_add_adjacent_intervals
        (htent.intervalIntegrable l c) (htent.intervalIntegrable c u)).symm
    _ ≤ _ := by
      rw [hleft, hright]
      nlinarith [sq_nonneg (c - (l + u) / 2)]
/-- Bound a weighted logarithmic width by the available reciprocal mass up to 9/4. -/
private theorem log_le_uniform_mass {z : ℝ} (hz : 1 ≤ z) (hz' : z ≤ 9 / 4) :
    (2 / 3) * Real.log z ≤ 1 - z⁻¹ := by
  let F (t : ℝ) := t - t⁻¹ - 2 * Real.log t
  have hF (t : ℝ) (ht : 0 < t) : HasDerivAt F ((t - 1) ^ 2 / t ^ 2) t := by
    convert ((hasDerivAt_id t).sub (hasDerivAt_inv ht.ne')).sub
      ((Real.hasDerivAt_log ht.ne').const_mul 2) using 1
    · funext r
      rfl
    · field_simp [ht.ne']
      ring
  have hmono : MonotoneOn F (Ioi 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ioi _)
    · exact fun t ht => (hF t ht).continuousAt.continuousWithinAt
    · rw [interior_Ioi]
      exact fun t ht => (hF t ht).differentiableAt.differentiableWithinAt
    · rw [interior_Ioi]
      intro t ht
      rw [(hF t ht).deriv]
      positivity
  let y := Real.sqrt z
  have hz₀ : 0 < z := zero_lt_one.trans_le hz
  have hy₀ : 0 < y := Real.sqrt_pos_of_pos hz₀
  have hy : 1 ≤ y := by simpa [y] using Real.sqrt_le_sqrt hz
  have hy' : y ≤ 3 / 2 := (Real.sqrt_le_left (by norm_num)).2 (by linarith)
  have hy_sq : y ^ 2 = z := Real.sq_sqrt hz₀.le
  have hlog := hmono (show (1 : ℝ) ∈ Ioi 0 by norm_num) (show y ∈ Ioi 0 from hy₀) hy
  change 1 - (1 : ℝ)⁻¹ - 2 * Real.log 1 ≤ y - y⁻¹ - 2 * Real.log y at hlog
  simp only [inv_one, Real.log_one, sub_self, mul_zero] at hlog
  have hlog_y : 2 * Real.log y = Real.log z := by
    rw [show Real.log y = Real.log z / 2 from Real.log_sqrt hz₀.le]
    ring
  have hinv : y - y⁻¹ = y * (1 - z⁻¹) := by
    rw [← hy_sq]
    field_simp [hy₀.ne']
  have hpos : 0 ≤ 1 - z⁻¹ := sub_nonneg.mpr (inv_le_one_of_one_le₀ hz)
  rw [hlog_y, hinv] at hlog
  linarith [mul_le_mul_of_nonneg_right hy' hpos]
/-- Express an integral for three product coordinates as three successive one-dimensional integrals. -/
private theorem integral_prod_three (ν : Measure ℝ) [SFinite ν] (f : ℝ × ℝ × ℝ → ℝ)
    (hf : Integrable f (ν.prod (ν.prod ν))) :
    (∫ p, f p ∂(ν.prod (ν.prod ν))) = ∫ r, ∫ t, ∫ v, f (r, t, v) ∂ν ∂ν ∂ν := by
  rw [integral_prod f hf]
  apply integral_congr_ae
  filter_upwards [hf.prod_right_ae] with r hr
  exact integral_prod _ hr

/-- Unnormalized mass of three logarithmic coordinates in a window on their sum. -/
def logarithmicTripleWindow (l u a b : ℝ) : ℝ :=
  ∫ r in Icc l u, ∫ t in Icc l u, ∫ v in Icc l u,
    r⁻¹ * (t⁻¹ * (v⁻¹ * (Icc a b).indicator (fun _ => (1 : ℝ)) (r + t + v)))

set_option maxHeartbeats 500000 in
/-- Decompose the measure with density \(1/t\) into a uniform component of mass at least \(2/3\)
and the remaining nonnegative measure. At least two uniform coordinates contribute mass \(20/27\)
or more before restricting the sum window. -/
theorem logarithmicTripleWindow_bound (l u a b : ℝ) (hl : 0 < l) (hlu : l < u)
    (hratio : u / l ≤ 9 / 4) (hlen : b - a = u - l) :
    logarithmicTripleWindow l u a b ≤ (22 / 27) * Real.log (u / l) ^ 3 := by
  let ν : Measure ℝ := volume.restrict (Icc l u)
  let ν₂ := ν.prod ν
  let ν₃ := ν.prod ν₂
  let L := Real.log (u / l)
  let k := (2 / 3) * L / (u - l)
  let f (r : ℝ) := r⁻¹
  let g (r : ℝ) := f r - 2 * k / 3
  let hit := (Icc a b).indicator (fun _ => (1 : ℝ))
  let K (p : ℝ × ℝ × ℝ) := hit (p.1 + p.2.1 + p.2.2)
  let miss (p : ℝ × ℝ × ℝ) := 1 - K p
  let F (p : ℝ × ℝ × ℝ) := f p.1 * (f p.2.1 * f p.2.2)
  have hu := hl.trans hlu
  have hwidth := sub_pos.mpr hlu
  have hratio₁ : 1 < u / l := (lt_div_iff₀ hl).2 (by simpa)
  have hL₀ : 0 ≤ L := (Real.log_pos hratio₁).le
  have hk₀ : 0 ≤ k := by dsimp [k]; positivity
  have hkMass : k * (u - l) = (2 / 3) * L := by
    dsimp [k]
    field_simp [hwidth.ne']
  have hk_le : k ≤ u⁻¹ := by
    have h := log_le_uniform_mass hratio₁.le hratio
    rw [inv_div, show 1 - l / u = u⁻¹ * (u - l) by field_simp [hu.ne']] at h
    exact (div_le_iff₀ hwidth).2 h
  have hk_f (r : ℝ) (hr : r ∈ Icc l u) : k ≤ f r :=
    hk_le.trans (inv_anti₀ (hl.trans_le hr.1) hr.2)
  have hg₀ (r : ℝ) (hr : r ∈ Icc l u) : 0 ≤ g r := by
    dsimp [g]
    linarith [hk_f r hr]
  have hν : ν.real univ = u - l := by simp [ν, measureReal_def, Real.volume_Icc, hlu.le]
  have hνae : ∀ᵐ r ∂ν, r ∈ Icc l u := ae_restrict_mem measurableSet_Icc
  have hf : Integrable f ν :=
    (continuousOn_id.inv₀ (fun _ hr => (hl.trans_le hr.1).ne')).integrableOn_compact isCompact_Icc
  have hg : Integrable g ν := hf.sub (integrable_const _)
  have hF : Integrable F ν₃ := hf.mul_prod (hf.mul_prod hf)
  have hfMass : (∫ r, f r ∂ν) = L := by
    change (∫ r in Icc l u, r⁻¹) = _
    rw [← setIntegral_congr_set Ioc_ae_eq_Icc, ← intervalIntegral.integral_of_le hlu.le,
      integral_inv_of_pos hl hu]
  have hgMass : (∫ r, g r ∂ν) = (5 / 9) * L := by
    rw [show (∫ r, g r ∂ν) = (∫ r, f r ∂ν) - ∫ _ : ℝ, 2 * k / 3 ∂ν from
      integral_sub hf (integrable_const _), hfMass, integral_const, hν, smul_eq_mul]
    linear_combination -(2 / 3) * hkMass
  have hFMass : (∫ p, F p ∂ν₃) = L ^ 3 := by
    calc
      _ = (∫ r, f r ∂ν) * (∫ q : ℝ × ℝ, f q.1 * f q.2 ∂ν₂) :=
        integral_prod_mul f (fun q : ℝ × ℝ => f q.1 * f q.2)
      _ = _ := by rw [integral_prod_mul f f, hfMass]; ring
  have hHit : Measurable hit := measurable_const.indicator measurableSet_Icc
  have hHitRange (r : ℝ) : 0 ≤ hit r ∧ hit r ≤ 1 := by
    by_cases hr : r ∈ Icc a b <;> simp [hit, hr]
  have hK : Measurable K := hHit.comp (by fun_prop : Measurable fun p : ℝ × ℝ × ℝ => p.1 + p.2.1 + p.2.2)
  have hMiss : Measurable miss := measurable_const.sub hK
  have hMiss₀ (p : ℝ × ℝ × ℝ) : 0 ≤ miss p := sub_nonneg.mpr (hHitRange _).2
  have hKnorm (p : ℝ × ℝ × ℝ) : ‖K p‖ ≤ 1 := by
    rw [Real.norm_of_nonneg (hHitRange (p.1 + p.2.1 + p.2.2)).1]
    exact (hHitRange _).2
  have hMissNorm (p : ℝ × ℝ × ℝ) : ‖miss p‖ ≤ 1 := by
    rw [Real.norm_of_nonneg (hMiss₀ p)]
    exact sub_le_self _ (hHitRange _).1
  have hPair (r : ℝ) : (u - l) ^ 2 / 4 ≤ ∫ q, miss (r, q) ∂ν₂ := by
    let J (q : ℝ × ℝ) := (Icc (a - r) (b - r)).indicator (fun _ => (1 : ℝ)) (q.1 + q.2)
    have hJ (q : ℝ × ℝ) : J q = K (r, q) := by
      have hmem : q.1 + q.2 ∈ Icc (a - r) (b - r) ↔ r + q.1 + q.2 ∈ Icc a b := by
        simp only [mem_Icc]
        constructor <;> intro h <;> exact ⟨by linarith [h.1], by linarith [h.2]⟩
      change (Icc (a - r) (b - r)).indicator (fun _ => (1 : ℝ)) (q.1 + q.2) =
        (Icc a b).indicator (fun _ => (1 : ℝ)) (r + q.1 + q.2)
      by_cases h : q.1 + q.2 ∈ Icc (a - r) (b - r)
      · rw [indicator_of_mem h, indicator_of_mem (hmem.mp h)]
      · rw [indicator_of_notMem h, indicator_of_notMem (fun h' => h (hmem.mpr h'))]
    have hJI : Integrable J ν₂ := by
      have hJM : Measurable J := (measurable_const.indicator measurableSet_Icc).comp (by fun_prop)
      exact (integrable_const (1 : ℝ)).mono' hJM.aestronglyMeasurable
        (Filter.Eventually.of_forall (fun q => by simpa only [hJ] using hKnorm (r, q)))
    have hOne : (∫ _ : ℝ × ℝ, (1 : ℝ) ∂ν₂) = (u - l) ^ 2 := by
      simpa [hν, smul_eq_mul, pow_two] using
        (integral_prod_mul (μ := ν) (ν := ν) (fun _ : ℝ => (1 : ℝ)) (fun _ : ℝ => (1 : ℝ)))
    have hBound := uniformPair_sum_interval_le l u (a - r) (b - r) hlu (by linarith)
    change (∫ t, ∫ v, J (t, v) ∂ν ∂ν) ≤ (3 / 4) * (u - l) ^ 2 at hBound
    rw [show (fun q => miss (r, q)) = fun q => 1 - J q by funext q; rw [hJ],
      integral_sub (integrable_const _) hJI, hOne, integral_prod J hJI]
    linarith only [hBound]
  let J₁ (p : ℝ × ℝ × ℝ) := g p.1 * miss p
  let J₂ (p : ℝ × ℝ × ℝ) := g p.2.1 * miss p
  let J₃ (p : ℝ × ℝ × ℝ) := g p.2.2 * miss p
  have hOne₁ : Integrable (fun _ : ℝ => (1 : ℝ)) ν := integrable_const _
  have hOne₂ : Integrable (fun _ : ℝ × ℝ => (1 : ℝ)) ν₂ := integrable_const _
  have hJ₁ : Integrable J₁ ν₃ := by
    have h : Integrable (fun p : ℝ × ℝ × ℝ => g p.1) ν₃ := by simpa using hg.mul_prod hOne₂
    exact h.mul_bdd hMiss.aestronglyMeasurable (Filter.Eventually.of_forall hMissNorm)
  have hJ₂ : Integrable J₂ ν₃ := by
    have h : Integrable (fun p : ℝ × ℝ × ℝ => g p.2.1) ν₃ := by
      simpa using hOne₁.mul_prod (hg.mul_prod hOne₁)
    exact h.mul_bdd hMiss.aestronglyMeasurable (Filter.Eventually.of_forall hMissNorm)
  have hJ₃ : Integrable J₃ ν₃ := by
    have h : Integrable (fun p : ℝ × ℝ × ℝ => g p.2.2) ν₃ := by
      simpa using hOne₁.mul_prod (hOne₁.mul_prod hg)
    exact h.mul_bdd hMiss.aestronglyMeasurable (Filter.Eventually.of_forall hMissNorm)
  have hWeighted : (∫ r, g r ∂ν) * ((u - l) ^ 2 / 4) ≤ ∫ p, J₁ p ∂ν₃ := by
    have hInner (r : ℝ) : (∫ q, J₁ (r, q) ∂ν₂) = g r * ∫ q, miss (r, q) ∂ν₂ :=
      integral_const_mul (μ := ν₂) (g r) (fun q => miss (r, q))
    rw [← integral_mul_const, integral_prod J₁ hJ₁]
    exact integral_mono_ae (hg.mul_const _) hJ₁.integral_prod_left
      (hνae.mono (fun r hr => by
        change g r * ((u - l) ^ 2 / 4) ≤ ∫ q, J₁ (r, q) ∂ν₂
        rw [hInner]
        exact mul_le_mul_of_nonneg_left (hPair r) (hg₀ r hr)))
  let regroup : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ := MeasurableEquiv.prodAssoc
  have hregroup : MeasurePreserving regroup (ν₂.prod ν) ν₃ := measurePreserving_prodAssoc ν ν ν
  let swap : (ℝ × ℝ) × ℝ ≃ᵐ (ℝ × ℝ) × ℝ :=
    MeasurableEquiv.prodComm.prodCongr (MeasurableEquiv.refl ℝ)
  have hswap : MeasurePreserving swap (ν₂.prod ν) (ν₂.prod ν) :=
    (Measure.measurePreserving_swap (μ := ν) (ν := ν)).prod (MeasurePreserving.id ν)
  let swap₁₂ := (regroup.symm.trans swap).trans regroup
  let rotate := regroup.symm.trans (MeasurableEquiv.prodComm : (ℝ × ℝ) × ℝ ≃ᵐ ℝ × ℝ × ℝ)
  have hswap₁₂ : MeasurePreserving swap₁₂ ν₃ ν₃ :=
    hregroup.comp (hswap.comp (MeasurePreserving.symm regroup hregroup))
  have hrotate : MeasurePreserving rotate ν₃ ν₃ :=
    (Measure.measurePreserving_swap (μ := ν₂) (ν := ν)).comp (MeasurePreserving.symm regroup hregroup)
  have hEqual₂ : (∫ p, J₂ p ∂ν₃) = ∫ p, J₁ p ∂ν₃ := by
    rw [← hswap₁₂.integral_comp' J₁]
    apply integral_congr_ae
    refine Filter.Eventually.of_forall (fun p => ?_)
    change g p.2.1 * (1 - hit (p.1 + p.2.1 + p.2.2)) =
      g p.2.1 * (1 - hit (p.2.1 + p.1 + p.2.2))
    rw [add_comm p.1 p.2.1]
  have hEqual₃ : (∫ p, J₃ p ∂ν₃) = ∫ p, J₁ p ∂ν₃ := by
    rw [← hrotate.integral_comp' J₁]
    apply integral_congr_ae
    refine Filter.Eventually.of_forall (fun p => ?_)
    change g p.2.2 * (1 - hit (p.1 + p.2.1 + p.2.2)) =
      g p.2.2 * (1 - hit (p.2.2 + p.1 + p.2.1))
    rw [show p.2.2 + p.1 + p.2.1 = p.1 + p.2.1 + p.2.2 by ring]
  have hMissF : Integrable (fun p => F p * miss p) ν₃ :=
    hF.mul_bdd hMiss.aestronglyMeasurable (Filter.Eventually.of_forall hMissNorm)
  have hHitF : Integrable (fun p => F p * K p) ν₃ :=
    hF.mul_bdd hK.aestronglyMeasurable (Filter.Eventually.of_forall hKnorm)
  have hAE : ∀ᵐ p ∂ν₃, p.1 ∈ Icc l u ∧ p.2.1 ∈ Icc l u ∧ p.2.2 ∈ Icc l u := by
    have hSet : MeasurableSet {p : ℝ × ℝ × ℝ | p.1 ∈ Icc l u ∧ p.2.1 ∈ Icc l u ∧ p.2.2 ∈ Icc l u} :=
      measurableSet_Icc.prod (measurableSet_Icc.prod measurableSet_Icc)
    rw [show ν₃ = ν.prod ν₂ from rfl, Measure.ae_prod_iff_ae_ae hSet]
    filter_upwards [hνae] with r hr
    have hSlice : MeasurableSet {q : ℝ × ℝ | r ∈ Icc l u ∧ q.1 ∈ Icc l u ∧ q.2 ∈ Icc l u} := by
      simp only [hr, true_and]
      exact measurableSet_Icc.prod measurableSet_Icc
    rw [show ν₂ = ν.prod ν from rfl, Measure.ae_prod_iff_ae_ae hSlice]
    filter_upwards [hνae] with t ht
    exact hνae.mono (fun v hv => ⟨hr, ht, hv⟩)
  have hLower (p : ℝ × ℝ × ℝ) (hp : p.1 ∈ Icc l u ∧ p.2.1 ∈ Icc l u ∧ p.2.2 ∈ Icc l u) :
      k ^ 2 * (J₁ p + (J₂ p + J₃ p)) ≤ F p * miss p := by
    obtain ⟨hr, ht, hv⟩ := hp
    have hfr := sub_nonneg.mpr (hk_f p.1 hr)
    have hft := sub_nonneg.mpr (hk_f p.2.1 ht)
    have hfv := sub_nonneg.mpr (hk_f p.2.2 hv)
    have h₁ := mul_nonneg (mul_nonneg hfr hft) (hk₀.trans (hk_f p.2.2 hv))
    have h₂ := mul_nonneg (mul_nonneg hk₀ (add_nonneg hfr hft)) hfv
    have hproduct : k ^ 2 * (g p.1 + (g p.2.1 + g p.2.2)) ≤ F p := by
      dsimp only [g, F]
      nlinarith only [h₁, h₂]
    convert mul_le_mul_of_nonneg_right hproduct (hMiss₀ p) using 1
    dsimp only [J₁, J₂, J₃]
    ring
  have hLoss : (5 / 27) * L ^ 3 ≤ ∫ p, F p * miss p ∂ν₃ := by
    have hMon := integral_mono_ae ((hJ₁.add (hJ₂.add hJ₃)).const_mul (k ^ 2)) hMissF
      (hAE.mono hLower)
    rw [integral_const_mul, integral_add' hJ₁ (hJ₂.add hJ₃), integral_add' hJ₂ hJ₃,
      hEqual₂, hEqual₃] at hMon
    rw [hgMass] at hWeighted
    have hSum : 3 * ((5 / 9) * L * ((u - l) ^ 2 / 4)) ≤
        (∫ p, J₁ p ∂ν₃) + ((∫ p, J₁ p ∂ν₃) + (∫ p, J₁ p ∂ν₃)) := by linarith only [hWeighted]
    calc
      _ = k ^ 2 * (3 * ((5 / 9) * L * ((u - l) ^ 2 / 4))) := by
        rw [show k ^ 2 * (3 * ((5 / 9) * L * ((u - l) ^ 2 / 4))) =
          (k * (u - l)) ^ 2 * ((5 / 12) * L) by ring, hkMass]
        ring
      _ ≤ _ := (mul_le_mul_of_nonneg_left hSum (sq_nonneg k)).trans hMon
  have hsplit : (∫ p, F p * K p ∂ν₃) + (∫ p, F p * miss p ∂ν₃) = L ^ 3 := by
    rw [← integral_add hHitF hMissF, ← hFMass]
    apply integral_congr_ae
    exact Filter.Eventually.of_forall (fun p => by dsimp only [miss]; ring)
  have hWin : logarithmicTripleWindow l u a b = ∫ p, F p * K p ∂ν₃ := by
    rw [integral_prod_three ν _ hHitF]
    simp [logarithmicTripleWindow, K, hit, F, f, ν, mul_assoc]
  rw [hWin]
  change (∫ p, F p * K p ∂ν₃) ≤ (22 / 27) * L ^ 3
  linarith only [hsplit, hLoss]
/-- Replace the multiplicative measure dy/y on a positive interval by Lebesgue measure in log y. -/
private theorem integral_log_Icc {L U : ℝ} (hL : 0 < L) (hLU : L ≤ U) (f : ℝ → ℝ) :
    (∫ y in Icc L U, y⁻¹ * f (Real.log y)) = ∫ t in Icc (Real.log L) (Real.log U), f t := by
  let J := Icc (Real.log L) (Real.log U)
  have hU := hL.trans_le hLU
  have hmem (y : ℝ) (hy : 0 < y) : Real.log y ∈ J ↔ y ∈ Icc L U := by
    change (Real.log L ≤ Real.log y ∧ Real.log y ≤ Real.log U) ↔ _
    rw [Real.log_le_log_iff hL hy, Real.log_le_log_iff hy hU]
    rfl
  have hEq : (Icc L U).indicator (fun y => y⁻¹ * f (Real.log y)) =
      (Ioi (0 : ℝ)).indicator (fun y => y⁻¹ * J.indicator f (Real.log y)) := by
    funext y
    by_cases hy : 0 < y
    · have hy' : y ∈ Ioi (0 : ℝ) := hy
      rw [indicator_of_mem hy']
      by_cases hyI : y ∈ Icc L U
      · rw [indicator_of_mem hyI, indicator_of_mem ((hmem y hy).2 hyI)]
      · rw [indicator_of_notMem hyI, indicator_of_notMem (fun hj => hyI ((hmem y hy).1 hj)), mul_zero]
    · have hyI : y ∉ Icc L U := fun h => hy (hL.trans_le h.1)
      have hyIoi : y ∉ Ioi (0 : ℝ) := hy
      rw [indicator_of_notMem hyI, indicator_of_notMem hyIoi]
  calc
    _ = ∫ y in Ioi (0 : ℝ), y⁻¹ * J.indicator f (Real.log y) := by
      rw [← integral_indicator measurableSet_Icc, ← integral_indicator measurableSet_Ioi, hEq]
    _ = ∫ t, J.indicator f t := integral_comp_log_Ioi_zero _
    _ = _ := integral_indicator measurableSet_Icc
/-- Bound the quartic density using the corresponding window for three logarithmic coordinates. -/
private theorem quarticDensity_logWindow (x : Scale) (s : Savings) {t : ℝ} (ht : 0 < t)
    (hL : 1 < x.L0 s) (hLU : x.L0 s ≤ x.L1 s) :
    0 ≤ quarticDensity x s t ∧
      quarticDensity x s t ≤ x.damping t *
        logarithmicTripleWindow (Real.log (x.L0 s)) (Real.log (x.L1 s))
          (Real.log t - Real.log (x.L1 s)) (Real.log t - Real.log (x.L0 s)) := by
  let L := x.L0 s
  let U := x.L1 s
  let I := Icc L U
  let J := Icc (Real.log L) (Real.log U)
  let ν := volume.restrict I
  let E := Icc (Real.log t - Real.log U) (Real.log t - Real.log L)
  let g (y : ℝ) := y⁻¹ / Real.log y
  let f (y : ℝ) := primeWeight x s y / (y * Real.log y)
  let w (p : ℝ × ℝ × ℝ) := t / (p.1 * p.2.1 * p.2.2)
  let F (p : ℝ × ℝ × ℝ) := primeWeight x s (w p) * f p.1 * f p.2.1 * f p.2.2
  let G (p : ℝ × ℝ × ℝ) := (g p.1 * (g p.2.1 * g p.2.2)) *
    E.indicator (fun _ => (1 : ℝ)) (Real.log p.1 + Real.log p.2.1 + Real.log p.2.2)
  have hL₀ : 0 < L := zero_lt_one.trans hL
  have hg₀ (y : ℝ) (hy : y ∈ I) : 0 ≤ g y := by
    have hy' := hL.trans_le hy.1
    exact div_nonneg (inv_nonneg.mpr (by linarith)) (Real.log_pos hy').le
  have hgI : Integrable g ν := by
    have hy (y : ℝ) (hy : y ∈ I) : y ≠ 0 := (hL₀.trans_le hy.1).ne'
    apply ContinuousOn.integrableOn_compact isCompact_Icc
    exact (continuousOn_id.inv₀ hy).div
      (Real.continuousOn_log.mono (fun y hy' => by simpa using hy y hy'))
      (fun y hy' => (Real.log_pos (hL.trans_le hy'.1)).ne')
  have hf (y : ℝ) (hy : y ∈ I) : 0 ≤ f y ∧ f y ≤ g y := by
    have hden := mul_pos (hL₀.trans_le hy.1) (Real.log_pos (hL.trans_le hy.1))
    refine ⟨div_nonneg (primeWeight_nonneg _ _ _) hden.le, ?_⟩
    exact (div_le_div_of_nonneg_right (primeWeight_le_one x s y) hden.le).trans_eq
      (by simp [g, div_eq_mul_inv, mul_comm])
  have hMw : Continuous (primeWeight x s) := by
    unfold primeWeight
    exact (Real.smoothTransition.continuous.comp (by fun_prop)).mul
      (Real.smoothTransition.continuous.comp (by fun_prop))
  have hmf : Measurable f :=
    hMw.measurable.div (measurable_id.mul Real.measurable_log)
  have hmg : Measurable g := measurable_id.inv.div Real.measurable_log
  have hmw : Measurable w := measurable_const.div
    ((measurable_fst.mul (measurable_fst.comp measurable_snd)).mul (measurable_snd.comp measurable_snd))
  have hmf₃ : Measurable F := (((hMw.measurable.comp hmw).mul (hmf.comp measurable_fst)).mul
    (hmf.comp (measurable_fst.comp measurable_snd))).mul (hmf.comp (measurable_snd.comp measurable_snd))
  have hmg₃ : Measurable G := by
    refine ((hmg.comp measurable_fst).mul
      ((hmg.comp (measurable_fst.comp measurable_snd)).mul
        (hmg.comp (measurable_snd.comp measurable_snd)))).mul ?_
    apply (measurable_const.indicator measurableSet_Icc).comp
    exact ((Real.measurable_log.comp measurable_fst).add
      (Real.measurable_log.comp (measurable_fst.comp measurable_snd))).add
      (Real.measurable_log.comp (measurable_snd.comp measurable_snd))
  have hν : ∀ᵐ y ∂ν, y ∈ I := ae_restrict_mem measurableSet_Icc
  have hae : ∀ᵐ p ∂ν.prod (ν.prod ν), p.1 ∈ I ∧ p.2.1 ∈ I ∧ p.2.2 ∈ I := by
    rw [Measure.ae_prod_iff_ae_ae (by measurability)]
    filter_upwards [hν] with u hu
    rw [Measure.ae_prod_iff_ae_ae (by measurability)]
    filter_upwards [hν] with v hv
    exact hν.mono (fun w hw => ⟨hu, hv, hw⟩)
  let M (p : ℝ × ℝ × ℝ) := g p.1 * (g p.2.1 * g p.2.2)
  have hM : Integrable M (ν.prod (ν.prod ν)) := hgI.mul_prod (hgI.mul_prod hgI)
  have hpoint (p : ℝ × ℝ × ℝ) (hp : p.1 ∈ I ∧ p.2.1 ∈ I ∧ p.2.2 ∈ I) :
      0 ≤ F p ∧ F p ≤ G p ∧ G p ≤ M p := by
    obtain ⟨ha, hb, hc⟩ := hp
    have hF₀ : 0 ≤ F p := mul_nonneg (mul_nonneg (mul_nonneg
      (primeWeight_nonneg _ _ _) (hf _ ha).1) (hf _ hb).1) (hf _ hc).1
    have hM₀ : 0 ≤ M p := mul_nonneg (hg₀ _ ha) (mul_nonneg (hg₀ _ hb) (hg₀ _ hc))
    refine ⟨hF₀, ?_, ?_⟩
    · change F p ≤ M p * E.indicator (fun _ => (1 : ℝ))
        (Real.log p.1 + Real.log p.2.1 + Real.log p.2.2)
      by_cases hE : Real.log p.1 + Real.log p.2.1 + Real.log p.2.2 ∈ E
      · rw [indicator_of_mem hE, mul_one]
        unfold F M
        have h₁ := mul_le_mul (primeWeight_le_one x s (w p)) (hf _ ha).2 (hf _ ha).1 zero_le_one
        have h₂ := mul_le_mul h₁ (hf _ hb).2 (hf _ hb).1 (by simpa using hg₀ _ ha)
        have h₃ := mul_le_mul h₂ (hf _ hc).2 (hf _ hc).1 (by simpa using mul_nonneg (hg₀ _ ha) (hg₀ _ hb))
        simpa [mul_assoc] using h₃
      · rw [indicator_of_notMem hE, mul_zero]
        have hzero : primeWeight x s (w p) = 0 := by
          by_contra hw
          have hwI := primeWeight_mem_support x s hw
          have hlog : Real.log (w p) = Real.log t -
              (Real.log p.1 + Real.log p.2.1 + Real.log p.2.2) := by
            have hp₁ := hL₀.trans_le ha.1
            have hp₂ := hL₀.trans_le hb.1
            have hp₃ := hL₀.trans_le hc.1
            unfold w
            rw [Real.log_div ht.ne' (by positivity),
              Real.log_mul (mul_ne_zero hp₁.ne' hp₂.ne') hp₃.ne', Real.log_mul hp₁.ne' hp₂.ne']
          have hlo := Real.log_le_log hL₀ hwI.1
          have hhi := Real.log_le_log (hL₀.trans_le hwI.1) hwI.2
          rw [hlog] at hlo hhi
          exact hE ⟨by linarith, by linarith⟩
        simp [F, hzero]
    · change M p * E.indicator (fun _ => (1 : ℝ))
        (Real.log p.1 + Real.log p.2.1 + Real.log p.2.2) ≤ M p
      by_cases hE : Real.log p.1 + Real.log p.2.1 + Real.log p.2.2 ∈ E
      · rw [indicator_of_mem hE, mul_one]
      · rwa [indicator_of_notMem hE, mul_zero]
  have hFI : Integrable F (ν.prod (ν.prod ν)) :=
    hM.norm.mono' hmf₃.aestronglyMeasurable (hae.mono fun p hp => by
      obtain ⟨h₀, h₁, h₂⟩ := hpoint p hp
      simpa only [Real.norm_of_nonneg h₀, Real.norm_of_nonneg (h₀.trans (h₁.trans h₂))]
        using h₁.trans h₂)
  have hGI : Integrable G (ν.prod (ν.prod ν)) :=
    hM.norm.mono' hmg₃.aestronglyMeasurable (hae.mono fun p hp => by
      obtain ⟨h₀, h₁, h₂⟩ := hpoint p hp
      rwa [Real.norm_of_nonneg (h₀.trans h₁), Real.norm_of_nonneg (h₀.trans (h₁.trans h₂))])
  have hGlog : (∫ p, G p ∂(ν.prod (ν.prod ν))) =
      logarithmicTripleWindow (Real.log L) (Real.log U) (Real.log t - Real.log U)
        (Real.log t - Real.log L) := by
    let K (a b c : ℝ) := a⁻¹ * (b⁻¹ * (c⁻¹ * E.indicator (fun _ => (1 : ℝ)) (a + b + c)))
    have hrewrite (u v w : ℝ) : G (u, v, w) =
        u⁻¹ * (v⁻¹ * (w⁻¹ * K (Real.log u) (Real.log v) (Real.log w))) := by
      dsimp only [G, g, K]
      ring
    have hinner (u v : ℝ) : (∫ w in I, w⁻¹ * K u v (Real.log w)) = ∫ w in J, K u v w :=
      integral_log_Icc hL₀ hLU (K u v)
    have hmid (u : ℝ) : (∫ v in I, v⁻¹ * (∫ w in J, K u (Real.log v) w)) =
        ∫ v in J, ∫ w in J, K u v w :=
      integral_log_Icc hL₀ hLU (fun v => ∫ w in J, K u v w)
    have hout : (∫ u in I, u⁻¹ * (∫ v in J, ∫ w in J, K (Real.log u) v w)) =
        ∫ u in J, ∫ v in J, ∫ w in J, K u v w :=
      integral_log_Icc hL₀ hLU (fun u => ∫ v in J, ∫ w in J, K u v w)
    rw [integral_prod_three ν G hGI]
    change (∫ u in I, ∫ v in I, ∫ w in I, G (u, v, w)) = _
    simp_rw [hrewrite, integral_const_mul, hinner, hmid, hout]
    rfl
  have hFc : quarticDensity x s t = x.damping t * ∫ p, F p ∂(ν.prod (ν.prod ν)) := by
    rw [quarticDensity, ite_eq_left ht, integral_prod_three ν F hFI]
  rw [hFc, ← hGlog]
  exact ⟨mul_nonneg (Real.exp_nonneg _) (integral_nonneg_of_ae (hae.mono fun p hp => (hpoint p hp).1)),
    mul_le_mul_of_nonneg_left (integral_mono_ae hFI hGI (hae.mono fun p hp => (hpoint p hp).2.1))
      (Real.exp_nonneg _)⟩
/-- The quartic density is nonnegative and bounded by the density constant times exponential damping on positive inputs. -/
theorem quarticDensity_bound (x : Scale) (s : Savings) (t : ℝ) :
    0 ≤ quarticDensity x s t ∧
      quarticDensity x s t ≤ if 0 < t then densityConstant * x.damping t else 0 := by
  by_cases ht : 0 < t
  · have hℓ₀ : 0 < s.lowerPrimeExponent := by
      unfold Savings.lowerPrimeExponent
      linarith [s.delta_lt, s.sigma_gap]
    have hℓ : s.lowerPrimeExponent < s.upperPrimeExponent := by
      unfold Savings.lowerPrimeExponent Savings.upperPrimeExponent
      linarith [s.delta_pos, s.sigma_pos]
    have hX : 1 < x.X := by linarith [x.two_le]
    have hL : 1 < x.L0 s := Real.one_lt_rpow hX hℓ₀
    have hLU : x.L0 s < x.L1 s := Real.rpow_lt_rpow_of_exponent_lt hX hℓ
    have hell : s.upperPrimeExponent / s.lowerPrimeExponent ≤ 9 / 4 := by
      apply (div_le_iff₀ hℓ₀).mpr
      unfold Savings.lowerPrimeExponent Savings.upperPrimeExponent
      linarith [s.delta_lt, s.sigma_gap]
    have hratio : Real.log (x.L1 s) / Real.log (x.L0 s) = s.upperPrimeExponent / s.lowerPrimeExponent := by
      simp only [Scale.L0, Scale.L1, Real.log_rpow (zero_lt_one.trans hX)]
      exact mul_div_mul_right _ _ (Real.log_pos hX).ne'
    have hlogL := Real.log_pos hL
    have hlogLU := Real.log_lt_log (zero_lt_one.trans hL) hLU
    have hlog : Real.log (Real.log (x.L1 s) / Real.log (x.L0 s)) ≤ 13 / 16 := by
      rw [hratio]
      exact (Real.log_le_log (div_pos (hℓ₀.trans hℓ) hℓ₀) hell).trans log_nineQuarters_lt.le
    have hlog₀ : 0 ≤ Real.log (Real.log (x.L1 s) / Real.log (x.L0 s)) :=
      Real.log_nonneg ((le_div_iff₀ hlogL).mpr (by simpa using hlogLU.le))
    obtain ⟨h₀, hρ⟩ := quarticDensity_logWindow x s ht hL hLU.le
    rw [ite_eq_left ht]
    refine ⟨h₀, hρ.trans ?_⟩
    calc
      _ ≤ x.damping t * ((22 / 27) * Real.log (Real.log (x.L1 s) / Real.log (x.L0 s)) ^ 3) :=
        mul_le_mul_of_nonneg_left (logarithmicTripleWindow_bound _ _ _ _ hlogL hlogLU
          (by rw [hratio]; exact hell) (by ring)) (Real.exp_nonneg _)
      _ ≤ x.damping t * densityConstant := by
        unfold densityConstant
        exact mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hlog₀ hlog 3) (by norm_num))
          (Real.exp_nonneg _)
      _ = _ := mul_comm _ _
  · simp [quarticDensity, ht]
/-- Bound the self-convolution of the quartic density by the squared density constant times t exp(−t/X). -/
theorem quarticDensity_convolution_bound (x : Scale) (s : Savings) (t : ℝ) (ht : 0 ≤ t) :
    0 ≤ densityConvolution x s t ∧
      densityConvolution x s t ≤ densityConstant ^ 2 * t * x.damping t := by
  unfold densityConvolution
  let I := Set.Ioo (0 : ℝ) t
  let M := densityConstant ^ 2 * x.damping t
  have hI : Integrable ((I.indicator fun _ => M)) := by
    apply IntegrableOn.integrable_indicator _ measurableSet_Ioo
    exact integrableOn_const (by simp [Real.volume_Ioo])
  have hbound (u : ℝ) : 0 ≤ quarticDensity x s u * quarticDensity x s (t - u) ∧
      quarticDensity x s u * quarticDensity x s (t - u) ≤ I.indicator (fun _ => M) u := by
    obtain ⟨hu₀, hu⟩ := quarticDensity_bound x s u
    obtain ⟨hv₀, hv⟩ := quarticDensity_bound x s (t - u)
    refine ⟨mul_nonneg hu₀ hv₀, ?_⟩
    by_cases hi : u ∈ I
    · have hv' : 0 < t - u := sub_pos.mpr hi.2
      rw [Set.indicator_of_mem hi]
      rw [ite_eq_left hi.1] at hu
      rw [ite_eq_left hv'] at hv
      have hD : x.damping u * x.damping (t - u) = x.damping t := by
        rw [← x.damping_add, add_sub_cancel]
      calc
        _ ≤ (densityConstant * x.damping u) * (densityConstant * x.damping (t - u)) :=
          mul_le_mul hu hv hv₀ (hu₀.trans hu)
        _ = _ := by unfold M; rw [← hD]; ring
    · rw [Set.indicator_of_notMem hi]
      by_cases hu' : 0 < u
      · have hv' : ¬ 0 < t - u := fun h => hi ⟨hu', sub_pos.mp h⟩
        simp only [ite_eq_right hv'] at hv
        simp [le_antisymm hv hv₀]
      · simp only [ite_eq_right hu'] at hu
        simp [le_antisymm hu hu₀]
  constructor
  · exact integral_nonneg (fun u => (hbound u).1)
  · refine (integral_mono_of_nonneg (Filter.Eventually.of_forall (fun u => (hbound u).1)) hI
      (Filter.Eventually.of_forall (fun u => (hbound u).2))).trans_eq ?_
    rw [integral_indicator_const _ measurableSet_Ioo]
    simp [M, smul_eq_mul, Real.volume_Ioo, measureReal_def, ENNReal.toReal_ofReal ht]
    ring

end LeanGoldbach
