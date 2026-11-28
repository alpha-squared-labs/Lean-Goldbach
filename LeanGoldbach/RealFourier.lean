/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic

/-! Plancherel for the integral Fourier transform of an integrable square-integrable function. -/

noncomputable section

open Finset MeasureTheory Set
open scoped ContDiff FourierTransform InnerProductSpace SchwartzMap

namespace LeanGoldbach
/-- Transfer the Fourier transform between the two factors in an integral pairing. -/
private theorem realFourier_pairing {f g : ℝ → ℂ} (hf : Integrable f) (hg : Integrable g) :
    (∫ t, 𝓕 f t * g t) = ∫ u, f u * 𝓕 g u := by
  let L := innerₗ ℝ
  have hL : Continuous (fun p : ℝ × ℝ => L p.1 p.2) := by
    simpa [L, real_inner_comm] using (continuous_fst.inner continuous_snd :
      Continuous (fun p : ℝ × ℝ => ⟪p.1, p.2⟫_ℝ))
  have hflip : L.flip = L := by
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    change ⟪y, x⟫_ℝ = ⟪x, y⟫_ℝ
    exact real_inner_comm x y
  have h := VectorFourier.integral_fourierIntegral_smul_eq_flip (L := L) Real.continuous_fourierChar hL hf hg
  rw [hflip] at h
  exact h
/-- The integral of the squared norm of an L² function is its squared L² norm. -/
private theorem lpTwo_norm_square (f : Lp ℂ 2 (volume : Measure ℝ)) :
    (∫ t : ℝ, ‖f t‖ ^ 2) = ‖f‖ ^ 2 := by
  have h := inner_self_eq_norm_sq_to_K (𝕜 := ℂ) f
  rw [L2.inner_def] at h
  simp_rw [inner_self_eq_norm_sq_to_K (𝕜 := ℂ)] at h
  change (∫ t : ℝ, (‖f t‖ : ℂ) ^ 2) = (‖f‖ : ℂ) ^ 2 at h
  simp_rw [← Complex.ofReal_pow] at h
  exact Complex.ofReal_injective ((integral_complex_ofReal (f := fun t : ℝ => ‖f t‖ ^ 2)).symm.trans h)

