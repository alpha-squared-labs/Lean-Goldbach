/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcs
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.Pi

/-! Mellin estimates for the separated product boxes in (DLV-E24). -/

noncomputable section

open Finset MeasureTheory Set Filter Topology
open scoped ENNReal FourierTransform InnerProductSpace

namespace LeanGoldbach
/-- Write the Mellin kernel on its compact support using the ordinary exponential of the logarithmic phase. -/
private theorem mellinKernel_eq_log_integral {bounds : ℕ → ℝ} {ψ : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) (v t : ℝ) :
    mellinKernel ψ v t =
      ∫ y in Set.Icc (1 / 2 : ℝ) 2, (ψ y / (y : ℂ)) *
        Complex.exp ((-(Real.log y * t) : ℝ) * Complex.I) * e (v * y) := by
  let J := Set.Icc (1 / 2 : ℝ) 2
  let g (y : ℝ) := ψ y * e (v * y) * (y : ℂ) ^ (-(t : ℂ) * Complex.I) / (y : ℂ)
  have hOut (y : ℝ) (hy : y ∉ J) : g y = 0 := by simp [g, hψ.2.1 y hy]
  have hPos (y : ℝ) (hy : y ∉ Set.Ioi (0 : ℝ)) : g y = 0 := by
    apply hOut
    intro hj
    exact hy ((by norm_num : (0 : ℝ) < 1 / 2).trans_le hj.1)
  change (∫ y in Set.Ioi (0 : ℝ), g y) = _
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero hPos,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero hOut]
  apply setIntegral_congr_fun measurableSet_Icc
  intro y hy
  have hy₀ : 0 < y := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hy.1
  have hyC : (y : ℂ) ≠ 0 := by exact_mod_cast hy₀.ne'
  have hPhase : (y : ℂ) ^ (-(t : ℂ) * Complex.I) =
      Complex.exp ((-(Real.log y * t) : ℝ) * Complex.I) := by
    rw [Complex.cpow_def_of_ne_zero hyC, ← Complex.ofReal_log hy₀.le]
    congr 1
    push_cast
    ring
  dsimp only [g]
  rw [hPhase]
  ring
/-- The Mellin kernel of a smooth box is measurable jointly in its two frequencies. -/
private theorem measurable_mellinKernel_box {bounds : ℕ → ℝ} {ψ : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) : Measurable (fun p : ℝ × ℝ => mellinKernel ψ p.1 p.2) := by
  let J := Set.Icc (1 / 2 : ℝ) 2
  let g (p : (ℝ × ℝ) × ℝ) := (ψ p.2 / (p.2 : ℂ)) *
    Complex.exp ((-(Real.log p.2 * p.1.2) : ℝ) * Complex.I) * e (p.1.1 * p.2)
  have hg : Measurable g := by
    have hψ' : Measurable (fun p : (ℝ × ℝ) × ℝ => ψ p.2) := hψ.1.continuous.measurable.comp measurable_snd
    have hlog : Measurable (fun p : (ℝ × ℝ) × ℝ => Real.log p.2) := Real.measurable_log.comp measurable_snd
    have hphase : Measurable (fun p : (ℝ × ℝ) × ℝ =>
        Complex.exp ((-(Real.log p.2 * p.1.2) : ℝ) * Complex.I)) :=
      Complex.continuous_exp.measurable.comp
        ((Complex.measurable_ofReal.comp ((hlog.mul (measurable_snd.comp measurable_fst)).neg)).mul_const _)
    have he : Continuous (fun p : (ℝ × ℝ) × ℝ => e (p.1.1 * p.2)) := by unfold e; fun_prop
    exact ((hψ'.div (Complex.measurable_ofReal.comp measurable_snd)).mul hphase).mul he.measurable
  convert (hg.stronglyMeasurable.integral_prod_right' (ν := volume.restrict J)).measurable using 1
  ext p
  exact mellinKernel_eq_log_integral hψ p.1 p.2
/-- Uniformly bound the Mellin kernel by three times the zeroth-order box bound. -/
private theorem mellinKernel_norm_le_box {bounds : ℕ → ℝ} {ψ : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) (v t : ℝ) :
    ‖mellinKernel ψ v t‖ ≤ 3 * max 1 (bounds 0) := by
  let W := max 1 (bounds 0)
  have hW : 0 ≤ W := zero_le_one.trans (le_max_left _ _)
  rw [mellinKernel_eq_log_integral hψ]
  have hNorm (y : ℝ) (hy : y ∈ Set.Icc (1 / 2 : ℝ) 2) :
      ‖(ψ y / (y : ℂ)) * Complex.exp ((-(Real.log y * t) : ℝ) * Complex.I) * e (v * y)‖ ≤ 2 * W := by
    have hy₀ : 0 < y := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hy.1
    have hΨ : ‖ψ y‖ ≤ W :=
      (by simpa only [iteratedDeriv_zero] using hψ.2.2 0 y : ‖ψ y‖ ≤ bounds 0).trans (le_max_right _ _)
    have hPhase : ‖Complex.exp ((-(Real.log y * t) : ℝ) * Complex.I)‖ = 1 := by
      simp [Complex.norm_exp, Complex.mul_re]
    have he : ‖e (v * y)‖ = 1 := by simp [e, Complex.norm_exp, Complex.mul_re]
    rw [norm_mul, norm_mul, hPhase, he, mul_one, mul_one, norm_div, Complex.norm_of_nonneg hy₀.le]
    exact (div_le_div₀ hW hΨ (by norm_num) hy.1).trans_eq (by ring)
  refine (norm_setIntegral_le_of_norm_le_const measure_Icc_lt_top hNorm).trans_eq ?_
  rw [Real.volume_real_Icc_of_le (by norm_num : (1 / 2 : ℝ) ≤ 2)]
  dsimp only [W]
  ring

set_option maxHeartbeats 450000 in
/-- Absolute convergence and a tail bound beyond the nonstationary threshold. -/
private theorem mellinBox_tail {bounds : ℕ → ℝ} (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ F : ℝ → ℂ) (M T v : ℝ),
      SmoothBoxWeight bounds ψ → Measurable F → 0 ≤ M → (∀ t, ‖F t‖ ≤ M) →
      16 * Real.pi * (1 + |v|) ≤ T →
      Integrable (fun t : ℝ => F t * mellinKernel ψ v t) ∧
      ‖∫ t in (Set.Icc (-T) T)ᶜ, F t * mellinKernel ψ v t‖ ≤ C * (M / T ^ A) := by
  obtain ⟨D, hD, hStationary⟩ := mellinKernel_nonstationary bounds (A + 2)
  let g (t : ℝ) := (1 + t ^ 2)⁻¹
  have hg : Integrable g := integrable_inv_one_add_sq
  have hG : 0 ≤ ∫ t, g t := integral_nonneg (fun t => by dsimp only [g]; positivity)
  refine ⟨1 + D * (∫ t, g t), by positivity, ?_⟩
  intro ψ F M T v hψ hF hM hBound hT
  let I := Set.Icc (-T) T
  let L (t : ℝ) := F t * mellinKernel ψ v t
  let R := D * M / T ^ A
  have hT₀ : 0 < T := (by positivity : 0 < 16 * Real.pi * (1 + |v|)).trans_le hT
  have hR : 0 ≤ R := by dsimp only [R]; positivity
  have hPair : Measurable (fun t : ℝ => (v, t)) := measurable_const.prodMk measurable_id
  have hKernel : Measurable (fun t : ℝ => mellinKernel ψ v t) := by
    simpa only [Function.comp_def] using (measurable_mellinKernel_box hψ).comp hPair
  have hMeas : Measurable L := hF.mul hKernel
  have hPoint (t : ℝ) (ht : t ∉ I) : ‖L t‖ ≤ R * g t := by
    have htT : T ≤ |t| := (lt_of_not_ge fun h : |t| ≤ T => ht (abs_le.mp h)).le
    have htD := hStationary ψ v t hψ (hT.trans htT)
    have hP : T ^ A ≤ (1 + |t|) ^ A := pow_le_pow_left₀ hT₀.le
      (htT.trans (by linarith only [] : |t| ≤ 1 + |t|)) _
    have hQ : 1 + t ^ 2 ≤ (1 + |t|) ^ 2 := by nlinarith only [sq_abs t, abs_nonneg t]
    have hDen : T ^ A * (1 + t ^ 2) ≤ (1 + |t|) ^ (A + 2) := by
      rw [pow_add]
      exact mul_le_mul hP hQ (by positivity) (by positivity)
    dsimp only [L, R, g]
    rw [norm_mul]
    calc
      _ ≤ M * (D / (1 + |t|) ^ (A + 2)) :=
        mul_le_mul (hBound t) htD (norm_nonneg _) hM
      _ = (M * D) / (1 + |t|) ^ (A + 2) := by ring
      _ ≤ (M * D) / (T ^ A * (1 + t ^ 2)) :=
        div_le_div_of_nonneg_left (mul_nonneg hM hD.le) (by positivity) hDen
      _ = (M * D) / T ^ A / (1 + t ^ 2) := by rw [div_div]
      _ = _ := by rw [mul_comm M D, div_eq_mul_inv ((D * M) / T ^ A)]
  have hTail : IntegrableOn L Iᶜ :=
    (hg.const_mul R).integrableOn.mono' hMeas.aestronglyMeasurable (by
      filter_upwards [ae_restrict_mem measurableSet_Icc.compl] with t ht
      exact hPoint t ht)
  have hHead : IntegrableOn L I := by
    refine IntegrableOn.of_bound measure_Icc_lt_top hMeas.aestronglyMeasurable
      (M * (3 * max 1 (bounds 0))) (Eventually.of_forall fun t => ?_)
    dsimp only [L]
    rw [norm_mul]
    exact mul_le_mul (hBound t) (mellinKernel_norm_le_box hψ v t) (norm_nonneg _) hM
  have hFull := hHead.union hTail
  rw [union_compl_self, integrableOn_univ] at hFull
  refine ⟨hFull, ?_⟩
  change ‖∫ t in Iᶜ, L t‖ ≤ _
  calc
    _ ≤ ∫ t in Iᶜ, ‖L t‖ := norm_integral_le_integral_norm _
    _ ≤ ∫ t in Iᶜ, R * g t :=
      setIntegral_mono_on hTail.norm (hg.const_mul R).integrableOn measurableSet_Icc.compl hPoint
    _ ≤ ∫ t, R * g t := setIntegral_le_integral (hg.const_mul R)
      (Eventually.of_forall fun t => by dsimp only [g]; positivity)
    _ = (D * ∫ t, g t) * (M / T ^ A) := by rw [integral_const_mul]; dsimp only [R]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) (by positivity)
/-- Integrate a coefficient function against the Mellin kernel at a fixed additive frequency. -/
def fullMellinBox (ψ F : ℝ → ℂ) (v : ℝ) : ℂ :=
  ∫ t : ℝ, F t * mellinKernel ψ v t
/-- The full Mellin box integral is measurable as a function of the additive frequency. -/
private theorem measurable_fullMellinBox {bounds : ℕ → ℝ} {ψ F : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) (hF : Measurable F) :
    Measurable (fullMellinBox ψ F) :=
  ((hF.comp measurable_snd).mul (measurable_mellinKernel_box hψ)).stronglyMeasurable.integral_prod_right' |>.measurable
/-- Bound the squared norm of a sum by twice the sum of the two squared norms. -/
private theorem boxNorm_add_sq_le (z w : ℂ) : ‖z + w‖ ^ 2 ≤ 2 * (‖z‖ ^ 2 + ‖w‖ ^ 2) := by
  refine (pow_le_pow_left₀ (norm_nonneg _) (norm_add_le _ _) 2).trans ?_
  nlinarith [sq_nonneg (‖z‖ - ‖w‖)]

/-- The full Mellin box has the truncated Plancherel bound and a separately controlled tail. -/
theorem fullMellinBox_point_and_meanSquare (bounds : ℕ → ℝ) (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ F : ℝ → ℂ) (B M T V : ℝ),
      SmoothBoxWeight bounds ψ → Measurable F → 0 ≤ B → 0 ≤ M → 0 ≤ V →
      16 * Real.pi * (1 + V) ≤ T →
      (∀ t ∈ Set.Icc (-T) T, ‖F t‖ ≤ B) → (∀ t, ‖F t‖ ≤ M) →
      (∀ v ∈ Set.Icc (-V) V,
        ‖fullMellinBox ψ F v‖ ^ 2 ≤ C * (B ^ 2 * T + (M / T ^ A) ^ 2)) ∧
      (∫ v in Set.Icc (-V) V, ‖fullMellinBox ψ F v‖ ^ 2) ≤
        C * (B ^ 2 * T + V * (M / T ^ A) ^ 2) := by
  obtain ⟨D, hD, hPlancherel⟩ := integratedMellin_twoPlancherel_integrable bounds
  obtain ⟨C, hC, hTail⟩ := mellinBox_tail (bounds := bounds) A
  let K := 4 * (D + C ^ 2)
  refine ⟨K, by dsimp only [K]; positivity, ?_⟩
  intro ψ F B M T V hψ hF hB hM hV hT hBound hGlobal
  let I := Set.Icc (-T) T
  let J := Set.Icc (-V) V
  let R := C * (M / T ^ A)
  let head := integratedMellinKernel ψ F T
  let tail (v : ℝ) := ∫ t in Iᶜ, F t * mellinKernel ψ v t
  have hT₀ : 0 < T := (by positivity : 0 < 16 * Real.pi * (1 + V)).trans_le hT
  have hR : 0 ≤ R := by dsimp only [R]; positivity
  obtain ⟨hHeadInt, hHeadPoint, hHeadMean⟩ := hPlancherel ψ F B T hψ hF hB hT₀ hBound
  have hPoint (v : ℝ) (hv : v ∈ J) :
      ‖fullMellinBox ψ F v‖ ^ 2 ≤ 2 * (‖head v‖ ^ 2 + R ^ 2) := by
    have hThreshold : 16 * Real.pi * (1 + |v|) ≤ T := by
      have hAbs : |v| ≤ V := abs_le.mpr hv
      exact (mul_le_mul_of_nonneg_left (add_le_add le_rfl hAbs)
        (show 0 ≤ 16 * Real.pi by positivity)).trans hT
    obtain ⟨hInt, hTailNorm⟩ := hTail ψ F M T v hψ hF hM hGlobal hThreshold
    have hEq : fullMellinBox ψ F v = head v + tail v := (integral_add_compl measurableSet_Icc hInt).symm
    rw [hEq]
    exact (boxNorm_add_sq_le _ _).trans (mul_le_mul_of_nonneg_left
      (add_le_add le_rfl (pow_le_pow_left₀ (norm_nonneg _) hTailNorm 2)) (by norm_num))
  have hK_D : 2 * D ≤ K := by dsimp only [K]; nlinarith only [hD, sq_nonneg C]
  have hK_C : 4 * C ^ 2 ≤ K := by dsimp only [K]; linarith
  have hE : R ^ 2 = C ^ 2 * (M / T ^ A) ^ 2 := by dsimp only [R]; rw [mul_pow]
  constructor
  · intro v hv
    refine (hPoint v hv).trans ?_
    calc
      _ ≤ 2 * (D * B ^ 2 * T + R ^ 2) := by gcongr; exact hHeadPoint v
      _ = (2 * D) * (B ^ 2 * T) + (2 * C ^ 2) * (M / T ^ A) ^ 2 := by rw [hE]; ring
      _ ≤ K * (B ^ 2 * T) + K * (M / T ^ A) ^ 2 := by
        exact add_le_add (mul_le_mul_of_nonneg_right hK_D (by positivity))
          (mul_le_mul_of_nonneg_right (by nlinarith only [hK_C, sq_nonneg C]) (by positivity))
      _ = _ := by ring
  · have hConst : IntegrableOn (fun _ : ℝ => R ^ 2) J := integrableOn_const measure_Icc_lt_top.ne
    have hRight : IntegrableOn (fun v : ℝ => 2 * (‖head v‖ ^ 2 + R ^ 2)) J :=
      (hHeadInt.integrableOn.add hConst).const_mul 2
    have hLeft : IntegrableOn (fun v : ℝ => ‖fullMellinBox ψ F v‖ ^ 2) J := by
      refine hRight.mono' ((measurable_fullMellinBox hψ hF).norm.pow_const 2).aestronglyMeasurable ?_
      filter_upwards [ae_restrict_mem measurableSet_Icc] with v hv
      rw [Real.norm_of_nonneg (sq_nonneg _)]
      exact hPoint v hv
    have hHeadRestricted : ∫ v in J, ‖head v‖ ^ 2 ≤ D * B ^ 2 * T :=
      (setIntegral_le_integral hHeadInt (Eventually.of_forall fun v => sq_nonneg _)).trans hHeadMean
    have hVol : volume.real J = 2 * V := by
      dsimp only [J]
      rw [Real.volume_real_Icc_of_le (by linarith only [hV])]
      ring
    calc
      _ ≤ ∫ v in J, 2 * (‖head v‖ ^ 2 + R ^ 2) := setIntegral_mono_on hLeft hRight measurableSet_Icc hPoint
      _ ≤ 2 * (D * B ^ 2 * T + (2 * V) * R ^ 2) := by
        rw [integral_const_mul, integral_add hHeadInt.integrableOn hConst, setIntegral_const, smul_eq_mul, hVol]
        gcongr
      _ = (2 * D) * (B ^ 2 * T) + (4 * C ^ 2) * (V * (M / T ^ A) ^ 2) := by rw [hE]; ring
      _ ≤ K * (B ^ 2 * T) + K * (V * (M / T ^ A) ^ 2) :=
        add_le_add (mul_le_mul_of_nonneg_right hK_D (by positivity))
          (mul_le_mul_of_nonneg_right hK_C (by positivity))
      _ = _ := by ring


/-- A higher prime-power coordinate costs at most the square root of its box scale.
The weight includes any bounded character factor and logarithmic phase. -/
theorem primePowerBox_twist_bound {S : Finset ℕ} {j : ℕ} (hj : 2 ≤ j) {Y B t : ℝ}
    (hB : 0 ≤ B) (a : ℕ → ℂ) (z : ℕ → ℝ)
    (hS : ∀ n ∈ S, 1 ≤ n ∧ (n : ℝ) ^ j ≤ 2 * Y) (hA : ∀ n ∈ S, ‖a n‖ ≤ B) :
    ‖∑ n ∈ S, a n * Complex.exp ((t * z n : ℝ) * Complex.I)‖ ≤
      (B * Real.sqrt 2) * Real.sqrt Y := by
  let R := Real.sqrt (2 * Y)
  have hR : 0 ≤ R := Real.sqrt_nonneg _
  have hSub : S ⊆ Finset.Icc 1 ⌊R⌋₊ := by
    intro n hn
    obtain ⟨hn₁, hn₂⟩ := hS n hn
    have hn₁R : (1 : ℝ) ≤ n := by exact_mod_cast hn₁
    have hnR : (n : ℝ) ≤ R := Real.le_sqrt_of_sq_le ((pow_le_pow_right₀ hn₁R hj).trans hn₂)
    exact Finset.mem_Icc.mpr ⟨hn₁, (Nat.le_floor_iff hR).mpr hnR⟩
  have hPhase (n : ℕ) : ‖Complex.exp ((t * z n : ℝ) * Complex.I)‖ = 1 := by
    simp [Complex.norm_exp, Complex.mul_re]
  calc
    _ ≤ ∑ n ∈ S, ‖a n * Complex.exp ((t * z n : ℝ) * Complex.I)‖ := norm_sum_le _ _
    _ ≤ ∑ _n ∈ S, B := Finset.sum_le_sum fun n hn => by rw [norm_mul, hPhase, mul_one]; exact hA n hn
    _ ≤ ∑ _n ∈ Finset.Icc 1 ⌊R⌋₊, B :=
      Finset.sum_le_sum_of_subset_of_nonneg hSub (fun _ _ _ => hB)
    _ = (⌊R⌋₊ : ℝ) * B := by simp [nsmul_eq_mul, Nat.card_Icc]
    _ ≤ R * B := mul_le_mul_of_nonneg_right (Nat.floor_le hR) hB
    _ = _ := by dsimp only [R]; rw [Real.sqrt_mul (by norm_num : 0 ≤ (2 : ℝ))]; ring

/-- Uniformly on polynomial Mellin heights, ordinary centred prime coordinates and bounded
higher-power coordinates together cost the square root of the product of their scales. -/
theorem centeredMixedBoxFrequency_bound (hGRH : DirichletLZerosOnLine)
    (bounds : ℕ → ℝ) (k : ℕ) (B D η : ℝ) (hη : 0 < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q)
      (P : Finset (Fin k)) (Y : Fin k → ℝ) (w : Fin k → ℝ → ℂ) (weighted : Fin k → Bool)
      (F : Fin k → ℝ → ℂ) (t : ℝ), (q : ℝ) ≤ 2 * x.X → |t| ≤ x.X ^ B →
      (∀ i, 1 ≤ Y i) →
      (∀ i ∈ P, 2 ≤ Y i ∧ Y i ≤ x.X ^ B ∧ SmoothBoxWeight bounds (w i) ∧
        F i = fun u => centeredPrimeTwist χ (Y i) u (w i) (weighted i)) →
      (∀ i ∉ P, ‖F i t‖ ≤ D * Real.sqrt (Y i)) →
      ‖∏ i, F i t‖ ≤ C * x.X ^ η * Real.sqrt (∏ i, Y i) := by
  let σ := η / ((k : ℝ) + 1)
  have hσ : 0 < σ := div_pos hη (by positivity)
  obtain ⟨K, hK, hPrime⟩ := centeredPrimeTwist_bound hGRH bounds B σ hσ
  let L := max 1 (max K D)
  have hL : 0 < L := zero_lt_one.trans_le (le_max_left _ _)
  refine ⟨L ^ k, by positivity, ?_⟩
  intro x q _ χ P Y w weighted F t hq ht hY hOn hOff
  classical
  have hx : 1 ≤ x.X := (by norm_num : (1 : ℝ) ≤ 2).trans x.two_le
  have hx₀ : 0 ≤ x.X := zero_le_one.trans hx
  have hXpow : 1 ≤ x.X ^ σ := Real.one_le_rpow hx hσ.le
  have hQ (i : Fin k) : ‖F i t‖ ≤ (L * x.X ^ σ) * Real.sqrt (Y i) := by
    by_cases hi : i ∈ P
    · obtain ⟨h₁, h₂, hW, hF⟩ := hOn i hi
      rw [hF]
      exact (hPrime x q χ (Y i) t (w i) (weighted i) hq h₁ h₂ ht hW).trans
        (mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_right ((le_max_left K D).trans (le_max_right 1 (max K D)))
            (Real.rpow_nonneg hx₀ σ)) (Real.sqrt_nonneg _))
    · refine (hOff i hi).trans (mul_le_mul_of_nonneg_right ?_ (Real.sqrt_nonneg _))
      calc
        D ≤ L := (le_max_right K D).trans (le_max_right 1 (max K D))
        _ ≤ _ := by simpa only [mul_one] using mul_le_mul_of_nonneg_left hXpow hL.le
  have hExp : σ * (k : ℝ) ≤ η := by
    calc
      _ ≤ σ * ((k : ℝ) + 1) := mul_le_mul_of_nonneg_left (by linarith only []) hσ.le
      _ = _ := by dsimp only [σ]; field_simp
  have hProd :
      (∏ i : Fin k, (L * x.X ^ σ) * Real.sqrt (Y i)) =
        (L * x.X ^ σ) ^ k * Real.sqrt (∏ i, Y i) := by
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
      Real.sqrt_prod _ (fun i _ => zero_le_one.trans (hY i))]
  rw [norm_prod]
  calc
    _ ≤ ∏ i : Fin k, (L * x.X ^ σ) * Real.sqrt (Y i) :=
      Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i _ => hQ i)
    _ = (L * x.X ^ σ) ^ k * Real.sqrt (∏ i, Y i) := hProd
    _ = L ^ k * x.X ^ (σ * (k : ℝ)) * Real.sqrt (∏ i, Y i) := by
      rw [mul_pow, Real.rpow_mul hx₀, Real.rpow_natCast]
    _ ≤ _ :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hx hExp)
        (by positivity)) (Real.sqrt_nonneg _)

