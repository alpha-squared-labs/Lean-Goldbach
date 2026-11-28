/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcRadial

/-! Weighted integration of the separated logarithmic box estimates. -/

noncomputable section

open MeasureTheory Set Filter
open scoped FourierTransform SchwartzMap ENNReal Pointwise

namespace LeanGoldbach
/-- Weighted Cauchy–Schwarz controls the squared norm of an integral by a weighted integral of squared norms. -/
private theorem norm_integral_weighted_sq_le {E : Type*} [MeasurableSpace E] (μ : Measure E)
    (A F : E → ℂ) (hA : Integrable A μ) (hF : Measurable F)
    (hM : Integrable (fun s => ‖A s‖ * ‖F s‖ ^ (2 : ℕ)) μ) :
    ‖∫ s, A s * F s ∂μ‖ ^ 2 ≤
      (∫ s, ‖A s‖ ∂μ) * ∫ s, ‖A s‖ * ‖F s‖ ^ (2 : ℕ) ∂μ := by
  let U (s : E) := Real.sqrt ‖A s‖
  let V (s : E) := U s * ‖F s‖
  have hU (s : E) : U s ^ 2 = ‖A s‖ := Real.sq_sqrt (norm_nonneg _)
  have hV (s : E) : V s ^ 2 = ‖A s‖ * ‖F s‖ ^ 2 := by rw [show V s = U s * ‖F s‖ from rfl, mul_pow, hU]
  have hUM : AEStronglyMeasurable U μ :=
    Real.continuous_sqrt.aestronglyMeasurable.comp_aemeasurable hA.norm.aestronglyMeasurable.aemeasurable
  have hVM : AEStronglyMeasurable V μ := hUM.mul hF.norm.aestronglyMeasurable
  have hUlp : MemLp U 2 μ := by
    refine (memLp_two_iff_integrable_sq hUM).mpr ?_
    simpa only [hU] using hA.norm
  have hVlp : MemLp V 2 μ := by
    refine (memLp_two_iff_integrable_sq hVM).mpr ?_
    simpa only [hV] using hM
  have hUV (s : E) : U s * V s = ‖A s‖ * ‖F s‖ := by
    rw [show V s = U s * ‖F s‖ from rfl, ← mul_assoc, ← pow_two, hU]
  have hCS := integral_mul_le_Lp_mul_Lq_of_nonneg (f := U) (g := V) Real.HolderConjugate.two_two
    (Eventually.of_forall fun s => Real.sqrt_nonneg ‖A s‖)
    (Eventually.of_forall fun s => mul_nonneg (Real.sqrt_nonneg ‖A s‖) (norm_nonneg (F s)))
    (by simpa only [ENNReal.ofReal_ofNat] using hUlp)
    (by simpa only [ENNReal.ofReal_ofNat] using hVlp)
  simp only [hUV, Real.rpow_two, hU, hV, ← Real.sqrt_eq_rpow] at hCS
  have hNorm : ‖∫ s, A s * F s ∂μ‖ ≤ ∫ s, ‖A s‖ * ‖F s‖ ∂μ := by
    simpa only [norm_mul] using (norm_integral_le_integral_norm (fun s => A s * F s) (μ := μ))
  calc
    _ ≤ (Real.sqrt (∫ s, ‖A s‖ ∂μ) * Real.sqrt (∫ s, ‖A s‖ * ‖F s‖ ^ (2 : ℕ) ∂μ)) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) (hNorm.trans hCS) 2
    _ = _ := by
      rw [mul_pow, Real.sq_sqrt (integral_nonneg fun _ => norm_nonneg _),
        Real.sq_sqrt (integral_nonneg fun _ => by positivity)]

