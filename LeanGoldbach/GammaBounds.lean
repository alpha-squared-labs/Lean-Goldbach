/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic

/-! The vertical-strip Gamma estimate for the Laplace explicit formula. -/

noncomputable section

open Complex MeasureTheory Set

namespace LeanGoldbach
/-- On the right half-plane, real gamma at the real part bounds the norm of complex gamma. -/
private theorem norm_gamma_le_real_gamma {z : ℂ} (hz : 0 < z.re) :
    ‖Gamma z‖ ≤ Real.Gamma z.re := by
  rw [Gamma_eq_integral hz, GammaIntegral, Real.Gamma_eq_integral hz]
  refine (norm_integral_le_integral_norm _).trans_eq ?_
  apply setIntegral_congr_fun measurableSet_Ioi
  intro y hy
  dsimp only
  rw [norm_mul, Complex.norm_of_nonneg (Real.exp_nonneg _), norm_cpow_eq_rpow_re_of_pos hy]
  simp

/-- Exponential decay of Gamma on the critical line. -/
theorem gamma_half_line {z : ℂ} (hz : z.re = 1 / 2) :
    ‖Gamma z‖ ≤ Real.sqrt (2 * Real.pi) * Real.exp (-Real.pi * |z.im| / 2) := by
  have hconj : 1 - z = (starRingEnd ℂ) z := by
    apply Complex.ext <;> norm_num [hz]
  have hsplit : z = ((1 / 2 : ℝ) : ℂ) + (z.im : ℂ) * Complex.I := by
    apply Complex.ext <;> simp [hz]
  have hsin : sin ((Real.pi : ℂ) * z) = (Real.cosh (Real.pi * z.im) : ℂ) := by
    have harg : (Real.pi : ℂ) * z = ((Real.pi * z.im : ℝ) : ℂ) * Complex.I + (Real.pi : ℂ) / 2 := by
      conv_lhs => rw [hsplit]
      push_cast
      ring
    rw [harg, sin_add_pi_div_two, cos_mul_I, ← Complex.ofReal_cosh]
  have h := Gamma_mul_Gamma_one_sub z
  rw [hconj, Gamma_conj, hsin, mul_conj', ← Complex.ofReal_div, ← Complex.ofReal_pow, Complex.ofReal_inj] at h
  have hcosh : Real.exp (Real.pi * |z.im|) / 2 ≤ Real.cosh (Real.pi * z.im) := by
    rw [show Real.cosh (Real.pi * z.im) = Real.cosh (Real.pi * |z.im|) by
      rcases le_or_gt 0 z.im with hy | hy
      · rw [abs_of_nonneg hy]
      · rw [abs_of_neg hy, mul_neg, Real.cosh_neg]]
    rw [Real.cosh_eq]
    linarith [Real.exp_pos (-(Real.pi * |z.im|))]
  apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).1
  calc
    ‖Gamma z‖ ^ 2 = Real.pi / Real.cosh (Real.pi * z.im) := h
    _ ≤ Real.pi / (Real.exp (Real.pi * |z.im|) / 2) :=
      div_le_div_of_nonneg_left Real.pi_pos.le (by positivity) hcosh
    _ = (Real.sqrt (2 * Real.pi) * Real.exp (-Real.pi * |z.im| / 2)) ^ 2 := by
      rw [mul_pow, Real.sq_sqrt (by positivity), ← Real.exp_nat_mul]
      norm_num only [Nat.cast_ofNat]
      rw [show 2 * (-Real.pi * |z.im| / 2) = -(Real.pi * |z.im|) by ring, Real.exp_neg]
      field_simp