/-- The integral transform agrees almost everywhere with Mathlib's `L²` Fourier transform. -/
theorem realFourier_memLp_and_energy {f : ℝ → ℂ} (hf : Integrable f) (hf₂ : MemLp f 2) :
    MemLp (𝓕 f) 2 ∧ (∫ t, ‖𝓕 f t‖ ^ 2) = ∫ t, ‖f t‖ ^ 2 := by
  let f₂ := hf₂.toLp f
  let g₂ : Lp ℂ 2 (volume : Measure ℝ) := 𝓕 f₂
  have hcont : Continuous (𝓕 f) :=
    VectorFourier.fourierIntegral_continuous (L := innerₗ ℝ) Real.continuous_fourierChar
      (by simpa only [innerₗ_apply_apply] using (continuous_fst.inner continuous_snd :
        Continuous (fun p : ℝ × ℝ => ⟪p.1, p.2⟫_ℝ))) hf
  have hae : (𝓕 f) =ᵐ[volume] g₂ := by
    refine ae_eq_of_integral_contDiff_smul_eq hcont.locallyIntegrable
      ((Lp.memLp g₂).locallyIntegrable (by norm_num)) ?_
    intro φ hφ hsupp
    have hsupp' : HasCompactSupport (Complex.ofRealCLM ∘ φ) := hsupp.comp_left rfl
    have hφ' : ContDiff ℝ ∞ (Complex.ofRealCLM ∘ φ) := by fun_prop
    let ψ := hsupp'.toSchwartzMap hφ'
    have h := congrArg (fun F : 𝓢'(ℝ, ℂ) => F ψ) (Lp.fourier_toTemperedDistribution_eq f₂)
    change (𝓕 (f₂ : 𝓢'(ℝ, ℂ))) ψ = (g₂ : 𝓢'(ℝ, ℂ)) ψ at h
    rw [TemperedDistribution.fourier_apply, Lp.toTemperedDistribution_apply, Lp.toTemperedDistribution_apply] at h
    calc
      _ = ∫ t, 𝓕 f t * ψ t := by
        apply integral_congr_ae
        refine Filter.Eventually.of_forall (fun t => ?_)
        change φ t • 𝓕 f t = 𝓕 f t * (φ t : ℂ)
        rw [Complex.real_smul, mul_comm]
      _ = ∫ t, f t * 𝓕 (ψ : ℝ → ℂ) t := realFourier_pairing hf ψ.integrable
      _ = ∫ t, (𝓕 ψ) t • f₂ t := by
        apply integral_congr_ae
        filter_upwards [hf₂.coeFn_toLp] with t ht
        change f t * (𝓕 ψ) t = _
        rw [smul_eq_mul, ht, mul_comm]
      _ = ∫ t, ψ t • g₂ t := h
      _ = _ := by rfl
  refine ⟨(Lp.memLp g₂).ae_eq hae.symm, ?_⟩
  calc
    _ = ∫ t, ‖g₂ t‖ ^ 2 := integral_congr_ae (hae.mono fun t ht => by rw [ht])
    _ = ‖g₂‖ ^ 2 := lpTwo_norm_square g₂
    _ = ‖f₂‖ ^ 2 := by rw [show ‖g₂‖ = ‖f₂‖ from Lp.norm_fourier_eq f₂]
    _ = ∫ t, ‖f₂ t‖ ^ 2 := (lpTwo_norm_square f₂).symm
    _ = _ := integral_congr_ae (hf₂.coeFn_toLp.mono fun _ ht => congrArg (fun w : ℂ => ‖w‖ ^ 2) ht)

/-- Gallagher's mean-square estimate, including repeated frequencies. -/
theorem gallagher_expSum_meanSquare (indices : Finset ℕ) (a : ℕ → ℂ) (γ : ℕ → ℝ)
    (T : ℝ) (hT : 0 < T) :
    (∫ t in Set.Icc (-T) T, ‖∑ n ∈ indices, a n * Complex.exp (-(t * γ n : ℝ) * Complex.I)‖ ^ 2) ≤
      8 * Real.pi * T ^ 2 *
        ∫ v : ℝ, ‖∑ n ∈ indices, (Set.Ico (γ n - 1 / T) (γ n)).indicator (fun _ => a n) v‖ ^ 2 := by
  let W : Set ℝ := Set.Ico (-1 / T) 0
  let A (j : ℕ) : Set ℝ := Set.Ico (γ j - 1 / T) (γ j)
  let F (u : ℝ) : ℂ := ∑ j ∈ indices, (A j).indicator (fun _ => a j) u
  let φ (t u : ℝ) := Complex.exp (-(t * u : ℝ) * Complex.I)
  let K (t : ℝ) : ℂ := ∫ u in W, φ t u
  let S (t : ℝ) : ℂ := ∑ j ∈ indices, a j * φ t (γ j)
  have hfinite (j : ℕ) : volume (A j) ≠ ⊤ := by simp [A, Real.volume_Ico]
  have hF₁ : Integrable F := integrable_finsetSum indices fun j _ =>
    (integrableOn_const (hfinite j)).integrable_indicator measurableSet_Ico
  have hF₂ : MemLp F 2 := memLp_finsetSum indices fun j _ =>
    memLp_indicator_const 2 measurableSet_Ico.nullMeasurableSet (a j) (Or.inr (hfinite j))
  obtain ⟨hLp, henergy⟩ := realFourier_memLp_and_energy hF₁ hF₂
  have hcont (t : ℝ) : Continuous (φ t) := by unfold φ; fun_prop
  have hone (t j : ℝ) (c : ℂ) :
      (∫ u, φ t u * (Set.Ico (j - 1 / T) j).indicator (fun _ => c) u) = (c * φ t j) * K t := by
    have he (u : ℝ) : φ t u * (Set.Ico (j - 1 / T) j).indicator (fun _ => c) u =
        (Set.Ico (j - 1 / T) j).indicator (fun v => φ t v * c) u := by
      by_cases hu : u ∈ Set.Ico (j - 1 / T) j
      · rw [Set.indicator_of_mem hu, Set.indicator_of_mem hu]
      · rw [Set.indicator_of_notMem hu, Set.indicator_of_notMem hu, mul_zero]
    simp_rw [he]
    rw [integral_indicator measurableSet_Ico, integral_Ico_eq_integral_Ioc]
    have hbounds : j - 1 / T ≤ j := by linarith [one_div_pos.mpr hT]
    rw [← intervalIntegral.integral_of_le hbounds]
    have h := intervalIntegral.integral_comp_add_right (fun u => φ t u * c) (a := -1 / T) (b := 0) j
    rw [zero_add, show -1 / T + j = j - 1 / T by ring] at h
    rw [← h]
    have hsplit (u : ℝ) : φ t (u + j) * c = (c * φ t j) * φ t u := by
      unfold φ
      push_cast
      rw [show -( (t : ℂ) * ((u : ℂ) + j)) * Complex.I =
        (-( (t : ℂ) * u) * Complex.I) + (-( (t : ℂ) * j) * Complex.I) by ring, Complex.exp_add]
      ring
    simp_rw [hsplit]
    have ht₀ : -1 / T ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by norm_num) hT.le
    rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_of_le ht₀]
    unfold K W
    rw [integral_Ico_eq_integral_Ioc]
  have hidentity (t : ℝ) : 𝓕 F (t / (2 * Real.pi)) = S t * K t := by
    rw [Real.fourier_eq']
    have hφ (u : ℝ) : Complex.exp ((↑ (-2 * Real.pi * ⟪u, t / (2 * Real.pi)⟫_ℝ) * Complex.I)) = φ t u := by
      unfold φ
      congr 2
      simp only [RCLike.inner_apply', RCLike.conj_to_real]
      field_simp
      push_cast
      ring
    simp_rw [hφ, smul_eq_mul, F, Finset.mul_sum]
    rw [integral_finsetSum indices (fun j _ => ?_)]
    · simp_rw [A, hone]
      unfold S
      rw [Finset.sum_mul]
    · have hpoint (u : ℝ) : φ t u * (A j).indicator (fun _ => a j) u =
          (A j).indicator (fun v => φ t v * a j) u := by
        by_cases hu : u ∈ A j <;> simp [hu]
      simp_rw [hpoint]
      apply IntegrableOn.integrable_indicator _ measurableSet_Ico
      exact (((hcont t).mul continuous_const).integrableOn_Icc (a := γ j - 1 / T) (b := γ j)).mono_set
        Set.Ico_subset_Icc_self
  have hkernel (t : ℝ) (ht : t ∈ Set.Icc (-T) T) : 1 / (2 * T) ≤ ‖K t‖ := by
    have hW : IntegrableOn (φ t) W := (hcont t).integrableOn_Icc.mono_set Set.Ico_subset_Icc_self
    have hreal : (K t).re = ∫ u in W, Real.cos (t * u) := by
      unfold K
      change RCLike.re (∫ u in W, φ t u) = _
      rw [← integral_re hW]
      apply setIntegral_congr_fun measurableSet_Ico
      intro u _
      simp [φ, Complex.exp_re, Complex.mul_re, Complex.mul_im]
    have hpoint (u : ℝ) (hu : u ∈ W) : (1 / 2 : ℝ) ≤ Real.cos (t * u) := by
      have ht' : |t| ≤ T := abs_le.mpr ht
      have hu' : |u| ≤ 1 / T := by
        rw [abs_of_nonpos hu.2.le]
        simpa [neg_div] using neg_le_neg hu.1
      have habs : |t * u| ≤ 1 := by
        rw [abs_mul]
        exact (mul_le_mul ht' hu' (abs_nonneg _) hT.le).trans_eq (by field_simp)
      have hs : (t * u) ^ 2 ≤ 1 := by
        have hs := pow_le_pow_left₀ (abs_nonneg _) habs 2
        simpa only [sq_abs, one_pow] using hs
      linarith [Real.one_sub_sq_div_two_le_cos (x := t * u)]
    calc
      1 / (2 * T) = ∫ _ : ℝ in W, (1 / 2 : ℝ) := by
        rw [setIntegral_const, smul_eq_mul, measureReal_def, Real.volume_Ico]
        rw [show 0 - -1 / T = 1 / T by ring, ENNReal.toReal_ofReal (one_div_pos.mpr hT).le]
        ring
      _ ≤ (K t).re := by
        rw [hreal]
        have hcos : IntegrableOn (fun u => Real.cos (t * u)) W :=
          ((Real.continuous_cos.comp (continuous_const.mul continuous_id)).integrableOn_Icc).mono_set Set.Ico_subset_Icc_self
        exact setIntegral_mono_on (integrableOn_const (by simp [W, Real.volume_Ico])) hcos measurableSet_Ico hpoint
      _ ≤ ‖K t‖ := Complex.re_le_norm _
  let G (t : ℝ) := ‖𝓕 F (t / (2 * Real.pi))‖ ^ 2
  have hG₀ (t : ℝ) : 0 ≤ G t := sq_nonneg _
  have hp := mul_pos (by norm_num : (0 : ℝ) < 2) Real.pi_pos
  have hG : Integrable G := by
    simp only [G, div_eq_mul_inv]
    exact (integrable_comp_mul_right_iff (fun t => ‖𝓕 F t‖ ^ (2 : ℕ)) (inv_ne_zero hp.ne')).2
      (hLp.integrable_norm_pow two_ne_zero)
  have hpoint (t : ℝ) (ht : t ∈ Set.Icc (-T) T) : ‖S t‖ ^ 2 ≤ 4 * T ^ 2 * G t := by
    have h := hkernel t ht
    have hlow : ‖S t‖ ≤ (2 * T) * ‖𝓕 F (t / (2 * Real.pi))‖ := by
      rw [hidentity, norm_mul]
      have h' : 1 ≤ (2 * T) * ‖K t‖ := by
        simpa [mul_comm] using (div_le_iff₀ (by positivity : 0 < 2 * T)).1 h
      calc
        _ ≤ ‖S t‖ * ((2 * T) * ‖K t‖) := le_mul_of_one_le_right (norm_nonneg _) h'
        _ = _ := by ring
    have hs := pow_le_pow_left₀ (norm_nonneg _) hlow 2
    unfold G
    exact hs.trans_eq (by ring)
  have hbound : (∫ t in Set.Icc (-T) T, ‖S t‖ ^ 2) ≤ 4 * T ^ 2 * ∫ t, G t := by
    calc
      _ ≤ ∫ t in Set.Icc (-T) T, 4 * T ^ 2 * G t := by
        have hmem := ae_restrict_mem (μ := volume) (s := Set.Icc (-T) T) measurableSet_Icc
        exact integral_mono_of_nonneg (Filter.Eventually.of_forall (fun t => sq_nonneg ‖S t‖))
          (hG.const_mul _).integrableOn (hmem.mono hpoint)
      _ ≤ ∫ t, 4 * T ^ 2 * G t := setIntegral_le_integral (hG.const_mul _)
        (Filter.Eventually.of_forall (fun t => mul_nonneg (by positivity) (hG₀ t)))
      _ = _ := integral_const_mul _ _
  refine hbound.trans_eq ?_
  have hGint := Measure.integral_comp_div (fun w => ‖𝓕 F w‖ ^ (2 : ℕ)) (2 * Real.pi)
  change (∫ t, G t) = _ at hGint
  rw [hGint, abs_of_pos hp, smul_eq_mul, henergy]
  unfold F
  ring

end LeanGoldbach