/-- A common (L^1) Fourier weight preserves the pointwise and integrated square estimates. -/
theorem weightedIntegral_point_and_meanSquare {E : Type*} [MeasurableSpace E]
    (μ : Measure E) [SigmaFinite μ] (A : E → ℂ) (F : E → ℝ → ℂ)
    (hA : Measurable A) (hAInt : Integrable A μ) (hF : Measurable (Function.uncurry F))
    (I : Set ℝ) (hI : MeasurableSet I) (hVol : volume I ≠ (⊤ : ℝ≥0∞))
    (P Q : E → ℝ)
    (hPInt : Integrable (fun s => ‖A s‖ * P s) μ)
    (hQInt : Integrable (fun s => ‖A s‖ * Q s) μ)
    (hP : ∀ s, ∀ v ∈ I, ‖F s v‖ ^ 2 ≤ P s)
    (hQ : ∀ s, (∫ v in I, ‖F s v‖ ^ (2 : ℕ)) ≤ Q s) :
    let T (v : ℝ) := ∫ s, A s * F s v ∂μ
    let L := ∫ s, ‖A s‖ ∂μ
    (∀ v ∈ I, ‖T v‖ ^ 2 ≤ L * ∫ s, ‖A s‖ * P s ∂μ) ∧
    (∫ v in I, ‖T v‖ ^ (2 : ℕ)) ≤ L * ∫ s, ‖A s‖ * Q s ∂μ := by
  let T (v : ℝ) := ∫ s, A s * F s v ∂μ
  let L := ∫ s, ‖A s‖ ∂μ
  let G (s : E) (v : ℝ) := ‖A s‖ * ‖F s v‖ ^ (2 : ℕ)
  have hG : Measurable (Function.uncurry G) :=
    (hA.norm.comp measurable_fst).mul (hF.norm.pow_const _)
  have hL : 0 ≤ L := integral_nonneg fun _ => norm_nonneg _
  have hFv (v : ℝ) : Measurable (fun s => F s v) := hF.comp (measurable_id.prodMk measurable_const)
  have hGv (v : ℝ) : Measurable (fun s => G s v) := hG.comp (measurable_id.prodMk measurable_const)
  have hG₀ (s : E) (v : ℝ) : 0 ≤ G s v := mul_nonneg (norm_nonneg _) (sq_nonneg _)
  have hGS (v : ℝ) (hv : v ∈ I) : Integrable (fun s => G s v) μ :=
    hPInt.mono' (hGv v).aestronglyMeasurable (Eventually.of_forall fun s => by
      rw [Real.norm_of_nonneg (hG₀ s v)]
      exact mul_le_mul_of_nonneg_left (hP s v hv) (norm_nonneg _))
  have hB (v : ℝ) (hv : v ∈ I) : ‖T v‖ ^ 2 ≤ L * ∫ s, G s v ∂μ :=
    norm_integral_weighted_sq_le μ A _ hAInt (hFv v) (hGS v hv)
  have hWeight (s : E) (v : ℝ) (hv : v ∈ I) : G s v ≤ ‖A s‖ * P s :=
    mul_le_mul_of_nonneg_left (hP s v hv) (norm_nonneg _)
  change (∀ v ∈ I, ‖T v‖ ^ 2 ≤ L * ∫ s, ‖A s‖ * P s ∂μ) ∧
    (∫ v in I, ‖T v‖ ^ (2 : ℕ)) ≤ L * ∫ s, ‖A s‖ * Q s ∂μ
  constructor
  · intro v hv
    exact (hB v hv).trans (mul_le_mul_of_nonneg_left
      (integral_mono (hGS v hv) hPInt (fun s => hWeight s v hv)) hL)
  · have hProd : Integrable (Function.uncurry G) (μ.prod (volume.restrict I)) := by
      have hOne : Integrable (fun _ : ℝ => (1 : ℝ)) (volume.restrict I) := integrableOn_const hVol
      have hPos : ∀ᵐ p ∂μ.prod (volume.restrict I), p.2 ∈ I :=
        Measure.quasiMeasurePreserving_snd.ae (ae_restrict_mem hI)
      refine (hPInt.mul_prod hOne).mono' hG.aestronglyMeasurable ?_
      filter_upwards [hPos] with p hp
      change ‖G p.1 p.2‖ ≤ ‖A p.1‖ * P p.1 * 1
      rw [Real.norm_of_nonneg (hG₀ _ _), mul_one]
      exact hWeight p.1 p.2 hp
    have hR : IntegrableOn (fun v => ∫ s, G s v ∂μ) I := hProd.swap.integral_prod_left
    have hBound := integral_mono_of_nonneg
      (Eventually.of_forall fun v => sq_nonneg ‖T v‖) (hR.const_mul L)
      ((ae_restrict_mem hI).mono hB)
    change (∫ v in I, ‖T v‖ ^ (2 : ℕ)) ≤ ∫ v in I, L * (∫ s, G s v ∂μ) at hBound
    rw [integral_const_mul, ← integral_integral_swap hProd] at hBound
    refine hBound.trans (mul_le_mul_of_nonneg_left ?_ hL)
    apply integral_mono hProd.integral_prod_left hQInt
    intro s
    simp only [G, Function.uncurry, integral_const_mul]
    exact mul_le_mul_of_nonneg_left (hQ s) (norm_nonneg _)