/-- Pointwise and averaged bounds for a mixed box after the coordinate twists have been separated. -/
theorem centeredMixedProductBox_point_and_meanSquare (hGRH : DirichletLZerosOnLine)
    (bounds kernelBounds : ℕ → ℝ) (k A : ℕ) (B D ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q)
      (P : Finset (Fin k)) (Y : Fin k → ℝ) (w : Fin k → ℝ → ℂ) (weighted : Fin k → Bool)
      (F : Fin k → ℝ → ℂ) (ψ : ℝ → ℂ) (T V M : ℝ),
      (q : ℝ) ≤ 2 * x.X → 0 ≤ V → 0 ≤ M → 16 * Real.pi * (1 + V) ≤ T → T ≤ x.X ^ B →
      (∀ i, 1 ≤ Y i) → SmoothBoxWeight kernelBounds ψ → (∀ i, Measurable (F i)) →
      (∀ i ∈ P, 2 ≤ Y i ∧ Y i ≤ x.X ^ B ∧ SmoothBoxWeight bounds (w i) ∧
        F i = fun u => centeredPrimeTwist χ (Y i) u (w i) (weighted i)) →
      (∀ i ∉ P, ∀ t ∈ Set.Icc (-T) T, ‖F i t‖ ≤ D * Real.sqrt (Y i)) →
      (∀ t, ‖∏ i, F i t‖ ≤ M) →
      let G v := fullMellinBox ψ (fun t => ∏ i, F i t) v
      (∀ v ∈ Set.Icc (-V) V,
        ‖G v‖ ^ 2 ≤ C * (x.X ^ ε * (∏ i, Y i) * T + (M / T ^ A) ^ 2)) ∧
      (∫ v in Set.Icc (-V) V, ‖G v‖ ^ 2) ≤
        C * (x.X ^ ε * (∏ i, Y i) * T + V * (M / T ^ A) ^ 2) := by
  obtain ⟨P₀, hP₀, hFreq⟩ := centeredMixedBoxFrequency_bound hGRH bounds k B D (ε / 2) (half_pos hε)
  obtain ⟨C₀, hC₀, hFull⟩ := fullMellinBox_point_and_meanSquare kernelBounds A
  let C := C₀ * max 1 (P₀ ^ 2)
  refine ⟨C, by dsimp only [C]; positivity, ?_⟩
  intro x q _ χ P Y w weighted F ψ T V M hq hV hM hT hTX hY hψ hMeas hOn hOff hGlobal
  let W := ∏ i, Y i
  have hW : 0 ≤ W := Finset.prod_nonneg (fun i _ => zero_le_one.trans (hY i))
  have hx : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hT₀ : 0 < T := (by positivity : 0 < 16 * Real.pi * (1 + V)).trans_le hT
  let G (t : ℝ) := ∏ i, F i t
  let K := P₀ * x.X ^ (ε / 2) * Real.sqrt W
  have hK : 0 ≤ K := by dsimp only [K]; positivity
  have hG : Measurable G := Finset.measurable_fun_prod _ (fun i _ => hMeas i)
  have hBnd (t : ℝ) (ht : t ∈ Set.Icc (-T) T) : ‖G t‖ ≤ K :=
    hFreq x q χ P Y w weighted F t hq ((abs_le.mpr ht).trans hTX) hY hOn (fun i hi => hOff i hi t ht)
  have hKsq : K ^ 2 = P₀ ^ 2 * x.X ^ ε * W := by
    dsimp only [K]
    rw [mul_pow, mul_pow, Real.sq_sqrt hW, ← Real.rpow_two (x.X ^ (ε / 2)), ← Real.rpow_mul hx.le,
      show ε / 2 * 2 = ε by ring]
  obtain ⟨hPoint, hMean⟩ := hFull ψ G K M T V hψ hG hK hM hV hT hBnd hGlobal
  have hC (R : ℝ) (hR : 0 ≤ R) : C₀ * (K ^ 2 * T + R) ≤ C * (x.X ^ ε * W * T + R) := by
    rw [hKsq]
    dsimp only [C]
    have hP : 0 ≤ x.X ^ ε * W * T := by positivity
    calc
      _ = C₀ * ((P₀ ^ 2) * (x.X ^ ε * W * T) + 1 * R) := by ring
      _ ≤ C₀ * (max 1 (P₀ ^ 2) * (x.X ^ ε * W * T) + max 1 (P₀ ^ 2) * R) :=
        mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_right (le_max_right _ _) hP)
          (mul_le_mul_of_nonneg_right (le_max_left _ _) hR)) hC₀.le
      _ = _ := by ring
  exact ⟨fun v hv => (hPoint v hv).trans (hC _ (sq_nonneg _)),
    hMean.trans (hC _ (mul_nonneg hV (sq_nonneg _)))⟩