/-- Bound gamma on each positive half-integer vertical line with exponential decay in the height. -/
private theorem gamma_half_integer_line (j : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, z.re = 1 / 2 + j →
      ‖Gamma z‖ ≤ C * (1 + |z.im|) ^ j * Real.exp (-Real.pi * |z.im| / 2) := by
  induction j with
  | zero =>
      exact ⟨Real.sqrt (2 * Real.pi), by positivity, fun z hz => by simpa using gamma_half_line (z := z) (by simpa using hz)⟩
  | succ j ih =>
      obtain ⟨C, hC, h⟩ := ih
      refine ⟨(j + 1 : ℝ) * C, by positivity, ?_⟩
      intro z hz
      let w := z - 1
      have hw : w.re = 1 / 2 + j := by simp [w, hz]; ring
      have hwim : w.im = z.im := by simp [w]
      have hw₀ : w ≠ 0 := by
        have hpos : 0 < w.re := by rw [hw]; positivity
        intro he
        simp [he] at hpos
      have hwnorm : ‖w‖ ≤ (j + 1 : ℝ) * (1 + |z.im|) := by
        have hnorm : ‖w‖ ≤ |w.re| + |w.im| := by
          calc
            ‖w‖ = ‖(w.re : ℂ) + (w.im : ℂ) * I‖ := congrArg norm (re_add_im w).symm
            _ ≤ _ := by simpa [norm_mul] using norm_add_le (w.re : ℂ) ((w.im : ℂ) * I)
        rw [hw, hwim, abs_of_pos (by positivity : 0 < 1 / 2 + (j : ℝ))] at hnorm
        refine hnorm.trans ?_
        nlinarith [mul_nonneg (Nat.cast_nonneg j : 0 ≤ (j : ℝ)) (abs_nonneg z.im)]
      conv_lhs => rw [show z = w + 1 by simp [w], Gamma_add_one _ hw₀, norm_mul]
      have hi := h w hw
      rw [hwim] at hi
      calc
        _ ≤ ((j + 1 : ℝ) * (1 + |z.im|)) * (C * (1 + |z.im|) ^ j * Real.exp (-Real.pi * |z.im| / 2)) :=
          mul_le_mul hwnorm hi (norm_nonneg _) (by positivity)
        _ = _ := by rw [pow_succ]; ring
/-- Extend the vertical gamma estimate uniformly across a positive strip starting at real part one half. -/
private theorem gamma_positive_strip (N : ℕ) (hN : 0 < N) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, z.re ∈ Icc (1 / 2 : ℝ) (1 / 2 + N) →
      ‖Gamma z‖ ≤ C * (1 + |z.im|) ^ (z.re - 1 / 2) * Real.exp (-Real.pi * |z.im| / 2) := by
  let l : ℝ := 1 / 2
  let u : ℝ := 1 / 2 + N
  have hlu : l < u := by dsimp [l, u]; exact lt_add_of_pos_right _ (by exact_mod_cast hN)
  obtain ⟨A, hA, hleft⟩ := gamma_half_integer_line 0
  obtain ⟨B, hB, hright⟩ := gamma_half_integer_line N
  let C := max A B * Real.exp (u ^ 2 + ((N : ℝ) + Real.pi / 2) ^ 2 / 4)
  have hC : 0 < C := mul_pos (hA.trans_le (le_max_left _ _)) (Real.exp_pos _)
  refine ⟨C, hC, fun z hz => ?_⟩
  let t := z.im
  let T := 1 + |t|
  have hT : 0 < T := by dsimp [T]; positivity
  have hlog : 0 ≤ Real.log T := Real.log_nonneg (by dsimp [T]; linarith [abs_nonneg t])
  let E (w : ℂ) := (w - (t : ℂ) * I) ^ 2 - (w - (l : ℂ)) * (Real.log T : ℂ) +
    ((Real.pi * |t| / 2 : ℝ) : ℂ)
  let f (w : ℂ) := Gamma w * Complex.exp (E w)
  have hnorm (w : ℂ) : ‖f w‖ = ‖Gamma w‖ *
      Real.exp (w.re ^ 2 - (w.im - t) ^ 2 - (w.re - l) * Real.log T + Real.pi * |t| / 2) := by
    simp only [f, norm_mul, norm_exp, E, add_re, sub_re, mul_re, mul_im, ofReal_re, ofReal_im, I_re,
      I_im, sub_im, pow_two]
    congr 2
    ring
  have hboundary (j : ℕ) (hj : j ≤ N) (D : ℝ) (hD : 0 < D) (hDC : D ≤ max A B)
      (w : ℂ) (hw : w.re = l + j)
      (hΓ : ‖Gamma w‖ ≤ D * (1 + |w.im|) ^ j * Real.exp (-Real.pi * |w.im| / 2)) : ‖f w‖ ≤ C := by
    let v := |w.im - t|
    have hv : 0 ≤ v := abs_nonneg _
    have htri₁ : |w.im| ≤ |t| + v := by
      rw [show w.im = t + (w.im - t) by ring] at ⊢
      exact abs_add_le _ _
    have htri₂ : |t| ≤ |w.im| + v := by
      simpa only [v, add_sub_cancel, abs_sub_comm t w.im] using abs_add_le w.im (t - w.im)
    have hT' : 1 + |w.im| ≤ T * (1 + v) := by
      dsimp only [T]
      nlinarith [mul_nonneg (abs_nonneg t) hv]
    have hpow : (1 + |w.im|) ^ j ≤ Real.exp ((j : ℝ) * Real.log T + (j : ℝ) * v) := by
      have hbase : 1 + |w.im| ≤ T * Real.exp v :=
        hT'.trans (mul_le_mul_of_nonneg_left (by linarith [Real.add_one_le_exp v]) hT.le)
      refine (pow_le_pow_left₀ (by positivity) hbase j).trans_eq ?_
      nth_rw 1 [← Real.exp_log hT]
      rw [← Real.exp_add, ← Real.exp_nat_mul, mul_add]
    have hjR : (j : ℝ) ≤ N := by exact_mod_cast hj
    have hwlo : 0 ≤ w.re := by rw [hw]; dsimp [l]; positivity
    have hwsq : w.re ^ 2 ≤ u ^ 2 := pow_le_pow_left₀ hwlo (by rw [hw]; exact add_le_add le_rfl hjR) 2
    have hquad : w.re ^ 2 - (w.im - t) ^ 2 + (j : ℝ) * v + Real.pi * (|t| - |w.im|) / 2 ≤
        u ^ 2 + ((N : ℝ) + Real.pi / 2) ^ 2 / 4 := by
      have hsq : v ^ 2 = (w.im - t) ^ 2 := sq_abs _
      have hpi := mul_le_mul_of_nonneg_left (show |t| - |w.im| ≤ v by linarith) Real.pi_pos.le
      nlinarith [mul_le_mul_of_nonneg_right hjR hv, sq_nonneg (v - ((N : ℝ) + Real.pi / 2) / 2)]
    rw [hnorm]
    calc
      _ ≤ (D * Real.exp ((j : ℝ) * Real.log T + (j : ℝ) * v) * Real.exp (-Real.pi * |w.im| / 2)) *
          Real.exp (w.re ^ 2 - (w.im - t) ^ 2 - (w.re - l) * Real.log T + Real.pi * |t| / 2) := by
        gcongr
        exact hΓ.trans (by gcongr)
      _ = D * Real.exp (w.re ^ 2 - (w.im - t) ^ 2 + (j : ℝ) * v + Real.pi * (|t| - |w.im|) / 2) := by
        rw [show w.re - l = (j : ℝ) by rw [hw]; ring]
        simp only [mul_assoc, ← Real.exp_add]
        congr 2
        ring
      _ ≤ C := mul_le_mul hDC (Real.exp_le_exp.mpr hquad) (Real.exp_pos _).le (le_of_lt (hD.trans_le hDC))
  have hlC : ∀ w ∈ re ⁻¹' {l}, ‖f w‖ ≤ C := by
    intro w hw
    have hw' : w.re = l + (0 : ℕ) := by simpa using hw
    exact hboundary 0 (Nat.zero_le N) A hA (le_max_left _ _) w hw' (hleft w hw')
  have huC : ∀ w ∈ re ⁻¹' {u}, ‖f w‖ ≤ C := by
    intro w hw
    exact hboundary N le_rfl B hB (le_max_right _ _) w (Set.mem_singleton_iff.mp hw) (hright w (Set.mem_singleton_iff.mp hw))
  have hdiff : DiffContOnCl ℂ f (HadamardThreeLines.verticalStrip l u) := by
    apply DifferentiableOn.diffContOnCl
    have hdiff' : DifferentiableOn ℂ f {w : ℂ | 0 < w.re} := by
      intro w hw
      apply DifferentiableAt.differentiableWithinAt
      apply DifferentiableAt.mul
      · exact differentiableAt_Gamma w fun n => by
          intro h
          have hr := congrArg re h
          simp at hr
          have : 0 < w.re := hw
          linarith [Nat.cast_nonneg (α := ℝ) n]
      · unfold E; fun_prop
    apply hdiff'.mono
    intro w hw
    have hsubset : HadamardThreeLines.verticalStrip l u ⊆ re ⁻¹' Icc l u := by
      intro ζ hζ
      have hζ' : ζ.re ∈ Ioo l u := hζ
      exact ⟨hζ'.1.le, hζ'.2.le⟩
    have hclosed : w ∈ re ⁻¹' Icc l u :=
      closure_minimal hsubset (isClosed_Icc.preimage continuous_re) hw
    exact (by norm_num : (0 : ℝ) < l).trans_le hclosed.1
  have hbounded : BddAbove ((norm ∘ f) '' HadamardThreeLines.verticalClosedStrip l u) := by
    have hcont : ContinuousOn Real.Gamma (Icc l u) := fun r hr =>
      (Real.differentiableAt_Gamma fun n => by
        intro he
        have hr' : 0 < r := (by norm_num : (0 : ℝ) < l).trans_le hr.1
        linarith [Nat.cast_nonneg (α := ℝ) n]).continuousAt.continuousWithinAt
    obtain ⟨M, hM⟩ := (isCompact_Icc.image_of_continuousOn hcont).bddAbove
    refine ⟨max 0 M * Real.exp (u ^ 2 + Real.pi * |t| / 2), ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    have hw' : w.re ∈ Icc l u := hw
    rw [Function.comp_apply, hnorm]
    apply mul_le_mul _ _ (Real.exp_pos _).le (le_max_left _ _)
    · exact (norm_gamma_le_real_gamma ((by norm_num : (0 : ℝ) < l).trans_le hw'.1)).trans
        ((hM ⟨w.re, hw', rfl⟩).trans (le_max_right _ _))
    · apply Real.exp_le_exp.mpr
      have hs : w.re ^ 2 ≤ u ^ 2 := pow_le_pow_left₀ ((by norm_num : (0 : ℝ) ≤ l).trans hw'.1) hw'.2 2
      exact add_le_add ((sub_le_self _ (mul_nonneg (sub_nonneg.mpr hw'.1) hlog)).trans
        ((sub_le_self _ (sq_nonneg (w.im - t))).trans hs)) le_rfl
  have hnormz := HadamardThreeLines.norm_le_interp_of_mem_verticalClosedStrip' hlu hz hdiff hbounded hlC huC
  rw [← Real.rpow_add hC, show 1 - (z.re - l) / (u - l) + (z.re - l) / (u - l) = 1 by ring,
    Real.rpow_one] at hnormz
  rw [hnorm, show z.im - t = 0 by simp [t], zero_pow (by decide : 2 ≠ 0), sub_zero] at hnormz
  have hfinal := (le_div_iff₀ (Real.exp_pos (z.re ^ 2 - (z.re - l) * Real.log T + Real.pi * |t| / 2))).2 hnormz
  refine hfinal.trans ?_
  rw [div_eq_mul_inv, ← Real.exp_neg, Real.rpow_def_of_pos hT]
  conv_rhs => rw [mul_assoc, ← Real.exp_add]
  apply mul_le_mul_of_nonneg_left _ hC.le
  apply Real.exp_le_exp.mpr
  dsimp only [l, t]
  nlinarith only [sq_nonneg z.re]
/-- A positive integer shift of gamma absorbs the corresponding power of the imaginary part. -/
private theorem gamma_shift_lower (k : ℕ) {z : ℂ} (hz : z.im ≠ 0) :
    ‖Gamma z‖ * |z.im| ^ k ≤ ‖Gamma (z + k)‖ := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hne : z + (k : ℂ) ≠ 0 := by
        intro he
        apply hz
        simpa using congrArg Complex.im he
      rw [Nat.cast_succ, ← add_assoc, Gamma_add_one _ hne, norm_mul, pow_succ]
      rw [← mul_assoc, mul_comm ‖z + (k : ℂ)‖]
      exact mul_le_mul ih (by simpa using abs_im_le_norm (z + (k : ℂ))) (abs_nonneg _) (norm_nonneg _)
/-- On a fixed vertical strip, gamma has exponential decay with the Stirling polynomial factor above height one. -/
theorem gamma_verticalStrip_bound (a b : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, z.re ∈ Set.Icc a b → 1 ≤ |z.im| →
      ‖Complex.Gamma z‖ ≤
        C * (1 + |z.im|) ^ (z.re - 1 / 2) * Real.exp (-Real.pi * |z.im| / 2) := by
  obtain ⟨k, hk⟩ := exists_nat_ge (1 / 2 - a)
  obtain ⟨N, hN⟩ := exists_nat_gt (max 0 (b + k - 1 / 2))
  have hN' : 0 < N := by exact_mod_cast (le_max_left _ _).trans_lt hN
  obtain ⟨C, hC, hGamma⟩ := gamma_positive_strip N hN'
  refine ⟨C * (2 : ℝ) ^ k, by positivity, ?_⟩
  intro z hz hi
  have hi₀ : 0 < |z.im| := zero_lt_one.trans_le hi
  have him : z.im ≠ 0 := abs_pos.mp hi₀
  have hr : (z + (k : ℂ)).re ∈ Icc (1 / 2 : ℝ) (1 / 2 + N) := by
    simp only [add_re, natCast_re, mem_Icc]
    constructor
    · linarith [hz.1]
    · linarith [hz.2, (le_max_right 0 (b + k - 1 / 2)).trans_lt hN]
  have h := (gamma_shift_lower k him).trans (hGamma _ hr)
  simp only [add_im, natCast_im, add_zero, add_re, natCast_re] at h
  have hpow : (1 + |z.im|) ^ k ≤ (2 : ℝ) ^ k * |z.im| ^ k := by
    rw [← mul_pow]
    exact pow_le_pow_left₀ (by positivity) (by linarith) k
  rw [show z.re + (k : ℝ) - 1 / 2 = (z.re - 1 / 2) + k by ring, Real.rpow_add (by positivity),
    Real.rpow_natCast] at h
  apply le_of_mul_le_mul_right _ (by positivity : 0 < |z.im| ^ k)
  refine h.trans ?_
  calc
    _ ≤ C * ((1 + |z.im|) ^ (z.re - 1 / 2) * ((2 : ℝ) ^ k * |z.im| ^ k)) * Real.exp (-Real.pi * |z.im| / 2) := by
      gcongr
    _ = _ := by ring

/-- Vertical-strip decay up to the pole at zero, made explicit by the denominator. -/
theorem gamma_nearZero_vertical_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, 0 < z.re → z.re ≤ 1 / 4 →
      ‖Gamma z‖ ≤ C / z.re * (1 + |z.im|) ^ (z.re - 1 / 2) * Real.exp (-Real.pi * |z.im| / 2) := by
  obtain ⟨C, hC, hΓ⟩ := gamma_positive_strip 1 Nat.one_pos
  refine ⟨2 * C, by positivity, ?_⟩
  intro z hz hsmall
  let T := 1 + |z.im|
  have hT : 0 < T := by dsimp only [T]; positivity
  have hn : 0 < ‖z‖ := hz.trans_le (re_le_norm z)
  have hnz := norm_pos_iff.mp hn
  have hr : (z + 1).re ∈ Icc (1 / 2 : ℝ) (1 / 2 + (1 : ℕ)) := by
    simp only [add_re, one_re, Nat.cast_one, mem_Icc]
    exact ⟨by linarith only [hz], by linarith only [hsmall]⟩
  have h := hΓ (z + 1) hr
  simp only [add_re, one_re, add_im, one_im, add_zero] at h
  change ‖Gamma (z + 1)‖ ≤ C * T ^ (z.re + 1 - 1 / 2) *
    Real.exp (-Real.pi * |z.im| / 2) at h
  rw [show z.re + 1 - 1 / 2 = (z.re - 1 / 2) + 1 by ring,
    Real.rpow_add hT, Real.rpow_one] at h
  have hden : z.re * T / 2 ≤ ‖z‖ := by
    have hi : z.re * |z.im| ≤ ‖z‖ :=
      (mul_le_of_le_one_left (abs_nonneg _) (by linarith only [hsmall] : z.re ≤ 1)).trans (abs_im_le_norm z)
    dsimp only [T]
    linarith only [hi, re_le_norm z]
  change ‖Gamma z‖ ≤ 2 * C / z.re * T ^ (z.re - 1 / 2) * Real.exp (-Real.pi * |z.im| / 2)
  calc
    _ = ‖Gamma (z + 1)‖ / ‖z‖ := by
      rw [Gamma_add_one _ hnz, norm_mul, mul_comm ‖z‖, mul_div_cancel_right₀ _ hn.ne']
    _ ≤ (C * (T ^ (z.re - 1 / 2) * T) * Real.exp (-Real.pi * |z.im| / 2)) /
        (z.re * T / 2) := div_le_div₀ (by positivity) h (by positivity) hden
    _ = _ := by field_simp [hz.ne', hT.ne']

end LeanGoldbach