/-- Truncation at polynomial Fourier height costs the corresponding Schwartz tail in both bounds. -/
theorem logWindowFourier_superposition_point_and_meanSquare {k : ℕ}
    (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (x : Scale) (Y : Fin k → ℝ)
    (F : EuclideanSpace ℝ (Fin k) → ℝ → ℂ) (hF : Measurable (Function.uncurry F))
    (I : Set ℝ) (hI : MeasurableSet I) (hVol : volume I ≠ (⊤ : ℝ≥0∞))
    (m : ℕ) (R P₁ P₂ M₁ M₂ : ℝ) (hR : 0 ≤ R)
    (hP₁ : 0 ≤ P₁) (hP₂ : 0 ≤ P₂) (hM₁ : 0 ≤ M₁) (hM₂ : 0 ≤ M₂)
    (hPoint₁ : ∀ s, ‖s‖ ≤ R → ∀ v ∈ I, ‖F s v‖ ^ 2 ≤ P₁)
    (hPoint₂ : ∀ s, R < ‖s‖ → ∀ v ∈ I, ‖F s v‖ ^ 2 ≤ P₂)
    (hMean₁ : ∀ s, ‖s‖ ≤ R → (∫ v in I, ‖F s v‖ ^ (2 : ℕ)) ≤ M₁)
    (hMean₂ : ∀ s, R < ‖s‖ → (∫ v in I, ‖F s v‖ ^ (2 : ℕ)) ≤ M₂) :
    let T v := ∫ s : EuclideanSpace ℝ (Fin k), logWindowFourierAmplitude g x Y s * F s v
    let L := ∫ s : EuclideanSpace ℝ (Fin k), ‖(𝓕 g) s‖
    let tail := (∫ s : EuclideanSpace ℝ (Fin k), (1 + ‖s‖) ^ m * ‖(𝓕 g) s‖) / (1 + R) ^ m
    (∀ v ∈ I, ‖T v‖ ^ 2 ≤ L * (P₁ * L + P₂ * tail)) ∧
    (∫ v in I, ‖T v‖ ^ (2 : ℕ)) ≤ L * (M₁ * L + M₂ * tail) := by
  let E := EuclideanSpace ℝ (Fin k)
  let A := logWindowFourierAmplitude g x Y
  let N (s : E) := ‖(𝓕 g) s‖
  let L := ∫ s, N s
  let tail := (∫ s : E, (1 + ‖s‖) ^ m * N s) / (1 + R) ^ m
  let J : Set E := {s | ‖s‖ ≤ R}
  have hJ : MeasurableSet J := measurableSet_le continuous_norm.measurable measurable_const
  have hA : Measurable A := (continuous_logWindowFourierAmplitude g x Y).measurable
  have hN : Integrable N := (𝓕 g).integrable.norm
  have hAN (s : E) : ‖A s‖ = N s := norm_logWindowFourierAmplitude g x Y s
  have hAInt : Integrable A :=
    hN.mono' hA.aestronglyMeasurable (Eventually.of_forall fun s => (hAN s).le)
  have hL : 0 ≤ L := integral_nonneg (fun _ => norm_nonneg _)
  have hTail : (∫ s in Jᶜ, N s) ≤ tail := by
    have hEq : Jᶜ = {s : E | R < ‖s‖} := by
      ext s
      change ¬ (‖s‖ ≤ R) ↔ R < ‖s‖
      exact not_le
    rw [hEq]
    exact integral_logWindowFourier_tail_le g m hR
  let K (a b : ℝ) (s : E) := if s ∈ J then a else b
  have hWeight (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
      Integrable (fun s => ‖A s‖ * K a b s) ∧
      (∫ s, ‖A s‖ * K a b s) ≤ a * L + b * tail := by
    have hEq : (fun s => ‖A s‖ * K a b s) =
        fun s => J.indicator (fun t => a * N t) s + Jᶜ.indicator (fun t => b * N t) s := by
      funext s
      by_cases hs : s ∈ J
      · simp [K, hs, hAN, mul_comm a]
      · simp [K, hs, hAN, mul_comm b]
    have hLInt := (hN.const_mul a).indicator hJ
    have hRInt := (hN.const_mul b).indicator hJ.compl
    rw [hEq]
    refine ⟨hLInt.add hRInt, ?_⟩
    rw [integral_add hLInt hRInt, integral_indicator hJ, integral_indicator hJ.compl, integral_const_mul, integral_const_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left (setIntegral_le_integral hN
      (Eventually.of_forall fun _ => norm_nonneg _)) ha) (mul_le_mul_of_nonneg_left hTail hb)
  have hPt (s : E) (v : ℝ) (hv : v ∈ I) : ‖F s v‖ ^ 2 ≤ K P₁ P₂ s := by
    change ‖F s v‖ ^ 2 ≤ if s ∈ J then P₁ else P₂
    by_cases hs : s ∈ J
    · rw [ite_eq_left hs]
      exact hPoint₁ s hs v hv
    · rw [ite_eq_right hs]
      exact hPoint₂ s (lt_of_not_ge hs) v hv
  have hMean (s : E) : (∫ v in I, ‖F s v‖ ^ (2 : ℕ)) ≤ K M₁ M₂ s := by
    change (∫ v in I, ‖F s v‖ ^ (2 : ℕ)) ≤ if s ∈ J then M₁ else M₂
    by_cases hs : s ∈ J
    · rw [ite_eq_left hs]
      exact hMean₁ s hs
    · rw [ite_eq_right hs]
      exact hMean₂ s (lt_of_not_ge hs)
  obtain ⟨hPoint, hQ⟩ := weightedIntegral_point_and_meanSquare volume A F hA hAInt hF I hI hVol
    (K P₁ P₂) (K M₁ M₂) (hWeight _ _ hP₁ hP₂).1 (hWeight _ _ hM₁ hM₂).1 hPt hMean
  dsimp only at hPoint hQ
  have hL' : (∫ s, ‖A s‖) = L := integral_congr_ae (Eventually.of_forall hAN)
  rw [hL'] at hPoint hQ
  exact ⟨fun v hv => (hPoint v hv).trans (mul_le_mul_of_nonneg_left (hWeight _ _ hP₁ hP₂).2 hL),
    hQ.trans (mul_le_mul_of_nonneg_left (hWeight _ _ hM₁ hM₂).2 hL)⟩
/-- The absolute height shift from one Fourier coordinate is at most sixteen times the Fourier norm. -/
theorem abs_logWindowMellinHeight_le_sixteen {k : ℕ} (x : Scale)
    (s : EuclideanSpace ℝ (Fin k)) (i : Fin k) : |logWindowMellinHeight x s i| ≤ 16 * ‖s‖ := by
  have hL : (1 / 2 : ℝ) < Real.log x.X :=
    (by linarith only [Real.log_two_gt_d9] : (1 / 2 : ℝ) < Real.log 2).trans_le
      (Real.log_le_log (by norm_num) x.two_le)
  have hA : 2 * Real.pi / Real.log x.X ≤ 16 :=
    (div_le_iff₀ ((by norm_num : (0 : ℝ) < 1 / 2).trans hL)).mpr
      (by linarith only [hL, Real.pi_lt_four])
  exact (abs_logWindowMellinHeight_le x s i).trans (mul_le_mul_of_nonneg_right hA (norm_nonneg _))

/-- One decaying continuous coordinate still gives additive decay after a Mellin shift. -/
theorem fullMellinBox_decay_of_shifted_continuous (bounds : ℕ → ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ (ψ U C : ℝ → ℂ) (B D τ v : ℝ),
      SmoothBoxWeight bounds ψ → Measurable U → Measurable C → 0 ≤ B → 0 ≤ D →
      (∀ t, ‖U t‖ ≤ B) → (∀ t, ‖C t‖ ≤ D / (1 + |t|) ^ (3 : ℕ)) →
      ‖fullMellinBox ψ (fun t => U t * C (t + τ)) v‖ ≤ K * B * D * (1 + |τ|) / (1 + |v|) := by
  obtain ⟨K₀, hK₀, hBox⟩ := fullMellinBox_decay_of_moment bounds
  refine ⟨K₀ * Real.pi, by positivity, ?_⟩
  intro ψ U C B D τ v hψ hU hC hB hD hUb hCb
  let F (t : ℝ) := U t * C (t + τ)
  let M := B * D * (1 + |τ|)
  let Q (t : ℝ) := (1 + t ^ (2 : ℕ))⁻¹
  have hF : Measurable F := hU.mul (hC.comp (measurable_id.add_const _))
  have hShift : MeasurePreserving (fun t : ℝ => t + τ) volume volume :=
    measurePreserving_add_right volume τ
  have hQI : Integrable Q := integrable_inv_one_add_sq
  have hQShift : Integrable (fun t : ℝ => Q (t + τ)) := hShift.integrable_comp_of_integrable hQI
  have hQInt : (∫ t : ℝ, Q (t + τ)) = Real.pi := by
    rw [hShift.integral_comp (MeasurableEquiv.addRight τ).measurableEmbedding Q]
    exact integral_univ_inv_one_add_sq
  have hPoint (t : ℝ) : (1 + |t|) * ‖F t‖ ≤ M * Q (t + τ) := by
    have ht : |t| ≤ |t + τ| + |τ| := by simpa only [add_sub_cancel_right] using abs_sub (t + τ) τ
    have hSum : 1 + |t| ≤ (1 + |τ|) * (1 + |t + τ|) := by
      nlinarith only [ht, mul_nonneg (abs_nonneg τ) (abs_nonneg (t + τ))]
    have hPow : 1 + (t + τ) ^ 2 ≤ (1 + |t + τ|) ^ 2 := by
      nlinarith only [sq_abs (t + τ), abs_nonneg (t + τ)]
    calc
      _ = (1 + |t|) * (‖U t‖ * ‖C (t + τ)‖) := by
        rw [show F t = U t * C (t + τ) from rfl, norm_mul]
      _ ≤ (1 + |t|) * (B * (D / (1 + |t + τ|) ^ 3)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul (hUb t) (hCb _) (norm_nonneg _) hB) (by positivity)
      _ ≤ ((1 + |τ|) * (1 + |t + τ|)) * (B * (D / (1 + |t + τ|) ^ 3)) :=
        mul_le_mul_of_nonneg_right hSum (by positivity)
      _ = M / (1 + |t + τ|) ^ 2 := by
        dsimp only [M]
        field_simp [show 0 < 1 + |t + τ| by positivity]
      _ ≤ M * Q (t + τ) := by
        rw [show M * Q (t + τ) = M / (1 + (t + τ) ^ 2) from rfl]
        exact div_le_div_of_nonneg_left (by dsimp only [M]; positivity) (by positivity) hPow
  have hW : Integrable (fun t : ℝ => (1 + |t|) * ‖F t‖) :=
    (hQShift.const_mul M).mono'
      ((measurable_const.add measurable_abs).mul hF.norm).aestronglyMeasurable
      (Eventually.of_forall fun t => by
        rw [Real.norm_of_nonneg (by positivity)]
        exact hPoint t)
  calc
    _ ≤ K₀ / (1 + |v|) * (∫ t : ℝ, (1 + |t|) * ‖F t‖) := hBox ψ F hψ hF hW v
    _ ≤ K₀ / (1 + |v|) * (∫ t : ℝ, M * Q (t + τ)) :=
      mul_le_mul_of_nonneg_left (integral_mono hW (hQShift.const_mul M) hPoint) (by positivity)
    _ = _ := by rw [integral_const_mul, hQInt]; dsimp only [M]; ring

/-- The uniform first Fourier moment absorbs the continuous-coordinate Mellin shift. -/
theorem logWindowFourier_superposition_norm_le {k : ℕ}
    (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (x : Scale) (Y : Fin k → ℝ) (i : Fin k)
    (F : EuclideanSpace ℝ (Fin k) → ℂ) {B : ℝ} (hB : 0 ≤ B)
    (hF : ∀ s, ‖F s‖ ≤ B * (1 + |logWindowMellinHeight x s i|)) :
    ‖∫ s : EuclideanSpace ℝ (Fin k), logWindowFourierAmplitude g x Y s * F s‖ ≤
      16 * B * ∫ s : EuclideanSpace ℝ (Fin k), (1 + ‖s‖) * ‖(𝓕 g) s‖ := by
  calc
    _ ≤ ∫ s : EuclideanSpace ℝ (Fin k), ‖logWindowFourierAmplitude g x Y s * F s‖ :=
      norm_integral_le_integral_norm _
    _ ≤ ∫ s : EuclideanSpace ℝ (Fin k), (16 * B) * ((1 + ‖s‖) * ‖(𝓕 g) s‖) := by
      have hInt : Integrable (fun s : EuclideanSpace ℝ (Fin k) => (1 + ‖s‖) * ‖(𝓕 g) s‖) := by
        simpa only [pow_one] using integrable_logWindowFourier_moment g 1
      refine integral_mono_of_nonneg (Eventually.of_forall fun _ => norm_nonneg _)
        (hInt.const_mul (16 * B)) (Eventually.of_forall fun s => ?_)
      change ‖logWindowFourierAmplitude g x Y s * F s‖ ≤ (16 * B) * ((1 + ‖s‖) * ‖(𝓕 g) s‖)
      rw [norm_mul, norm_logWindowFourierAmplitude]
      have hτ : 1 + |logWindowMellinHeight x s i| ≤ 16 * (1 + ‖s‖) := by
        linarith only [abs_logWindowMellinHeight_le_sixteen x s i]
      calc
        _ ≤ ‖(𝓕 g) s‖ * (B * (16 * (1 + ‖s‖))) :=
          mul_le_mul_of_nonneg_left ((hF s).trans (mul_le_mul_of_nonneg_left hτ hB)) (norm_nonneg _)
        _ = _ := by ring
    _ = _ := by rw [integral_const_mul]
/-- The smooth-box Mellin kernel is measurable jointly in additive frequency and Mellin height. -/
private theorem measurable_mellinKernel_parameters {ψ : ℝ → ℂ} (hψ : Measurable ψ) :
    Measurable (fun p : ℝ × ℝ => mellinKernel ψ p.1 p.2) := by
  let g (p : (ℝ × ℝ) × ℝ) := ψ p.2 * e (p.1.1 * p.2) * mellinBoxPhase (-p.1.2) p.2 / (p.2 : ℂ)
  have hg : Measurable g := by
    have he : Continuous e := by unfold e; fun_prop
    have hp : Measurable (fun p : (ℝ × ℝ) × ℝ => mellinBoxPhase (-p.1.2) p.2) :=
      Complex.continuous_exp.measurable.comp ((Complex.measurable_ofReal.comp
        (((measurable_snd.comp measurable_fst).neg).mul (Real.measurable_log.comp measurable_snd))).mul_const _)
    exact (((hψ.comp measurable_snd).mul (he.measurable.comp
      ((measurable_fst.comp measurable_fst).mul measurable_snd))).mul hp).div
      (Complex.measurable_ofReal.comp measurable_snd)
  convert (hg.stronglyMeasurable.integral_prod_right' (ν := volume.restrict (Set.Ioi (0 : ℝ)))).measurable using 1
  ext p
  unfold mellinKernel
  apply setIntegral_congr_fun measurableSet_Ioi
  intro y hy
  have hy₀ : 0 < y := hy
  have hPhase : (y : ℂ) ^ (-(p.2 : ℂ) * Complex.I) = mellinBoxPhase (-p.2) y := by
    rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hy₀.ne'), ← Complex.ofReal_log hy₀.le]
    unfold mellinBoxPhase
    congr 1
    push_cast
    ring
  simp only [g, hPhase]
/-- The full Mellin box with a measurable coefficient family is jointly measurable in its parameter and frequency. -/
theorem measurable_fullMellinBox_parameters {E : Type*} [MeasurableSpace E]
    {ψ : ℝ → ℂ} (hψ : Measurable ψ) {F : E → ℝ → ℂ} (hF : Measurable (Function.uncurry F)) :
    Measurable (fun p : E × ℝ => fullMellinBox ψ (F p.1) p.2) := by
  let u (p : (E × ℝ) × ℝ) : E × ℝ := (p.1.1, p.2)
  let v (p : (E × ℝ) × ℝ) : ℝ × ℝ := (p.1.2, p.2)
  let G (p : (E × ℝ) × ℝ) := Function.uncurry F (u p) * mellinKernel ψ (v p).1 (v p).2
  have hu : Measurable u := (measurable_fst.comp measurable_fst).prodMk measurable_snd
  have hv : Measurable v := (measurable_snd.comp measurable_fst).prodMk measurable_snd
  have hG : Measurable G := (hF.comp hu).mul ((measurable_mellinKernel_parameters hψ).comp hv)
  change Measurable (fun p : E × ℝ => ∫ t : ℝ, G (p, t))
  exact (hG.stronglyMeasurable.integral_prod_right' (ν := volume)).measurable

/-- The pointwise and Plancherel estimates for each Mellin box survive the coupled Fourier integral. -/
theorem fullMellinBox_schwartz_point_and_meanSquare (bounds : ℕ → ℝ) (A m : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ {k : ℕ} (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
      (x : Scale) (Y : Fin k → ℝ) (ψ : ℝ → ℂ) (F : EuclideanSpace ℝ (Fin k) → ℝ → ℂ)
      (B M T V R : ℝ), SmoothBoxWeight bounds ψ → Measurable (Function.uncurry F) →
      0 ≤ B → 0 ≤ M → 0 ≤ V → 0 ≤ R → 16 * Real.pi * (1 + V) ≤ T →
      (∀ s, ‖s‖ ≤ R → ∀ t ∈ Set.Icc (-T) T, ‖F s t‖ ≤ B) →
      (∀ s t, ‖F s t‖ ≤ M) →
      let G v := ∫ s : EuclideanSpace ℝ (Fin k),
        logWindowFourierAmplitude g x Y s * fullMellinBox ψ (F s) v
      let L := ∫ s : EuclideanSpace ℝ (Fin k), ‖(𝓕 g) s‖
      let tail := (∫ s : EuclideanSpace ℝ (Fin k), (1 + ‖s‖) ^ m * ‖(𝓕 g) s‖) / (1 + R) ^ m
      (∀ v ∈ Set.Icc (-V) V,
        ‖G v‖ ^ 2 ≤ C * L *
          ((B ^ 2 * T + (M / T ^ A) ^ 2) * L + (M ^ 2 * T + (M / T ^ A) ^ 2) * tail)) ∧
      (∫ v in Set.Icc (-V) V, ‖G v‖ ^ 2) ≤ C * L *
        ((B ^ 2 * T + V * (M / T ^ A) ^ 2) * L + (M ^ 2 * T + V * (M / T ^ A) ^ 2) * tail) := by
  obtain ⟨C, hC, hBox⟩ := fullMellinBox_point_and_meanSquare bounds A
  refine ⟨C, hC, ?_⟩
  intro k g x Y ψ F B M T V R hψ hF hB hM hV hR hT hHead hAll
  have hT₀ : 0 < T := (by positivity : 0 < 16 * Real.pi * (1 + V)).trans_le hT
  let Ψ (s : EuclideanSpace ℝ (Fin k)) (v : ℝ) := fullMellinBox ψ (F s) v
  have hΨ : Measurable (Function.uncurry Ψ) := measurable_fullMellinBox_parameters hψ.1.continuous.measurable hF
  have hFs (s : EuclideanSpace ℝ (Fin k)) : Measurable (F s) :=
    hF.comp (measurable_const.prodMk measurable_id)
  let P (D : ℝ) := C * (D ^ 2 * T + (M / T ^ A) ^ 2)
  let Q (D : ℝ) := C * (D ^ 2 * T + V * (M / T ^ A) ^ 2)
  have hP₀ (D : ℝ) : 0 ≤ P D := by dsimp only [P]; positivity
  have hQ₀ (D : ℝ) : 0 ≤ Q D := by dsimp only [Q]; positivity
  have hLocal (s : EuclideanSpace ℝ (Fin k)) (hs : ‖s‖ ≤ R) :=
    hBox ψ (F s) B M T V hψ (hFs s) hB hM hV hT (hHead s hs) (hAll s)
  have hGlobal (s : EuclideanSpace ℝ (Fin k)) :=
    hBox ψ (F s) M M T V hψ (hFs s) hM hM hV hT (fun t _ => hAll s t) (hAll s)
  obtain ⟨hP, hQ⟩ := logWindowFourier_superposition_point_and_meanSquare g x Y Ψ hΨ
    (Set.Icc (-V) V) measurableSet_Icc measure_Icc_lt_top.ne m R (P B) (P M) (Q B) (Q M)
    hR (hP₀ _) (hP₀ _) (hQ₀ _) (hQ₀ _)
    (fun s hs => (hLocal s hs).1) (fun s _ => (hGlobal s).1)
    (fun s hs => (hLocal s hs).2) (fun s _ => (hGlobal s).2)
  dsimp only at hP hQ ⊢
  constructor
  · intro v hv
    exact (hP v hv).trans_eq (by dsimp only [P]; ring)
  · exact hQ.trans_eq (by dsimp only [Q]; ring)
/-- Multiplication by the box scale carries the arc band into an explicit bounded real interval. -/
theorem mem_arcBand_scaled_Icc (x : Scale) {H Y β : ℝ} (hY : 0 ≤ Y) (hβ : β ∈ arcBand x H) :
    β * Y ∈ Set.Icc (-min Y (2 * H * Y / x.X)) (min Y (2 * H * Y / x.X)) := by
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hB : |β| ≤ 2 * H / x.X := by
    apply (le_div_iff₀ hX).mpr
    linarith only [hβ.2.2]
  apply abs_le.mp
  rw [abs_mul, abs_of_nonneg hY]
  exact le_min (by simpa only [one_mul] using mul_le_mul_of_nonneg_right hβ.1 hY)
    ((mul_le_mul_of_nonneg_right hB hY).trans_eq (by ring))

/-- The additive scaling in a Mellin box is retained in its square integral on an arc band. -/
theorem integral_arcBand_norm_sq_scaled_le (x : Scale) {H Y : ℝ} (hY : 0 < Y) (G : ℝ → ℂ)
    (hG : IntegrableOn (fun u => ‖G u‖ ^ (2 : ℕ))
      (Set.Icc (-min Y (2 * H * Y / x.X)) (min Y (2 * H * Y / x.X)))) :
    (∫ β in arcBand x H, ‖G (β * Y)‖ ^ (2 : ℕ)) ≤
      (∫ u in Set.Icc (-min Y (2 * H * Y / x.X)) (min Y (2 * H * Y / x.X)), ‖G u‖ ^ (2 : ℕ)) / Y := by
  let f (u : ℝ) := ‖G u‖ ^ (2 : ℕ)
  let I := Set.Icc (-min Y (2 * H * Y / x.X)) (min Y (2 * H * Y / x.X))
  have hSub : Y • arcBand x H ⊆ I := by
    intro u hu
    obtain ⟨β, hβ, rfl⟩ := Set.mem_smul_set.mp hu
    simpa only [smul_eq_mul, mul_comm Y] using mem_arcBand_scaled_Icc x hY.le hβ
  change (∫ β in arcBand x H, f (β * Y)) ≤ (∫ u in I, f u) / Y
  have hScale :
      (∫ β in arcBand x H, f (β * Y)) = Y⁻¹ * ∫ u in Y • arcBand x H, f u := by
    simpa only [smul_eq_mul, Module.finrank_self, pow_one, mul_comm Y] using
      (Measure.setIntegral_comp_smul_of_pos volume f (arcBand x H) hY)
  rw [hScale, div_eq_mul_inv, mul_comm _ Y⁻¹]
  exact mul_le_mul_of_nonneg_left (setIntegral_mono_set hG
    (Eventually.of_forall fun _ => sq_nonneg _) (Eventually.of_forall hSub)) (inv_nonneg.mpr hY.le)

end LeanGoldbach