/-- Smoothness of the product cutoff gives decay in the additive variable,
with the cost of differentiating the multiplicative twist displayed. -/
theorem mellinKernel_additive_decay (bounds : ℕ → ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ : ℝ → ℂ) (v t : ℝ), SmoothBoxWeight bounds ψ →
      ‖mellinKernel ψ v t‖ ≤ C * (1 + |t|) / (1 + |v|) := by
  let A := max 1 (bounds 0)
  let B := max 1 (bounds 1)
  let D := 2 * B + 4 * A
  have hA : 0 < A := zero_lt_one.trans_le (le_max_left _ _)
  have hB : 0 < B := zero_lt_one.trans_le (le_max_left _ _)
  have hD : 0 < D := by dsimp only [D]; positivity
  refine ⟨3 * A + (2 * Real.pi)⁻¹ * ((3 / 2) * D), by positivity, ?_⟩
  intro ψ v t hψ
  let J := Set.Icc (1 / 2 : ℝ) 2
  let R (y : ℝ) := ((y⁻¹ : ℝ) : ℂ)
  let P (y : ℝ) := Complex.exp ((-(Real.log y * t) : ℝ) * Complex.I)
  let U (y : ℝ) := ψ y * R y
  let F (y : ℝ) := U y * P y
  have hOut (y : ℝ) (hy : y ∉ J) : F y = 0 := by simp [F, U, hψ.2.1 y hy]
  have hNear (y : ℝ) (hy : y ∉ J) : F =ᶠ[𝓝 y] (0 : ℝ → ℂ) := by
    filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hy] with z hz
    exact hOut z hz
  have hP (y : ℝ) : ‖P y‖ = 1 := by simp [P, Complex.norm_exp, Complex.mul_re]
  have hY (y : ℝ) (hy : y ∈ J) : 0 < y := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hy.1
  have hRF (y : ℝ) (hy : y ∈ J) : ContDiffAt ℝ 1 R y :=
    Complex.ofRealCLM.contDiff.contDiffAt.comp y (contDiffAt_id.inv (hY y hy).ne')
  have hPF (y : ℝ) (hy : y ∈ J) : ContDiffAt ℝ 1 P y := by
    have hL : ContDiffAt ℝ 1 (fun z : ℝ => -(Real.log z * t)) y :=
      (((Real.contDiffAt_log.mpr (hY y hy).ne').mul contDiffAt_const)).neg
    exact ((Complex.ofRealCLM.contDiff.contDiffAt.comp y hL).mul contDiffAt_const).cexp
  have hF : ContDiff ℝ 1 F := contDiff_iff_contDiffAt.mpr fun y => by
    by_cases hy : y ∈ J
    · exact (((hψ.1.of_le (by simp)).contDiffAt.mul (hRF y hy)).mul (hPF y hy))
    · exact contDiff_const.contDiffAt.congr_of_eventuallyEq (hNear y hy)
  have hF₀ (y : ℝ) (hy : y ∈ J) : ‖F y‖ ≤ 2 * A := by
    have hψ₀ : ‖ψ y‖ ≤ A :=
      (by simpa only [iteratedDeriv_zero] using hψ.2.2 0 y : ‖ψ y‖ ≤ bounds 0).trans (le_max_right _ _)
    have hInv : y⁻¹ ≤ 2 := by
      simpa only [inv_div, div_one] using inv_anti₀ (by norm_num : (0 : ℝ) < 1 / 2) hy.1
    change ‖(ψ y * R y) * P y‖ ≤ _
    rw [norm_mul, norm_mul, hP, mul_one]
    have hR : ‖R y‖ = y⁻¹ := Complex.norm_of_nonneg (inv_nonneg.mpr (hY y hy).le)
    rw [hR, mul_comm 2 A]
    exact mul_le_mul hψ₀ hInv (inv_nonneg.mpr (hY y hy).le) hA.le
  have hF₁ (y : ℝ) (hy : y ∈ J) : ‖deriv F y‖ ≤ D * (1 + |t|) := by
    have hy₀ := hY y hy
    have hInv : y⁻¹ ≤ 2 := by
      simpa only [inv_div, div_one] using inv_anti₀ (by norm_num : (0 : ℝ) < 1 / 2) hy.1
    have hψ₀ : ‖ψ y‖ ≤ A :=
      (by simpa only [iteratedDeriv_zero] using hψ.2.2 0 y : ‖ψ y‖ ≤ bounds 0).trans (le_max_right _ _)
    have hψ₁ : ‖deriv ψ y‖ ≤ B :=
      (by simpa only [iteratedDeriv_one] using hψ.2.2 1 y : ‖deriv ψ y‖ ≤ bounds 1).trans (le_max_right _ _)
    have hR : HasDerivAt R ((-(y ^ 2)⁻¹ : ℝ) : ℂ) y := (hasDerivAt_inv hy₀.ne').ofReal_comp
    have hR₀ : ‖R y‖ ≤ 2 := (Complex.norm_of_nonneg (inv_nonneg.mpr hy₀.le)).trans_le hInv
    have hR₁ : ‖((-(y ^ 2)⁻¹ : ℝ) : ℂ)‖ ≤ 4 := by
      rw [Complex.ofReal_neg, norm_neg, Complex.norm_of_nonneg (by positivity), ← inv_pow]
      exact (pow_le_pow_left₀ (by positivity : 0 ≤ y⁻¹) hInv 2).trans_eq (by norm_num)
    have hP' : HasDerivAt P (P y * ((-(y⁻¹ * t) : ℝ) * Complex.I)) y := by
      have h := (Real.hasDerivAt_log hy₀.ne').mul_const t |>.neg |>.ofReal_comp |>.mul_const Complex.I |>.cexp
      exact h
    have hP₁ : ‖P y * ((-(y⁻¹ * t) : ℝ) * Complex.I)‖ ≤ 2 * |t| := by
      rw [norm_mul, norm_mul, hP, Complex.norm_I, Complex.norm_real, Real.norm_eq_abs,
        one_mul, mul_one, abs_neg, abs_mul, abs_of_nonneg (inv_nonneg.mpr hy₀.le)]
      exact mul_le_mul_of_nonneg_right hInv (abs_nonneg _)
    have hW := (hψ.1.differentiable (by simp) y).hasDerivAt
    have hU₀ : ‖U y‖ ≤ 2 * A := by
      unfold U
      rw [norm_mul, mul_comm 2 A]
      exact mul_le_mul hψ₀ hR₀ (norm_nonneg _) hA.le
    have hU := hW.mul hR
    have hDu : ‖deriv ψ y * R y + ψ y * ((-(y ^ 2)⁻¹ : ℝ) : ℂ)‖ ≤ D := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_mul]
      have h₁ := mul_le_mul hψ₁ hR₀ (norm_nonneg _) hB.le
      have h₂ := mul_le_mul hψ₀ hR₁ (norm_nonneg _) hA.le
      exact (add_le_add h₁ h₂).trans_eq (by dsimp only [D]; ring)
    have hDer : HasDerivAt F
        ((deriv ψ y * R y + ψ y * ((-(y ^ 2)⁻¹ : ℝ) : ℂ)) * P y +
          U y * (P y * ((-(y⁻¹ * t) : ℝ) * Complex.I))) y := hU.mul hP'
    rw [hDer.deriv]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul, hP, mul_one]
    calc
      _ ≤ D + (2 * A) * (2 * |t|) :=
        add_le_add hDu (mul_le_mul hU₀ hP₁ (norm_nonneg _) (by positivity))
      _ ≤ _ := by dsimp only [D]; nlinarith only [mul_nonneg hB.le (abs_nonneg t)]
  have hDerOut (y : ℝ) (hy : y ∉ J) : deriv F y = 0 := by
    rw [(hNear y hy).deriv_eq]
    simp
  have hS {f : ℝ → ℂ} (hf : ∀ y ∉ J, f y = 0) : HasCompactSupport f :=
    HasCompactSupport.of_support_subset_isCompact isCompact_Icc
      (Function.support_subset_iff.mpr (fun y hy => by
        by_contra hout
        exact hy (hf y hout)))
  have hI₀ : Integrable F := hF.continuous.integrable_of_hasCompactSupport (hS hOut)
  have hI₁ : Integrable (deriv F) := (hF.continuous_deriv le_rfl).integrable_of_hasCompactSupport (hS hDerOut)
  have hVolume : volume.real J = 3 / 2 := by
    dsimp only [J]
    rw [Real.volume_real_Icc_of_le (by norm_num : (1 / 2 : ℝ) ≤ 2)]
    norm_num
  have hN {f : ℝ → ℂ} (hf : Integrable f) (ho : ∀ y ∉ J, f y = 0)
      (K : ℝ) (hK : ∀ y ∈ J, ‖f y‖ ≤ K) : (∫ y, ‖f y‖) ≤ (3 / 2) * K := by
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (fun y hy => by rw [ho y hy, norm_zero])]
    refine (setIntegral_mono_on hf.norm.integrableOn (integrableOn_const measure_Icc_lt_top.ne)
      measurableSet_Icc hK).trans_eq ?_
    rw [setIntegral_const, hVolume, smul_eq_mul]
  have hFourier : mellinKernel ψ v t = 𝓕 F (-v) := by
    rw [mellinKernel_eq_log_integral hψ, Real.fourier_eq']
    conv_rhs =>
      rw [← setIntegral_eq_integral_of_forall_compl_eq_zero
        (s := J) (fun y hy => by rw [hOut y hy, smul_zero])]
    apply setIntegral_congr_fun measurableSet_Icc
    intro y _hy
    have he :
        Complex.exp ((↑(-2 * Real.pi * inner ℝ y (-v))) * Complex.I) = e (v * y) := by
      rw [e, Real.inner_apply]
      congr 1
      push_cast
      ring
    simp only [he, F, U, P, R, smul_eq_mul, Complex.ofReal_inv, div_eq_mul_inv]
    ring
  have hInt (n : ℕ) (hn : n ≤ 1) : Integrable (iteratedDeriv n F) := by
    interval_cases n
    · simpa only [iteratedDeriv_zero] using hI₀
    · simpa only [iteratedDeriv_one] using hI₁
  have h := Real.one_add_pow_mul_norm_fourier_le hF hInt (-v)
  simp only [pow_one, abs_neg, iteratedDeriv_one] at h
  rw [hFourier]
  apply (le_div_iff₀ (by positivity : 0 < 1 + |v|)).mpr
  rw [mul_comm ‖𝓕 F (-v)‖]
  refine h.trans ((add_le_add (hN hI₀ hOut _ hF₀)
    (mul_le_mul_of_nonneg_left (hN hI₁ hDerOut _ hF₁) (by positivity))).trans ?_)
  have hA₁ : 3 * A ≤ 3 * A * (1 + |t|) := by nlinarith [mul_nonneg hA.le (abs_nonneg t)]
  calc
    _ = 3 * A + ((2 * Real.pi)⁻¹ * ((3 / 2) * D)) * (1 + |t|) := by ring
    _ ≤ 3 * A * (1 + |t|) + ((2 * Real.pi)⁻¹ * ((3 / 2) * D)) * (1 + |t|) :=
      add_le_add hA₁ le_rfl
    _ = _ := by ring

/-- An integrable first absolute Mellin moment gives the reciprocal additive decay
used when a mixed reference has a smooth continuous coordinate. -/
theorem fullMellinBox_decay_of_moment (bounds : ℕ → ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ F : ℝ → ℂ), SmoothBoxWeight bounds ψ → Measurable F →
      Integrable (fun t : ℝ => (1 + |t|) * ‖F t‖) → ∀ v : ℝ,
      ‖fullMellinBox ψ F v‖ ≤ (C / (1 + |v|)) * (∫ t : ℝ, (1 + |t|) * ‖F t‖) := by
  obtain ⟨C, hC, hDecay⟩ := mellinKernel_additive_decay bounds
  refine ⟨C, hC, ?_⟩
  intro ψ F hψ hF hMoment v
  let L (t : ℝ) := F t * mellinKernel ψ v t
  let B := C / (1 + |v|)
  let G (t : ℝ) := B * ((1 + |t|) * ‖F t‖)
  have hB : 0 ≤ B := by dsimp only [B]; positivity
  have hG : Integrable G := hMoment.const_mul B
  have hP (t : ℝ) : ‖L t‖ ≤ G t := by
    dsimp only [L, G, B]
    rw [norm_mul]
    exact (mul_le_mul_of_nonneg_left (hDecay ψ v t hψ) (norm_nonneg _)).trans_eq (by ring)
  have hp : Measurable (fun t : ℝ => (v, t)) := measurable_const.prodMk measurable_id
  have hK : Measurable (fun t : ℝ => mellinKernel ψ v t) := by
    simpa only [Function.comp_def] using (measurable_mellinKernel_box hψ).comp hp
  have hL : Integrable L := hG.mono' (hF.mul hK).aestronglyMeasurable (Eventually.of_forall hP)
  calc
    _ ≤ ∫ t, ‖L t‖ := norm_integral_le_integral_norm _
    _ ≤ ∫ t, G t := integral_mono hL.norm hG hP
    _ = _ := by rw [integral_const_mul]

/-- The multiplicative oscillation at height t is the exponential of i times t times the logarithm of the coordinate. -/
def mellinBoxPhase (t y : ℝ) : ℂ := Complex.exp ((t * Real.log y : ℝ) * Complex.I)
/-- The Mellin phase has complex norm one. -/
@[simp] theorem norm_mellinBoxPhase (t y : ℝ) : ‖mellinBoxPhase t y‖ = 1 := by
  simp [mellinBoxPhase, Complex.norm_exp, Complex.mul_re]
/-- A smooth compact box gives an integrable kernel in the Mellin height. -/
theorem mellinKernel_integrable_box {bounds : ℕ → ℝ} {ψ : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) (v : ℝ) : Integrable (mellinKernel ψ v) := by
  obtain ⟨_, _, h⟩ := mellinBox_tail (bounds := bounds) 0
  have hK := (h ψ (fun _ => 1) 1 (16 * Real.pi * (1 + |v|)) v hψ
    measurable_const zero_le_one (fun _ => by simp) le_rfl).1
  simpa only [one_mul] using hK
/-- Mellin inversion recovers the smooth box weight times the additive character at a positive coordinate. -/
private theorem mellinBox_inversion {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} (hψ : SmoothBoxWeight bounds ψ)
    (v : ℝ) {y : ℝ} (hy : 0 < y) :
    (1 / (2 * (Real.pi : ℂ))) * (∫ t : ℝ, mellinBoxPhase t y * mellinKernel ψ v t) =
      ψ y * e (v * y) := by
  let g (u : ℝ) := ψ u * e (v * u)
  let J := Set.Icc (1 / 2 : ℝ) 2
  let G (u : ℝ) := (u : ℂ)⁻¹ * g u
  have hg : Continuous g := hψ.1.continuous.mul (by unfold e; fun_prop)
  have hGI : IntegrableOn G J := by
    have hInv : ContinuousOn (fun u : ℝ => (u : ℂ)⁻¹) J := by
      have hNZ (u : ℝ) (hu : u ∈ J) : (u : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr
        (((by norm_num : (0 : ℝ) < 1 / 2).trans_le hu.1).ne')
      have h := (continuousOn_const (c := (1 : ℂ))).div Complex.continuous_ofReal.continuousOn hNZ
      change ContinuousOn (fun u : ℝ => (1 : ℂ) / (u : ℂ)) J at h
      simpa only [one_div] using h
    exact (hInv.mul hg.continuousOn).integrableOn_Icc
  have hG : Integrable G := by
    refine (hGI.integrable_indicator measurableSet_Icc).congr (Eventually.of_forall fun u => ?_)
    by_cases hu : u ∈ J
    · rw [Set.indicator_of_mem hu]
    · rw [Set.indicator_of_notMem hu]
      simp [G, g, hψ.2.1 u hu]
  have hG0 : MellinConvergent g (0 : ℂ) := by
    simpa only [MellinConvergent, zero_sub, Complex.cpow_neg_one, smul_eq_mul, G] using hG.integrableOn
  have hMellin (t : ℝ) : mellin g (-(t : ℂ) * Complex.I) = mellinKernel ψ v t := by
    unfold mellin mellinKernel
    apply setIntegral_congr_fun measurableSet_Ioi
    intro u hu
    have hu₀ : (u : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (mem_Ioi.mp hu).ne'
    dsimp only
    rw [sub_eq_add_neg, Complex.cpow_add _ _ hu₀, Complex.cpow_neg_one, smul_eq_mul]
    dsimp only [g]
    ring
  have hK0 : Integrable (mellinKernel ψ v) := mellinKernel_integrable_box hψ v
  have hNeg : Integrable (fun t : ℝ => mellinKernel ψ v (-t)) := by
    have h := (integrable_comp_mul_right_iff (mellinKernel ψ v) (by norm_num : (-1 : ℝ) ≠ 0)).mpr hK0
    simpa only [mul_neg, mul_one] using h
  have hHeight (t : ℝ) : mellin g ((t : ℂ) * Complex.I) = mellinKernel ψ v (-t) := by
    simpa only [Complex.ofReal_neg, neg_neg] using hMellin (-t)
  have hV : Complex.VerticalIntegrable (mellin g) 0 volume := by
    change Integrable (fun t : ℝ => mellin g ((0 : ℂ) + (t : ℂ) * Complex.I))
    simpa only [zero_add, hHeight] using hNeg
  have hInv := mellinInv_mellin_eq 0 g hy hG0 hV hg.continuousAt
  rw [mellinInv, Complex.real_smul] at hInv
  push_cast at hInv
  simp only [zero_add, hHeight, smul_eq_mul] at hInv
  have hPhase (t : ℝ) : (y : ℂ) ^ (-((t : ℂ) * Complex.I)) = mellinBoxPhase (-t) y := by
    rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hy.ne'), ← Complex.ofReal_log hy.le]
    unfold mellinBoxPhase
    congr 1
    push_cast
    ring
  simp_rw [hPhase] at hInv
  have hRev := Measure.integral_comp_mul_right (fun t => mellinBoxPhase t y * mellinKernel ψ v t) (-1)
  norm_num only [mul_neg, mul_one, inv_neg, inv_one, abs_neg, abs_one, one_smul] at hRev
  rw [hRev] at hInv
  exact hInv

/-- A smooth function of the product of positive coordinates has a Mellin representation.
The coordinate measures can be discrete or continuous, and the weights can be complex. -/
theorem productBox_integral_eq_fullMellinBox {bounds : ℕ → ℝ} {ψ : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) {k : ℕ} (ν : Fin k → Measure ℝ) [∀ i, SigmaFinite (ν i)]
    (w : Fin k → ℝ → ℂ) (hMeas : ∀ i, Measurable (w i)) (hw : ∀ i, Integrable (w i) (ν i))
    (hPos : ∀ i, ∀ᵐ y ∂ν i, 0 < y) (v : ℝ) :
    (∫ y : Fin k → ℝ, (∏ i, w i (y i)) * ψ (∏ i, y i) * e (v * ∏ i, y i) ∂Measure.pi ν) =
      (1 / (2 * (Real.pi : ℂ))) *
        fullMellinBox ψ (fun t => ∏ i, ∫ y : ℝ, w i y * mellinBoxPhase t y ∂ν i) v := by
  let K := mellinKernel ψ v
  let W (y : Fin k → ℝ) := ∏ i, w i (y i)
  let U (y : Fin k → ℝ) := ∏ i, y i
  let f (t : ℝ) (y : Fin k → ℝ) := (∏ i, w i (y i) * mellinBoxPhase t (y i)) * K t
  let c : ℂ := 1 / (2 * (Real.pi : ℂ))
  have hK : Integrable K := mellinKernel_integrable_box hψ v
  have hKMeas : Measurable K := by
    have hp : Measurable (fun t : ℝ => (v, t)) := measurable_const.prodMk measurable_id
    simpa only [K, Function.comp_def] using (measurable_mellinKernel_box hψ).comp hp
  have hW : Integrable (fun y : Fin k → ℝ => ∏ i, ‖w i (y i)‖) (Measure.pi ν) :=
    Integrable.fintype_prod (fun i => (hw i).norm)
  have hf : Integrable (Function.uncurry f) (volume.prod (Measure.pi ν)) := by
    refine (hK.norm.mul_prod hW).mono' ?_ (Eventually.of_forall fun p => ?_)
    · have hphase (i : Fin k) : Measurable (fun p : ℝ × (Fin k → ℝ) => mellinBoxPhase p.1 (p.2 i)) := by
        have hlog : Measurable (fun p : ℝ × (Fin k → ℝ) => Real.log (p.2 i)) :=
          Real.measurable_log.comp ((measurable_pi_apply i).comp measurable_snd)
        exact Complex.continuous_exp.measurable.comp
          ((Complex.measurable_ofReal.comp (measurable_fst.mul hlog)).mul_const _)
      have hProd : Measurable (fun p : ℝ × (Fin k → ℝ) => ∏ i, w i (p.2 i) * mellinBoxPhase p.1 (p.2 i)) :=
        Finset.measurable_fun_prod _ fun i _ =>
          ((hMeas i).comp ((measurable_pi_apply i).comp measurable_snd)).mul (hphase i)
      exact (hProd.mul (hKMeas.comp measurable_fst)).aestronglyMeasurable
    · change ‖(∏ i, w i (p.2 i) * mellinBoxPhase p.1 (p.2 i)) * K p.1‖ ≤
        ‖K p.1‖ * ∏ i, ‖w i (p.2 i)‖
      simp only [norm_mul, norm_prod, norm_mellinBoxPhase, mul_one]
      exact le_of_eq (mul_comm _ _)
  have hProduct (t : ℝ) :
      (∏ i, ∫ y : ℝ, w i y * mellinBoxPhase t y ∂ν i) * K t =
        ∫ y : Fin k → ℝ, f t y ∂Measure.pi ν := by
    dsimp only [f]
    rw [integral_mul_const, integral_fintype_prod_eq_prod (μ := ν)
      (fun i y => w i y * mellinBoxPhase t y)]
  have hAE : ∀ᵐ y : Fin k → ℝ ∂Measure.pi ν, ∀ i, 0 < y i :=
    Filter.eventually_all.2 (fun i => Measure.tendsto_eval_ae_ae.eventually (hPos i))
  have hPhase (t : ℝ) (y : Fin k → ℝ) (hy : ∀ i, 0 < y i) :
      (∏ i, mellinBoxPhase t (y i)) = mellinBoxPhase t (U y) := by
    simp only [mellinBoxPhase, U, ← Complex.exp_sum]
    congr 1
    rw [Real.log_prod (fun i _ => (hy i).ne')]
    push_cast
    rw [Finset.mul_sum, Finset.sum_mul]
  symm
  unfold fullMellinBox
  change c * (∫ t : ℝ, (∏ i, ∫ y : ℝ, w i y * mellinBoxPhase t y ∂ν i) * K t) =
    ∫ y : Fin k → ℝ, W y * ψ (U y) * e (v * U y) ∂Measure.pi ν
  simp_rw [hProduct]
  rw [integral_integral_swap hf, ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards [hAE] with y hy
  have hy₀ : 0 < U y := Finset.prod_pos (fun i _ => hy i)
  have hEq (t : ℝ) : f t y = W y * (mellinBoxPhase t (U y) * K t) := by
    simp only [f, Finset.prod_mul_distrib, W, hPhase t y hy, mul_assoc]
  simp_rw [hEq, integral_const_mul, mul_left_comm c (W y)]
  rw [mellinBox_inversion hψ v hy₀, mul_assoc]


/-- A smooth continuous coordinate has arbitrary Mellin decay, including
the bounded heights in which no integration by parts is needed. -/
theorem continuousMellinCoordinate_decay (bounds : ℕ → ℝ) (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ : ℝ → ℂ) (t : ℝ), SmoothBoxWeight bounds ψ →
      ‖∫ y in Set.Icc (1 / 2 : ℝ) 2, (ψ y / (y : ℂ)) * mellinBoxPhase t y‖ ≤ C / (1 + |t|) ^ A := by
  obtain ⟨C, hC, h⟩ := mellinKernel_nonstationary bounds A
  let B := 3 * max 1 (bounds 0)
  let T := 16 * Real.pi
  have hB : 0 < B := by dsimp only [B]; positivity
  have hT : 0 < T := by dsimp only [T]; positivity
  refine ⟨C + B * (1 + T) ^ A, by positivity, ?_⟩
  intro ψ t hψ
  have hEq : (∫ y in Set.Icc (1 / 2 : ℝ) 2, (ψ y / (y : ℂ)) * mellinBoxPhase t y) =
      mellinKernel ψ 0 (-t) := by
    rw [mellinKernel_eq_log_integral hψ]
    apply setIntegral_congr_fun measurableSet_Icc
    intro y _hy
    have he : -(Real.log y * -t) = t * Real.log y := by ring
    dsimp only
    rw [show e (0 * y) = 1 by simp [e], mul_one]
    unfold mellinBoxPhase
    rw [he]
  rw [hEq]
  by_cases ht : T ≤ |t|
  · refine (h ψ 0 (-t) hψ (by simpa [T] using ht)).trans ?_
    rw [abs_neg]
    exact div_le_div_of_nonneg_right (le_add_of_nonneg_right (mul_nonneg hB.le (by positivity))) (by positivity)
  · refine (mellinKernel_norm_le_box hψ 0 (-t)).trans ?_
    apply (le_div_iff₀ (by positivity)).mpr
    have hPow : (1 + |t|) ^ A ≤ (1 + T) ^ A :=
      pow_le_pow_left₀ (by positivity) (add_le_add le_rfl (le_of_not_ge ht)) _
    exact (mul_le_mul_of_nonneg_left hPow hB.le).trans (le_add_of_nonneg_left hC.le)

/-- A uniform square-root bound for the remaining coordinates and rapid decay for one
continuous coordinate give a decaying mixed Fourier reference. The full-height bound
is only needed in the Mellin tail. -/
theorem fullMellinBox_decay_of_continuous_factor (bounds : ℕ → ℝ) (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (ψ U V : ℝ → ℂ) (B M D T : ℝ),
      SmoothBoxWeight bounds ψ → Measurable U → Measurable V →
      0 ≤ B → 0 ≤ M → 0 ≤ D → 0 < T →
      (∀ t ∈ Set.Icc (-T) T, ‖U t‖ ≤ B) →
      (∀ t, ‖U t‖ ≤ M) →
      (∀ t, ‖V t‖ ≤ D / (1 + |t|) ^ (A + 3)) →
      ∀ v : ℝ, ‖fullMellinBox ψ (U * V) v‖ ≤
        C * D * (B + M / T ^ A) / (1 + |v|) := by
  obtain ⟨C, hC, hBox⟩ := fullMellinBox_decay_of_moment bounds
  let g (t : ℝ) := (1 + t ^ 2)⁻¹
  have hg : Integrable g := integrable_inv_one_add_sq
  have hg₀ : 0 ≤ ∫ t, g t := integral_nonneg (fun t => by dsimp only [g]; positivity)
  refine ⟨C * (1 + ∫ t, g t), by positivity, ?_⟩
  intro ψ U V B M D T hψ hU hV hB hM hD hT hNear hAll hDec v
  let R := D * (B + M / T ^ A)
  have hR : 0 ≤ R := by dsimp only [R]; positivity
  let F := U * V
  have hF : Measurable F := hU.mul hV
  have hP (t : ℝ) : (1 + |t|) * ‖F t‖ ≤ R * g t := by
    have hPos : 0 < 1 + |t| := by positivity
    have hSq : 1 + t ^ 2 ≤ (1 + |t|) ^ 2 := by nlinarith only [abs_nonneg t, sq_abs t]
    have hProd (L : ℝ) (hL : 0 ≤ L) (hU' : ‖U t‖ ≤ L) :
        (1 + |t|) * ‖F t‖ ≤ L * D / (1 + |t|) ^ (A + 2) := by
      dsimp only [F, Pi.mul_apply]
      rw [norm_mul]
      calc
        _ ≤ (1 + |t|) * (L * (D / (1 + |t|) ^ (A + 3))) :=
          mul_le_mul_of_nonneg_left (mul_le_mul hU' (hDec t) (norm_nonneg _) hL) hPos.le
        _ = _ := by rw [show A + 3 = (A + 2) + 1 by omega, pow_succ]; field_simp
    by_cases ht : |t| ≤ T
    · have hDen : 1 + t ^ 2 ≤ (1 + |t|) ^ (A + 2) :=
        hSq.trans (pow_le_pow_right₀ (by linarith only [abs_nonneg t]) (by omega))
      calc
        _ ≤ B * D / (1 + |t|) ^ (A + 2) := hProd B hB (hNear t (abs_le.mp ht))
        _ ≤ B * D / (1 + t ^ 2) := div_le_div_of_nonneg_left (by positivity) (by positivity) hDen
        _ ≤ _ := by
          dsimp only [R, g]
          rw [div_eq_mul_inv]
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          have hN : 0 ≤ M / T ^ A := by positivity
          nlinarith only [mul_nonneg hD hN]
    · have hPow : T ^ A ≤ (1 + |t|) ^ A :=
        pow_le_pow_left₀ hT.le ((le_of_not_ge ht).trans (by linarith only [] : |t| ≤ 1 + |t|)) _
      have hDen : T ^ A * (1 + t ^ 2) ≤ (1 + |t|) ^ (A + 2) := by
        rw [pow_add]
        exact mul_le_mul hPow hSq (by positivity) (by positivity)
      calc
        _ ≤ M * D / (1 + |t|) ^ (A + 2) := hProd M hM (hAll t)
        _ ≤ M * D / (T ^ A * (1 + t ^ 2)) := div_le_div_of_nonneg_left (by positivity) (by positivity) hDen
        _ = (D * (M / T ^ A)) * (1 + t ^ 2)⁻¹ := by
          rw [← div_div]
          simp only [div_eq_mul_inv]
          ring
        _ ≤ _ := by
          dsimp only [R, g]
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left hB) hD) (by positivity)
  have hMoment : Integrable (fun t : ℝ => (1 + |t|) * ‖F t‖) := by
    have hMeas : Measurable (fun t : ℝ => (1 + |t|) * ‖F t‖) :=
      (measurable_const.add measurable_abs).mul hF.norm
    refine (hg.const_mul R).mono' hMeas.aestronglyMeasurable (Eventually.of_forall fun t => ?_)
    rw [Real.norm_of_nonneg (by positivity)]
    exact hP t
  calc
    _ ≤ (C / (1 + |v|)) * (∫ t : ℝ, (1 + |t|) * ‖F t‖) := hBox ψ F hψ hF hMoment v
    _ ≤ (C / (1 + |v|)) * ∫ t : ℝ, R * g t :=
      mul_le_mul_of_nonneg_left (integral_mono hMoment (hg.const_mul R) hP) (by positivity)
    _ = C * (∫ t : ℝ, g t) * D * (B + M / T ^ A) / (1 + |v|) := by
      rw [integral_const_mul]
      dsimp only [R]
      ring
    _ ≤ _ := by
      apply div_le_div_of_nonneg_right _ (by positivity)
      exact mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left zero_le_one) hC.le) hD)
        (by positivity)

/-- For the principal character the mixed reference minus the all-continuous product
keeps precisely the terms with both a centered and a continuous coordinate. -/
theorem mixedBoxExpansion_sub_continuous {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (hs : s.Nonempty) (D C : ι → ℂ) :
    (∑ J ∈ s.powerset.erase ∅,
      (-1 : ℂ) ^ (J.card + 1) * (∏ i ∈ s \ J, D i) * ∏ i ∈ J, C i) - (∏ i ∈ s, C i) =
      ∑ J ∈ (s.powerset.erase ∅).erase s,
        (∏ i ∈ J, (D i - C i)) * ∏ i ∈ s \ J, C i := by
  have hEmpty : (∅ : Finset ι) ∈ s.powerset := Finset.mem_powerset.mpr (Finset.empty_subset _)
  have hMem : s ∈ s.powerset.erase ∅ := Finset.mem_erase.mpr ⟨hs.ne_empty, Finset.mem_powerset_self _⟩
  let a (J : Finset ι) := (-1 : ℂ) ^ J.card * (∏ i ∈ s \ J, D i) * ∏ i ∈ J, C i
  let b (J : Finset ι) := (∏ i ∈ J, (D i - C i)) * ∏ i ∈ s \ J, C i
  have hSign :
      (∑ J ∈ s.powerset.erase ∅, (-1 : ℂ) ^ (J.card + 1) * (∏ i ∈ s \ J, D i) * ∏ i ∈ J, C i) =
        -(∑ J ∈ s.powerset.erase ∅, a J) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro J _
    dsimp only [a]
    rw [pow_succ]
    ring
  have hSub : (∏ i ∈ s, (D i - C i)) = (∑ J ∈ s.powerset.erase ∅, a J) + ∏ i ∈ s, D i := by
    rw [show (∏ i ∈ s, (D i - C i)) = ∑ J ∈ s.powerset, a J from Finset.prod_sub D C s,
      ← Finset.sum_erase_add _ _ hEmpty]
    simp [a]
  have hAdd : (∏ i ∈ s, D i) =
      ((∑ J ∈ (s.powerset.erase ∅).erase s, b J) + ∏ i ∈ s, (D i - C i)) + ∏ i ∈ s, C i := by
    have h : (∏ i ∈ s, D i) = ∑ J ∈ s.powerset, b J := by
      simpa only [sub_add_cancel] using (Finset.prod_add (fun i => D i - C i) C s)
    rw [h, ← Finset.sum_erase_add _ _ hEmpty, ← Finset.sum_erase_add _ _ hMem]
    simp [b]
  rw [hSign]
  change -(∑ J ∈ s.powerset.erase ∅, a J) - (∏ i ∈ s, C i) = _
  linear_combination hAdd + hSub

/-- The all-continuous Fourier reference for the signed cube-root logarithm at modulus one. -/
def cubeRootLogContinuousReference {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    (β : ℝ) : ℂ :=
  ∑ k ∈ Finset.Icc 1 groupedMaxAtoms,
    ∫ t : Fin k → ℝ, (cubeRootLogTupleWeight x p t : ℂ) * e (β * ∏ i, t i)
      ∂Measure.pi (fun _ : Fin k => groupedContinuousCoordinate x (x.X ^ p.roughExponent))
/-- The continuous logarithmic reference is measurable in frequency. -/
theorem measurable_cubeRootLogContinuousReference {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) : Measurable (cubeRootLogContinuousReference x p) := by
  unfold cubeRootLogContinuousReference
  refine Finset.measurable_sum _ ?_
  intro k _hk
  let ν : Measure ℝ := groupedContinuousCoordinate x (x.X ^ p.roughExponent)
  have : SigmaFinite ν := by dsimp only [ν]; unfold groupedContinuousCoordinate; infer_instance
  let n (z : ℝ × (Fin k → ℝ)) := ∏ i, z.2 i
  have hn : Measurable n := Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).comp measurable_snd)
  have he : Continuous e := by unfold e; fun_prop
  have hw : Measurable (fun z : ℝ × (Fin k → ℝ) => (cubeRootLogTupleWeight x p z.2 : ℂ)) :=
    Complex.measurable_ofReal.comp ((measurable_cubeRootLogTupleWeight x p k).comp measurable_snd)
  exact (hw.mul (he.measurable.comp (measurable_fst.mul hn))).stronglyMeasurable.integral_prod_right'
    (ν := Measure.pi (fun _ : Fin k => ν)) |>.measurable

/-- A power saving at modulus one for the difference between the mixed and all-continuous
references transfers to every small modulus after multiplication by the principal Gauss factor. -/
theorem cubeRootLogReference_small_modulus_replacement {c : CubeRootCase} (hGRH : DirichletLZerosOnLine)
    (p : CubeRootParameters c) {δ : ℝ} (hδ : 0 < δ)
    (hUnit : ∃ B Y : ℝ, 0 < B ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X → ∀ β : ℝ, |β| ≤ 1 →
      ‖cubeRootLogReference x p 1 β - cubeRootLogContinuousReference x p β‖ ≤
        B * x.X ^ (1 - δ) / (1 + x.X * |β|)) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X → ∀ q : ℕ, 1 ≤ q →
      (q : ℝ) ≤ 2 * x.X → (q : ℝ) ≤ x.X ^ p.roughExponent → ∀ β : ℝ, |β| ≤ 1 →
      ‖cubeRootLogReference x p q β - gaussPrincipal q * cubeRootLogContinuousReference x p β‖ ≤
        C * x.X ^ (1 - δ / 2) / ((q : ℝ) * (1 + x.X * |β|)) := by
  obtain ⟨B, Y, hB, hY, hApprox⟩ := hUnit
  obtain ⟨D, Z, hD, _, hMangoldt⟩ := mangoldt_arcBounds hGRH (δ / 2) (half_pos hδ)
  refine ⟨D * B, max Y Z, mul_pos hD hB, hY.trans (le_max_left _ _), ?_⟩
  intro x hx q hq hqX hqR β hβ
  have hx₀ : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hBand : (0 : ℝ) ∈ arcBand x 1 := by norm_num [arcBand]
  have hM := ((hMangoldt x ((le_max_right Y Z).trans hx)) q 1 hq hqX le_rfl).1 0 hBand
  have hEq : mangoldtReference x q 0 = gaussPrincipal q * (x.X : ℂ) := by
    simp [mangoldtReference, laplaceZ, Complex.ofReal_inv, div_eq_mul_inv]
  rw [hEq, norm_mul, Complex.norm_of_nonneg hx₀.le] at hM
  have hGauss : ‖gaussPrincipal q‖ ≤ D * x.X ^ (δ / 2) / q := by
    apply le_of_mul_le_mul_right _ hx₀
    refine hM.trans_eq ?_
    rw [Real.rpow_add hx₀, Real.rpow_one]
    ring
  rw [cubeRootLogReference_eq_gaussPrincipal_mul x p hq hqR, ← mul_sub, norm_mul]
  calc
    _ ≤ (D * x.X ^ (δ / 2) / q) * (B * x.X ^ (1 - δ) / (1 + x.X * |β|)) :=
      mul_le_mul hGauss (hApprox x ((le_max_left Y Z).trans hx) β hβ) (norm_nonneg _) (by positivity)
    _ = _ := by
      have hExp : x.X ^ (δ / 2) * x.X ^ (1 - δ) = x.X ^ (1 - δ / 2) := by
        rw [← Real.rpow_add hx₀, show δ / 2 + (1 - δ) = 1 - δ / 2 by ring]
      rw [div_mul_div_comm, mul_mul_mul_comm, hExp]

/-- A smooth multiplicative box cut obtained from the difference of adjacent cutoffs. -/
def smoothDyadicBox (u : ℝ) : ℂ :=
  (Real.smoothTransition (2 * u - 1) - Real.smoothTransition (u - 1) : ℝ)
/-- The smooth dyadic cutoff vanishes outside the interval from one half to two. -/
private theorem smoothDyadicBox_outside (u : ℝ) (hu : u ∉ Set.Icc (1 / 2 : ℝ) 2) :
    smoothDyadicBox u = 0 := by
  unfold smoothDyadicBox
  by_cases h : u < 1 / 2
  · rw [Real.smoothTransition.zero_of_nonpos (by linarith only [h] : 2 * u - 1 ≤ 0),
      Real.smoothTransition.zero_of_nonpos (by linarith only [h] : u - 1 ≤ 0)]
    simp
  · have hU : 2 < u := lt_of_not_ge (fun hU => hu ⟨le_of_not_gt h, hU⟩)
    rw [Real.smoothTransition.one_of_one_le (by linarith only [hU] : 1 ≤ 2 * u - 1),
      Real.smoothTransition.one_of_one_le (by linarith only [hU] : 1 ≤ u - 1)]
    simp
/-- All derivatives of the smooth dyadic cutoff admit uniform bounds on its support. -/
theorem smoothDyadicBox_has_bounds : ∃ bounds : ℕ → ℝ, SmoothBoxWeight bounds smoothDyadicBox := by
  have hDiff : ContDiff ℝ ((⊤ : ENat) : WithTop ENat) smoothDyadicBox := by
    have h : ContDiff ℝ ((⊤ : ENat) : WithTop ENat) (fun u : ℝ =>
        Real.smoothTransition (2 * u - 1) - Real.smoothTransition (u - 1)) := by fun_prop
    exact Complex.ofRealCLM.contDiff.comp h
  have hBound (j : ℕ) : ∃ C : ℝ, ∀ u ∈ Set.Icc (1 / 2 : ℝ) 2, ‖iteratedDeriv j smoothDyadicBox u‖ ≤ C :=
    isCompact_Icc.exists_bound_of_continuousOn (hDiff.continuous_iteratedDeriv j (by simp)).continuousOn
  choose C hC using hBound
  refine ⟨fun j => max 0 (C j), hDiff, smoothDyadicBox_outside, ?_⟩
  intro j u
  by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
  · exact (hC j u hu).trans (le_max_right _ _)
  · have hEq : smoothDyadicBox =ᶠ[𝓝 u] (0 : ℝ → ℂ) := by
      filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hu] with v hv
      exact smoothDyadicBox_outside v hv
    rw [hEq.iteratedDeriv_eq j, iteratedDeriv_const_zero, norm_zero]
    exact le_max_left _ _
/-- A finite sum of dyadic cutoffs telescopes to the difference of the two endpoint transitions. -/
private theorem smoothDyadicBox_sum_eq (u : ℝ) (K : ℕ) :
    (∑ j ∈ Finset.range (K + 1), smoothDyadicBox (u / (2 : ℝ) ^ j)) =
      (Real.smoothTransition (2 * u - 1) - Real.smoothTransition (u / (2 : ℝ) ^ K - 1) : ℝ) := by
  induction K with
  | zero => simp [smoothDyadicBox]
  | succ K ih =>
    rw [Finset.sum_range_succ, ih]
    have hEq : 2 * (u / (2 : ℝ) ^ K.succ) = u / (2 : ℝ) ^ K := by
      rw [pow_succ]
      have h : (2 : ℝ) ^ K ≠ 0 := pow_ne_zero _ (by norm_num)
      field_simp
    rw [smoothDyadicBox, hEq]
    push_cast
    ring

/-- The dyadic boxes cover the entire positive support interval exactly. -/
theorem smoothDyadicBox_partition (u : ℝ) (K : ℕ) (hlo : 1 ≤ u) (hhi : u ≤ (2 : ℝ) ^ K) :
    (∑ j ∈ Finset.range (K + 1), smoothDyadicBox (u / (2 : ℝ) ^ j)) = 1 := by
  rw [smoothDyadicBox_sum_eq, Real.smoothTransition.one_of_one_le (by linarith only [hlo] : 1 ≤ 2 * u - 1)]
  have h : u / (2 : ℝ) ^ K ≤ 1 := (div_le_one (by positivity)).mpr hhi
  rw [Real.smoothTransition.zero_of_nonpos (by linarith only [h] : u / (2 : ℝ) ^ K - 1 ≤ 0)]
  simp
/-- The dyadic product windows sum to one on the admissible tuple products. -/
theorem smoothDyadicBox_product_partition {k : ℕ} (u : Fin k → ℝ) (K : ℕ)
    (hU : ∀ i, 1 ≤ u i ∧ u i ≤ (2 : ℝ) ^ K) :
    (∑ j ∈ Fintype.piFinset (fun _ : Fin k => Finset.range (K + 1)),
      ∏ i, smoothDyadicBox (u i / (2 : ℝ) ^ j i)) = 1 := by
  calc
    _ = ∏ i : Fin k, ∑ j ∈ Finset.range (K + 1), smoothDyadicBox (u i / (2 : ℝ) ^ j) :=
      Finset.sum_prod_piFinset _ (fun i : Fin k => fun j : ℕ => smoothDyadicBox (u i / (2 : ℝ) ^ j))
    _ = 1 := Finset.prod_eq_one fun i _ => smoothDyadicBox_partition _ _ (hU i).1 (hU i).2

/-- Integrate the product of coordinate weights against the radial weight and phase of their product. -/
def productBoxIntegral {k : ℕ} (ν : Fin k → Measure ℝ) (w : Fin k → ℝ → ℂ)
    (ψ : ℝ → ℂ) (v : ℝ) : ℂ :=
  ∫ y : Fin k → ℝ, (∏ i, w i (y i)) * ψ (∏ i, y i) * e (v * ∏ i, y i) ∂Measure.pi ν
/-- The one-coordinate Mellin transform of a weight with respect to the specified measure. -/
def mellinBoxCoordinate (ν : Measure ℝ) (w : ℝ → ℂ) (t : ℝ) : ℂ :=
  ∫ y : ℝ, w y * mellinBoxPhase t y ∂ν
/-- The one-coordinate Mellin transform is measurable in height. -/
private theorem measurable_mellinBoxCoordinate (ν : Measure ℝ) [SigmaFinite ν] {w : ℝ → ℂ}
    (hw : Measurable w) : Measurable (mellinBoxCoordinate ν w) := by
  have hlog : Measurable (fun p : ℝ × ℝ => Real.log p.2) := Real.measurable_log.comp measurable_snd
  have hφ : Measurable (fun p : ℝ × ℝ => mellinBoxPhase p.1 p.2) :=
    Complex.continuous_exp.measurable.comp
      ((Complex.measurable_ofReal.comp (measurable_fst.mul hlog)).mul_const _)
  exact ((hw.comp measurable_snd).mul hφ).stronglyMeasurable.integral_prod_right' |>.measurable
/-- The integral of the absolute weight bounds the Mellin transform uniformly in height. -/
private theorem norm_mellinBoxCoordinate_le (ν : Measure ℝ) (w : ℝ → ℂ) (t : ℝ) :
    ‖mellinBoxCoordinate ν w t‖ ≤ ∫ y : ℝ, ‖w y‖ ∂ν := by
  exact (norm_integral_le_integral_norm _).trans_eq (by simp only [norm_mul, norm_mellinBoxPhase, mul_one])

/-- For a separated ordinary-prime box the difference between the hybrid and continuous
references is the sum over proper nonempty sets of centered coordinates. -/
theorem productBox_mixedReference_sub_continuous_eq {bounds : ℕ → ℝ} {ψ : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) {k : ℕ} (hk : 0 < k)
    (νD νC : Fin k → Measure ℝ) [∀ i, SigmaFinite (νD i)] [∀ i, SigmaFinite (νC i)]
    (w : Fin k → ℝ → ℂ) (hW : ∀ i, Measurable (w i))
    (hD : ∀ i, Integrable (w i) (νD i)) (hC : ∀ i, Integrable (w i) (νC i))
    (hPosD : ∀ i, ∀ᵐ y ∂νD i, 0 < y) (hPosC : ∀ i, ∀ᵐ y ∂νC i, 0 < y) (v : ℝ) :
    (∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅, (-1 : ℂ) ^ (J.card + 1) *
      productBoxIntegral (fun i => if i ∈ J then νC i else νD i) w ψ v) -
        productBoxIntegral νC w ψ v =
      (1 / (2 * (Real.pi : ℂ))) *
        ∑ J ∈ (((Finset.univ : Finset (Fin k)).powerset.erase ∅).erase Finset.univ),
          fullMellinBox ψ (fun t => ∏ i,
            if i ∈ J then mellinBoxCoordinate (νD i) (w i) t - mellinBoxCoordinate (νC i) (w i) t
            else mellinBoxCoordinate (νC i) (w i) t) v := by
  let S : Finset (Fin k) := Finset.univ
  let J₁ := S.powerset.erase ∅
  let J₂ := J₁.erase S
  let K := mellinKernel ψ v
  let c : ℂ := 1 / (2 * (Real.pi : ℂ))
  let D (i : Fin k) := mellinBoxCoordinate (νD i) (w i)
  let C (i : Fin k) := mellinBoxCoordinate (νC i) (w i)
  let Sel (J : Finset (Fin k)) (i : Fin k) : Measure ℝ := if i ∈ J then νC i else νD i
  let d (J : Finset (Fin k)) (t : ℝ) := ∏ i, if i ∈ J then C i t else D i t
  let e₁ (J : Finset (Fin k)) (t : ℝ) := ∏ i, if i ∈ J then D i t - C i t else C i t
  have hPhase (J : Finset (Fin k)) (t : ℝ) :
      (∏ i, ∫ y : ℝ, (w i y) * mellinBoxPhase t y ∂Sel J i) = d J t := by
    apply Finset.prod_congr rfl
    intro i _
    by_cases hi : i ∈ J <;> simp [Sel, D, C, mellinBoxCoordinate, hi]
  have hBox (J : Finset (Fin k)) : productBoxIntegral (Sel J) w ψ v =
      c * fullMellinBox ψ (d J) v := by
    let _ (i : Fin k) : SigmaFinite (Sel J i) := by dsimp only [Sel]; split_ifs <;> infer_instance
    have hInt (i : Fin k) : Integrable (w i) (Sel J i) := by
      by_cases hi : i ∈ J
      · simpa only [Sel, hi, ite_true] using hC i
      · simpa only [Sel, hi, ite_false] using hD i
    have hPos (i : Fin k) : ∀ᵐ y ∂Sel J i, 0 < y := by
      by_cases hi : i ∈ J
      · simpa only [Sel, hi, ite_true] using hPosC i
      · simpa only [Sel, hi, ite_false] using hPosD i
    exact (productBox_integral_eq_fullMellinBox hψ (Sel J) w hW hInt hPos v).trans
      (congrArg (fun f => c * fullMellinBox ψ f v) (funext (hPhase J)))
  have hBoxC : productBoxIntegral νC w ψ v = c * fullMellinBox ψ (d S) v := by
    have hSel : Sel S = νC := by funext i; simp [Sel, S]
    simpa only [hSel] using hBox S
  have hSplit (J : Finset (Fin k)) (f g : Fin k → ℂ) :
      (∏ i, if i ∈ J then f i else g i) = (∏ i ∈ J, f i) * ∏ i ∈ S \ J, g i := by
    have hf : (S.filter fun i => i ∈ J) = J := by ext i; simp [S]
    have hg : (S.filter fun i => i ∉ J) = S \ J := by ext i; simp [S]
    change (∏ i ∈ S, if i ∈ J then f i else g i) = _
    rw [Finset.prod_ite, hf, hg]
  have hAlgebra (t : ℝ) :
      (∑ J ∈ J₁, (-1 : ℂ) ^ (J.card + 1) * d J t) - d S t = ∑ J ∈ J₂, e₁ J t := by
    have hS : S.Nonempty := ⟨⟨0, hk⟩, Finset.mem_univ _⟩
    simp_rw [d, e₁, hSplit]
    have h := mixedBoxExpansion_sub_continuous S hS (fun i => D i t) (fun i => C i t)
    simpa [J₁, J₂, S, mul_comm, mul_left_comm, mul_assoc] using h
  have hK : Integrable K := mellinKernel_integrable_box hψ v
  have hKMeas : Measurable K := by
    have hp : Measurable (fun t : ℝ => (v, t)) := measurable_const.prodMk measurable_id
    simpa only [K, Function.comp_def] using (measurable_mellinKernel_box hψ).comp hp
  let B (i : Fin k) := (∫ y : ℝ, ‖w i y‖ ∂νD i) + (∫ y : ℝ, ‖w i y‖ ∂νC i)
  have hB (i : Fin k) : 0 ≤ B i := add_nonneg (integral_nonneg fun _ => norm_nonneg _)
    (integral_nonneg fun _ => norm_nonneg _)
  have hdD (i : Fin k) (t : ℝ) : ‖D i t‖ ≤ B i :=
    (norm_mellinBoxCoordinate_le (νD i) (w i) t).trans
      (le_add_of_nonneg_right (integral_nonneg fun _ => norm_nonneg _))
  have hdC (i : Fin k) (t : ℝ) : ‖C i t‖ ≤ B i :=
    (norm_mellinBoxCoordinate_le (νC i) (w i) t).trans
      (le_add_of_nonneg_left (integral_nonneg fun _ => norm_nonneg _))
  have hdE (i : Fin k) (t : ℝ) : ‖D i t - C i t‖ ≤ B i :=
    (norm_sub_le _ _).trans (add_le_add (norm_mellinBoxCoordinate_le (νD i) (w i) t)
      (norm_mellinBoxCoordinate_le (νC i) (w i) t))
  have hMeasD (i : Fin k) : Measurable (D i) := measurable_mellinBoxCoordinate _ (hW i)
  have hMeasC (i : Fin k) : Measurable (C i) := measurable_mellinBoxCoordinate _ (hW i)
  have hInt {g : Fin k → ℝ → ℂ} (hm : ∀ i, Measurable (g i))
      (hbd : ∀ i t, ‖g i t‖ ≤ B i) : Integrable (fun t => (∏ i, g i t) * K t) := by
    have hM : Measurable (fun t => (∏ i, g i t) * K t) :=
      (Finset.measurable_fun_prod _ fun i _ => hm i).mul hKMeas
    refine (hK.norm.const_mul (∏ i, B i)).mono' hM.aestronglyMeasurable (Eventually.of_forall fun t => ?_)
    rw [norm_mul, norm_prod]
    exact mul_le_mul_of_nonneg_right (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i _ => hbd i t))
      (norm_nonneg _)
  have hId (J : Finset (Fin k)) : Integrable (fun t => d J t * K t) := by
    apply hInt (g := fun i t => if i ∈ J then C i t else D i t)
    · intro i
      by_cases hi : i ∈ J <;> simp [hi, hMeasD, hMeasC]
    · intro i t
      by_cases hi : i ∈ J <;> simp [hi, hdD, hdC]
  have hIe (J : Finset (Fin k)) : Integrable (fun t => e₁ J t * K t) := by
    apply hInt (g := fun i t => if i ∈ J then D i t - C i t else C i t)
    · intro i
      by_cases hi : i ∈ J
      · simp only [hi, ite_true]
        change Measurable (D i - C i)
        exact (hMeasD i).sub (hMeasC i)
      · simpa only [hi, ite_false] using hMeasC i
    · intro i t
      by_cases hi : i ∈ J <;> simp [hi, hdE, hdC]
  have hSigned (J : Finset (Fin k)) :
      Integrable (fun t => (-1 : ℂ) ^ (J.card + 1) * (d J t * K t)) :=
    (hId J).const_mul _
  change (∑ J ∈ J₁, (-1 : ℂ) ^ (J.card + 1) * productBoxIntegral (Sel J) w ψ v) -
    productBoxIntegral νC w ψ v = c * ∑ J ∈ J₂, fullMellinBox ψ (e₁ J) v
  simp_rw [hBox, hBoxC, mul_left_comm _ c]
  rw [← Finset.mul_sum, ← mul_sub]
  apply congrArg (c * ·)
  unfold fullMellinBox
  simp_rw [← integral_const_mul]
  rw [← integral_finsetSum J₁ (fun J _ => hSigned J),
    ← integral_finsetSum J₂ (fun J _ => hIe J),
    ← integral_sub (integrable_finsetSum J₁ (fun J _ => hSigned J)) (hId S)]
  apply integral_congr_ae
  exact Eventually.of_forall fun t => by
    simp_rw [← mul_assoc, ← Finset.sum_mul, ← sub_mul, hAlgebra t]

/-- All derivatives of the smooth transition admit global bounds depending only on their order. -/
private theorem smoothTransition_has_derivative_bounds :
    ∃ B : ℕ → ℝ, (∀ j, 1 ≤ B j) ∧
      ∀ j u, |iteratedDeriv j Real.smoothTransition u| ≤ B j := by
  have hSmooth : ContDiff ℝ ((⊤ : ENat) : WithTop ENat) Real.smoothTransition :=
    Real.smoothTransition.contDiff (n := ⊤)
  have h (j : ℕ) : ∃ C : ℝ, ∀ u ∈ Set.Icc (0 : ℝ) 1, ‖iteratedDeriv j Real.smoothTransition u‖ ≤ C :=
    isCompact_Icc.exists_bound_of_continuousOn
      (hSmooth.continuous_iteratedDeriv j (by simp)).continuousOn
  choose C hC using h
  refine ⟨fun j => max 1 (C j), fun j => le_max_left _ _, ?_⟩
  intro j u
  by_cases hu : u ∈ Set.Icc (0 : ℝ) 1
  · exact (by simpa only [Real.norm_eq_abs] using hC j u hu :
      |iteratedDeriv j Real.smoothTransition u| ≤ C j).trans (le_max_right _ _)
  by_cases hn : u < 0
  · have hEq : Real.smoothTransition =ᶠ[𝓝 u] (0 : ℝ → ℝ) := by
      filter_upwards [isOpen_Iio.mem_nhds hn] with v hv
      exact Real.smoothTransition.zero_of_nonpos (mem_Iio.mp hv).le
    rw [hEq.iteratedDeriv_eq j, iteratedDeriv_const_zero, abs_zero]
    exact zero_le_one.trans (le_max_left _ _)
  · have hp : 1 < u := lt_of_not_ge fun hu₁ => hu ⟨le_of_not_gt hn, hu₁⟩
    have hEq : Real.smoothTransition =ᶠ[𝓝 u] (1 : ℝ → ℝ) := by
      filter_upwards [isOpen_Ioi.mem_nhds hp] with v hv
      exact Real.smoothTransition.one_of_one_le (mem_Ioi.mp hv).le
    rw [hEq.iteratedDeriv_eq j]
    cases j
    · simp only [iteratedDeriv_zero, Pi.one_apply, abs_one]
      exact le_max_left _ _
    · change |iteratedDeriv (_ + 1) (fun _ : ℝ => (1 : ℝ)) u| ≤ _
      rw [iteratedDeriv_const]
      simp
/-- Uniformly bounded affine parameters give uniform bounds for each derivative of the rescaled transition. -/
private theorem smoothTransition_affine_derivative_bounds :
    ∃ B : ℕ → ℝ, (∀ j, 0 ≤ B j) ∧
      ∀ (ρ : ℝ), 0 ≤ ρ → ∀ j u, u ∈ Set.Icc (1 / 2 : ℝ) 2 →
        ‖iteratedDeriv j (fun y : ℝ => (Real.smoothTransition (ρ * y - 1) : ℂ)) u‖ ≤ B j := by
  obtain ⟨B, hB, h⟩ := smoothTransition_has_derivative_bounds
  refine ⟨fun j => (4 : ℝ) ^ j * B j, fun j => by have := hB j; positivity, ?_⟩
  intro ρ hρ j u hu
  let f (v : ℝ) := Real.smoothTransition (v - 1)
  have hSmooth : ContDiff ℝ ((⊤ : ENat) : WithTop ENat) Real.smoothTransition :=
    Real.smoothTransition.contDiff (n := ⊤)
  have hf : ContDiff ℝ j f := (hSmooth.of_le (by simp)).comp
    (by fun_prop : ContDiff ℝ j (fun v : ℝ => v - 1))
  have hC (v : ℝ) : ‖iteratedDeriv j (fun y : ℝ => (Real.smoothTransition (ρ * y - 1) : ℂ)) v‖ =
      |ρ ^ j * iteratedDeriv j Real.smoothTransition (ρ * v - 1)| := by
    have hCast : iteratedDeriv j (fun y : ℝ => (Real.smoothTransition (ρ * y - 1) : ℂ)) v =
        ((iteratedDeriv j (fun y => f (ρ * y)) v : ℝ) : ℂ) := by
      change iteratedFDeriv ℝ j (Complex.ofRealCLM ∘ fun y => f (ρ * y)) v (fun _ => 1) = _
      have hd : ContDiffAt ℝ j (fun y => f (ρ * y)) v := hf.contDiffAt.comp v (by fun_prop)
      rw [Complex.ofRealCLM.iteratedFDeriv_comp_left hd le_rfl]
      rfl
    rw [hCast, Complex.norm_real, Real.norm_eq_abs, iteratedDeriv_comp_const_mul hf ρ]
    dsimp only [f]
    rw [iteratedDeriv_comp_sub_const]
  by_cases hρ₄ : ρ ≤ 4
  · rw [hC, abs_mul, abs_of_nonneg (pow_nonneg hρ _)]
    exact mul_le_mul (pow_le_pow_left₀ hρ hρ₄ j) (h j _) (abs_nonneg _) (by positivity)
  · have hρ' : 4 < ρ := lt_of_not_ge hρ₄
    have hp : 1 < ρ * u - 1 := by
      have hu₁ : 1 / 2 ≤ u := hu.1
      have hmul := mul_le_mul_of_nonneg_left hu₁ hρ
      linarith only [hmul, hρ']
    have hc : Continuous (fun v : ℝ => ρ * v - 1) := by fun_prop
    have hPos : ∀ᶠ v in 𝓝 u, 1 < ρ * v - 1 := continuousAt_const.eventually_lt hc.continuousAt hp
    have hEq : (fun y : ℝ => (Real.smoothTransition (ρ * y - 1) : ℂ)) =ᶠ[𝓝 u] (1 : ℝ → ℂ) := by
      filter_upwards [hPos] with v hv
      simp only [Real.smoothTransition.one_of_one_le hv.le, Complex.ofReal_one, Pi.one_apply]
    rw [hEq.iteratedDeriv_eq j]
    cases j with
    | zero =>
      simp only [iteratedDeriv_zero, Pi.one_apply, norm_one, pow_zero, one_mul]
      exact hB 0
    | succ j =>
      change ‖iteratedDeriv (_ + 1) (fun _ : ℝ => (1 : ℂ)) u‖ ≤ _
      rw [iteratedDeriv_const]
      have := hB (j + 1)
      simp only [Nat.succ_ne_zero, ite_false, norm_zero]
      positivity

/-- A normalized smooth box remains smooth with uniform derivative bounds upon multiplying by
the ordinary rough-prime cutoff, even when the scale-to-cutoff ratio is large. -/
theorem smoothBoxWeight_mul_affine_cutoff (bounds : ℕ → ℝ) :
    ∃ B : ℕ → ℝ, ∀ (ψ : ℝ → ℂ) (ρ : ℝ), SmoothBoxWeight bounds ψ → 0 ≤ ρ →
      SmoothBoxWeight B (fun y => ψ y * (Real.smoothTransition (ρ * y - 1) : ℂ)) := by
  obtain ⟨C, hC, hCut⟩ := smoothTransition_affine_derivative_bounds
  let B (j : ℕ) := ∑ i ∈ Finset.range (j + 1),
    (j.choose i : ℝ) * max 0 (bounds i) * C (j - i)
  have hB (j : ℕ) : 0 ≤ B j := Finset.sum_nonneg fun i _ => by
    have := hC (j - i)
    positivity
  refine ⟨B, fun ψ ρ hψ hρ => ?_⟩
  let f (y : ℝ) := (Real.smoothTransition (ρ * y - 1) : ℂ)
  have hf : ContDiff ℝ ((⊤ : ENat) : WithTop ENat) f := by
    apply Complex.ofRealCLM.contDiff.comp
    exact (Real.smoothTransition.contDiff (n := ⊤)).comp (by fun_prop)
  have hO (u : ℝ) (hu : u ∉ Set.Icc (1 / 2 : ℝ) 2) : ψ u * f u = 0 := by
    rw [hψ.2.1 u hu, zero_mul]
  refine ⟨hψ.1.mul hf, hO, fun j u => ?_⟩
  change ‖iteratedDeriv j (ψ * f) u‖ ≤ B j
  by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
  · rw [iteratedDeriv_mul ((hψ.1.of_le (by simp)).contDiffAt) ((hf.of_le (by simp)).contDiffAt)]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi => ?_)
    simp only [norm_mul, Complex.norm_natCast]
    exact mul_le_mul (mul_le_mul_of_nonneg_left ((hψ.2.2 i u).trans (le_max_right _ _)) (Nat.cast_nonneg _))
      (hCut ρ hρ (j - i) u hu) (norm_nonneg _) (by positivity)
  · have hZ : ψ * f =ᶠ[𝓝 u] (0 : ℝ → ℂ) := by
      filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hu] with y hy
      exact hO y hy
    rw [hZ.iteratedDeriv_eq j, iteratedDeriv_const_zero, norm_zero]
    exact hB j


/-- The normalized continuous prime weight is w(u)u/log(Yu), integrated against du/u on the dyadic interval. -/
def normalizedPrimeContinuousWeight (Y : ℝ) (w : ℝ → ℂ) (u : ℝ) : ℂ :=
  w u * (u : ℂ) * (Real.log (Y * u) : ℂ)⁻¹
/-- Identify a positive real coordinate to an imaginary complex power with its Mellin phase. -/
private theorem cpow_eq_mellinBoxPhase {u : ℝ} (hu : 0 < u) (t : ℝ) :
    (u : ℂ) ^ ((t : ℂ) * Complex.I) = mellinBoxPhase t u := by
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hu.ne'), ← Complex.ofReal_log hu.le]
  unfold mellinBoxPhase
  congr 1
  push_cast
  ring

/-- The ordinary unweighted coordinate separates into the discrete prime twist and, for the
principal character, the continuous box on the normalized interval. -/
theorem centeredPrimeTwist_eq_normalizedMellin {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {Y : ℝ} (hY : 4 ≤ Y) (t : ℝ) (w : ℝ → ℂ) :
    centeredPrimeTwist χ Y t w false =
      (∑ p ∈ (Finset.Icc 2 ⌊2 * Y⌋₊).filter Nat.Prime, w (p / Y) * χ (p : ZMod q) *
        mellinBoxPhase t (p / Y)) -
      (if χ = 1 then
        (Y : ℂ) * ∫ u in Set.Icc (1 / 2 : ℝ) 2,
          (normalizedPrimeContinuousWeight Y w u / (u : ℂ)) * mellinBoxPhase t u
       else 0) := by
  have hY₀ : 0 < Y := (by norm_num : (0 : ℝ) < 4).trans_le hY
  have hMin : max 2 (Y / 2) = Y / 2 := max_eq_right (by linarith only [hY])
  unfold centeredPrimeTwist
  simp only [Bool.false_eq_true, ite_false, mul_one, hMin]
  apply congrArg₂ (· - ·)
  · apply Finset.sum_congr rfl
    intro n hn
    have hn₂ := (Finset.mem_Icc.mp (Finset.mem_filter.mp hn).1).1
    have hn₀ : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
    rw [cpow_eq_mellinBoxPhase (div_pos hn₀ hY₀)]
  · by_cases hχ : χ = 1
    · simp only [hχ, ite_true]
      let J := Set.Icc (1 / 2 : ℝ) 2
      let JY := Set.Icc (Y / 2) (2 * Y)
      let L (u : ℝ) := (normalizedPrimeContinuousWeight Y w u / (u : ℂ)) * mellinBoxPhase t u
      let G := J.indicator L
      have hMem (y : ℝ) : y / Y ∈ J ↔ y ∈ JY := by
        change (1 / 2 ≤ y / Y ∧ y / Y ≤ 2) ↔ Y / 2 ≤ y ∧ y ≤ 2 * Y
        rw [le_div_iff₀ hY₀, div_le_iff₀ hY₀, show (1 / 2 : ℝ) * Y = Y / 2 by ring]
      have hInt : (∫ y in JY, w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
            (Real.log y : ℂ)⁻¹) = ∫ y : ℝ, G (y / Y) := by
        calc
          _ = ∫ y in JY, G (y / Y) := by
            apply setIntegral_congr_fun measurableSet_Icc
            intro y hy
            have hu : y / Y ∈ J := (hMem y).mpr hy
            have hPos : 0 < y / Y := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hu.1
            have hYC : (((y / Y : ℝ) : ℂ)) ≠ 0 := Complex.ofReal_ne_zero.mpr hPos.ne'
            have he : Y * (y / Y) = y := by field_simp [hY₀.ne']
            dsimp only [G]
            rw [Set.indicator_of_mem hu, cpow_eq_mellinBoxPhase hPos]
            dsimp only [L, normalizedPrimeContinuousWeight]
            rw [he]
            field_simp [hYC]
          _ = _ := by
            apply setIntegral_eq_integral_of_forall_compl_eq_zero
            intro y hy
            exact Set.indicator_of_notMem (fun hu => hy ((hMem y).mp hu)) L
      change (∫ y in JY, w (y / Y) * ((y / Y : ℝ) : ℂ) ^ ((t : ℂ) * Complex.I) *
          (Real.log y : ℂ)⁻¹) = (Y : ℂ) * ∫ u in J, L u
      rw [hInt, Measure.integral_comp_div, abs_of_pos hY₀, Complex.real_smul]
      dsimp only [G]
      rw [integral_indicator measurableSet_Icc]
    · simp [hχ]

/-- Fourier inversion separates a smooth function of one log-subproduct into
coordinate Mellin phases. The shift and scale are real parameters. -/
theorem logBlockWeight_fourier_separation {k : ℕ} {g : ℝ → ℂ}
    (hg : Continuous g) (hI : Integrable g) (hG : Integrable (𝓕 g))
    (J : Finset (Fin k)) (slope shift : ℝ) (y : Fin k → ℝ) :
    g (shift + slope * ∑ i ∈ J, Real.log (y i)) =
      ∫ s : ℝ, (𝓕 g) s * e (s * shift) *
        ∏ i ∈ J, mellinBoxPhase (2 * Real.pi * (s * slope)) (y i) := by
  rw [← hI.fourierInv_fourier_eq hG hg.continuousAt, Real.fourierInv_eq']
  apply integral_congr_ae
  exact Eventually.of_forall fun s => by
    dsimp only
    rw [smul_eq_mul, e, Real.inner_apply]
    simp only [mellinBoxPhase, ← Complex.exp_sum]
    conv_lhs => rw [mul_comm]
    conv_rhs => rw [mul_assoc, ← Complex.exp_add]
    have hArg :
        ((2 * Real.pi * (s * (shift + slope * ∑ i ∈ J, Real.log (y i))) : ℝ) : ℂ) * Complex.I =
          2 * (Real.pi : ℂ) * Complex.I * ((s * shift : ℝ) : ℂ) +
            ∑ i ∈ J, ((2 * Real.pi * (s * slope) * Real.log (y i) : ℝ) : ℂ) * Complex.I := by
      push_cast
      simp_rw [← Finset.sum_mul, ← Finset.mul_sum]
      ring
    rw [hArg]

/-- Separate one logarithmic block of a product-box weight by Fourier inversion before
applying the ordinary Mellin estimates. -/
theorem productBox_logBlock_fourier_separation {k : ℕ} (ν : Fin k → Measure ℝ)
    [∀ i, SigmaFinite (ν i)] (w : Fin k → ℝ → ℂ)
    (hw : ∀ i, Measurable (w i)) (hW : ∀ i, Integrable (w i) (ν i))
    {bounds : ℕ → ℝ} {ψ g : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) (hg : Continuous g)
    (hI : Integrable g) (hG : Integrable (𝓕 g))
    (J : Finset (Fin k)) (slope shift v : ℝ) :
    (∫ y : Fin k → ℝ, (∏ i, w i (y i)) * ψ (∏ i, y i) * e (v * ∏ i, y i) *
      g (shift + slope * ∑ i ∈ J, Real.log (y i)) ∂Measure.pi ν) =
      ∫ s : ℝ, (𝓕 g) s * e (s * shift) *
        productBoxIntegral ν (fun i u => w i u * if i ∈ J then
          mellinBoxPhase (2 * Real.pi * (s * slope)) u else 1) ψ v := by
  let H (s : ℝ) := (𝓕 g) s * e (s * shift)
  let Q (s : ℝ) (i : Fin k) (u : ℝ) :=
    if i ∈ J then mellinBoxPhase (2 * Real.pi * (s * slope)) u else 1
  let U (y : Fin k → ℝ) := ∏ i, y i
  let P (y : Fin k → ℝ) := (∏ i, w i (y i)) * ψ (U y) * e (v * U y)
  let F (s : ℝ) (y : Fin k → ℝ) := H s * P y * ∏ i, Q s i (y i)
  have hQ (s : ℝ) (i : Fin k) (u : ℝ) : ‖Q s i u‖ = 1 := by dsimp [Q]; split_ifs <;> simp
  have hE (u : ℝ) : ‖e u‖ = 1 := by simp [e, Complex.norm_exp, Complex.mul_re]
  have hK (u : ℝ) : ‖ψ u‖ ≤ max 1 (bounds 0) :=
    (by simpa only [iteratedDeriv_zero] using hψ.2.2 0 u : ‖ψ u‖ ≤ bounds 0).trans (le_max_right _ _)
  have hContFourier : Continuous (𝓕 g) :=
    VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar (innerSL ℝ).continuous₂ hI
  have hECont : Continuous e := by unfold e; fun_prop
  have hH : Measurable H := hContFourier.measurable.mul (hECont.measurable.comp (measurable_id.mul_const _))
  have hP : Measurable P := by
    have hU : Measurable U := Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
    have hProd : Measurable (fun y : Fin k → ℝ => ∏ i, w i (y i)) :=
      Finset.measurable_fun_prod _ (fun i _ => (hw i).comp (measurable_pi_apply i))
    exact (hProd.mul (hψ.1.continuous.measurable.comp hU)).mul
      (hECont.measurable.comp (hU.const_mul _))
  have hQmeas (i : Fin k) : Measurable (fun p : ℝ × (Fin k → ℝ) => Q p.1 i (p.2 i)) := by
    by_cases hi : i ∈ J
    · simp only [Q, hi, ite_true]
      have hLog : Measurable (fun p : ℝ × (Fin k → ℝ) => Real.log (p.2 i)) :=
        Real.measurable_log.comp ((measurable_pi_apply i).comp measurable_snd)
      have hS : Measurable (fun p : ℝ × (Fin k → ℝ) => 2 * Real.pi * (p.1 * slope)) :=
        (measurable_fst.mul_const _).const_mul _
      exact Complex.continuous_exp.measurable.comp
        ((Complex.measurable_ofReal.comp (hS.mul hLog)).mul_const _)
    · simpa only [Q, hi, ite_false] using
        (measurable_const : Measurable (fun _ : ℝ × (Fin k → ℝ) => (1 : ℂ)))
  have hWNorm : Integrable (fun y : Fin k → ℝ => ∏ i, ‖w i (y i)‖) (Measure.pi ν) :=
    Integrable.fintype_prod (fun i => (hW i).norm)
  have hF : Integrable (Function.uncurry F) (volume.prod (Measure.pi ν)) := by
    refine (hG.norm.mul_prod (hWNorm.mul_const (max 1 (bounds 0)))).mono' ?_
      (Eventually.of_forall fun p => ?_)
    · exact (((hH.comp measurable_fst).mul (hP.comp measurable_snd)).mul
        (Finset.measurable_fun_prod _ (fun i _ => hQmeas i))).aestronglyMeasurable
    · change ‖H p.1 * P p.2 * ∏ i, Q p.1 i (p.2 i)‖ ≤
        ‖(𝓕 g) p.1‖ * ((∏ i, ‖w i (p.2 i)‖) * max 1 (bounds 0))
      simp only [H, P, norm_mul, norm_prod, hQ, hE, mul_one, Finset.prod_const_one]
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hK _) (by positivity)) (norm_nonneg _)
  have hTerm (s : ℝ) : H s * productBoxIntegral ν (fun i u => w i u * Q s i u) ψ v =
      ∫ y : Fin k → ℝ, F s y ∂Measure.pi ν := by
    unfold productBoxIntegral
    rw [← integral_const_mul]
    apply integral_congr_ae
    exact Eventually.of_forall fun y => by
      simp only [Finset.prod_mul_distrib, F, P, U]
      ring
  change _ = ∫ s : ℝ, H s * productBoxIntegral ν (fun i u => w i u * Q s i u) ψ v
  simp_rw [hTerm]
  rw [integral_integral_swap hF]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  change P y * g (shift + slope * ∑ i ∈ J, Real.log (y i)) = _
  rw [logBlockWeight_fourier_separation hg hI hG J slope shift y, ← integral_const_mul]
  apply integral_congr_ae
  exact Eventually.of_forall fun s => by
    have hEq : (∏ i, Q s i (y i)) = ∏ i ∈ J, mellinBoxPhase (2 * Real.pi * (s * slope)) (y i) := by
      simp [Q, Finset.prod_ite_mem]
    simp only [H, F, hEq]
    ring

namespace CubeRootComparison

variable {ι κ : Type*}

/-- The continuous kernel for the same comparison and the same selected compensation products. -/
def continuousMajorKernel (m : CubeRootComparison ι κ) (T : Scale → ℝ → ℂ)
    (U V : (ι × κ) ⊕ Bool → Scale → ℝ → ℂ) (x : Scale) (β : ℝ) : ℂ :=
  mangoldtReference x 1 β ^ 2 -
    (T x β ^ 2 + 2 * ∑ k ∈ m.crossIndices, U k x β * V k x β)
/-- Measurability of the central and cross references passes to the continuous major kernel. -/
theorem measurable_continuousMajorKernel (m : CubeRootComparison ι κ) (x : Scale)
    {T : Scale → ℝ → ℂ} {U V : (ι × κ) ⊕ Bool → Scale → ℝ → ℂ}
    (hT : Measurable (T x)) (hU : ∀ k ∈ m.crossIndices, Measurable (U k x))
    (hV : ∀ k ∈ m.crossIndices, Measurable (V k x)) :
    Measurable (m.continuousMajorKernel T U V x) :=
  ((continuous_mangoldtReference x 1).measurable.pow_const 2).sub
    ((hT.pow_const 2).add (measurable_const.mul (Finset.measurable_sum _ fun k hk => (hU k hk).mul (hV k hk))))
/-- Bound the continuous major kernel by the squared common bound on its factors times the cross-term multiplicity. -/
theorem norm_continuousMajorKernel_le (m : CubeRootComparison ι κ) (x : Scale) (β : ℝ)
    (T : Scale → ℝ → ℂ) (U V : (ι × κ) ⊕ Bool → Scale → ℝ → ℂ) {M : ℝ} (hM : 0 ≤ M)
    (hF : ‖mangoldtReference x 1 β‖ ≤ M) (hT : ‖T x β‖ ≤ M)
    (hPairs : ∀ k ∈ m.crossIndices, ‖U k x β‖ ≤ M ∧ ‖V k x β‖ ≤ M) :
    ‖m.continuousMajorKernel T U V x β‖ ≤ (2 + 2 * (m.crossIndices.card : ℝ)) * M ^ 2 := by
  have hSum : ‖∑ k ∈ m.crossIndices, U k x β * V k x β‖ ≤ (m.crossIndices.card : ℝ) * M ^ 2 := by
    refine (norm_sum_le _ _).trans ?_
    have hTerm (k : (ι × κ) ⊕ Bool) (hk : k ∈ m.crossIndices) :
        ‖U k x β * V k x β‖ ≤ M ^ 2 := by
      rw [norm_mul, pow_two]
      exact mul_le_mul (hPairs k hk).1 (hPairs k hk).2 (norm_nonneg _) hM
    refine (Finset.sum_le_sum hTerm).trans_eq ?_
    rw [Finset.sum_const, nsmul_eq_mul]
  unfold continuousMajorKernel
  refine (norm_sub_le _ _).trans ((add_le_add (le_refl _) (norm_add_le _ _)).trans ?_)
  rw [norm_pow, norm_pow, norm_mul, Complex.norm_ofNat]
  have hF₂ := pow_le_pow_left₀ (norm_nonneg _) hF 2
  have hT₂ := pow_le_pow_left₀ (norm_nonneg _) hT 2
  exact (add_le_add hF₂ (add_le_add hT₂ (mul_le_mul_of_nonneg_left hSum (by norm_num)))).trans_eq (by ring)
/-- If both factors are bounded by M and each changes by at most E, their product changes by at most 2ME. -/
private theorem norm_product_sub_le {a b c d : ℂ} {M E : ℝ} (hM : 0 ≤ M)
    (hb : ‖b‖ ≤ M) (hc : ‖c‖ ≤ M) (ha : ‖a - c‖ ≤ E) (hd : ‖b - d‖ ≤ E) :
    ‖a * b - c * d‖ ≤ 2 * M * E := by
  rw [show a * b - c * d = (a - c) * b + c * (b - d) by ring]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, norm_mul]
  exact (add_le_add (mul_le_mul ha hb (norm_nonneg _) ((norm_nonneg _).trans ha))
    (mul_le_mul hc hd (norm_nonneg _) hM)).trans_eq (by ring)

/-- Propagate the individual mixed-to-continuous reference errors through the actual square
and the selected cross-compensation terms. -/
theorem norm_localMajorReference_sub_scaled_kernel_le (m : CubeRootComparison ι κ)
    (x : Scale) (q : ℕ) (β : ℝ) (T : Scale → ℝ → ℂ)
    (U V : (ι × κ) ⊕ Bool → Scale → ℝ → ℂ) {M E : ℝ} (hM : 0 ≤ M)
    (hT : ‖m.comparisonSignal.reference x q β‖ ≤ M ∧
      ‖gaussPrincipal q * T x β‖ ≤ M ∧ ‖m.comparisonSignal.reference x q β - gaussPrincipal q * T x β‖ ≤ E)
    (hCross : ∀ k ∈ m.crossIndices,
      ‖(m.crossFactors k).2.reference x q β‖ ≤ M ∧ ‖gaussPrincipal q * U k x β‖ ≤ M ∧
      ‖(m.crossFactors k).1.reference x q β - gaussPrincipal q * U k x β‖ ≤ E ∧
      ‖(m.crossFactors k).2.reference x q β - gaussPrincipal q * V k x β‖ ≤ E) :
    ‖m.localMajorReference x q β - gaussPrincipal q ^ 2 * m.continuousMajorKernel T U V x β‖ ≤
      (2 + 4 * (m.crossIndices.card : ℝ)) * M * E := by
  let G := gaussPrincipal q
  let A := m.comparisonSignal.reference x q β
  let B := G * T x β
  let P (k : (ι × κ) ⊕ Bool) := (m.crossFactors k).1.reference x q β * (m.crossFactors k).2.reference x q β
  let Q (k : (ι × κ) ⊕ Bool) := (G * U k x β) * (G * V k x β)
  have hF : mangoldtReference x q β = G * mangoldtReference x 1 β := by
    simp [mangoldtReference, gaussPrincipal, G, div_eq_mul_inv, mul_assoc]
  have hQ :
      ∑ k ∈ m.crossIndices, Q k = G ^ 2 * ∑ k ∈ m.crossIndices, U k x β * V k x β := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by dsimp only [Q]; ring
  have hEq : m.localMajorReference x q β - G ^ 2 * m.continuousMajorKernel T U V x β =
      -((A ^ 2 - B ^ 2) + 2 * ∑ k ∈ m.crossIndices, (P k - Q k)) := by
    rw [Finset.sum_sub_distrib, hQ]
    unfold localMajorReference continuousMajorKernel localCrossReference
    rw [hF]
    dsimp only [A, B, P]
    ring
  have hSquare : ‖A ^ 2 - B ^ 2‖ ≤ 2 * M * E := by
    rw [pow_two, pow_two]
    exact norm_product_sub_le hM hT.1 hT.2.1 hT.2.2 hT.2.2
  have hTerm (k : (ι × κ) ⊕ Bool) (hk : k ∈ m.crossIndices) :
      ‖P k - Q k‖ ≤ 2 * M * E := by
    obtain ⟨hV, hU, hE₁, hE₂⟩ := hCross k hk
    exact norm_product_sub_le hM hV hU hE₁ hE₂
  have hSum : ‖∑ k ∈ m.crossIndices, (P k - Q k)‖ ≤ (m.crossIndices.card : ℝ) * (2 * M * E) := by
    refine (norm_sum_le _ _).trans ((Finset.sum_le_sum hTerm).trans_eq ?_)
    rw [Finset.sum_const, nsmul_eq_mul]
  change ‖m.localMajorReference x q β - G ^ 2 * m.continuousMajorKernel T U V x β‖ ≤ _
  rw [hEq, norm_neg]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, Complex.norm_ofNat]
  exact (add_le_add hSquare (mul_le_mul_of_nonneg_left hSum (by norm_num))).trans_eq (by ring)

end CubeRootComparison

end LeanGoldbach
