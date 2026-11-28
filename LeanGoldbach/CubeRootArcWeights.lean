/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcPartition
import LeanGoldbach.CubeRootMarkedCoverage
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier

/-! Smooth logarithmic windows for the actual cube-root comparison. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ContDiff FourierTransform InnerProductSpace SchwartzMap

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- The logarithm used to normalize every prime-coordinate exponent is strictly positive. -/
private theorem logScale_pos (x : Scale) : 0 < Real.log x.X :=
  Real.log_pos ((by norm_num : (1 : ℝ) < 2).trans_le x.two_le)
/-- A coordinate in the dyadic range has normalized logarithm between zero and five. -/
theorem roughAtomScale_mem_Icc (x : Scale) {t : ℝ} (ht : t ∈ Set.Icc 1 (x.X * x.log ^ 2)) :
    roughAtomScale x t ∈ Set.Icc 0 5 := by
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hL := logScale_pos x
  have hlog2 : Real.log 2 ≤ Real.log x.X := Real.log_le_log (by norm_num) x.two_le
  have hLog : x.log ≤ 2 * Real.log x.X := by
    rw [Scale.log, Real.log_mul (by norm_num) hX.ne']
    linarith only [hlog2]
  have hPos : 0 < x.log := Real.log_pos (by linarith only [x.two_le])
  refine ⟨div_nonneg (Real.log_nonneg ht.1) hL.le, ?_⟩
  change Real.log t / Real.log x.X ≤ 5
  apply (div_le_iff₀ hL).mpr
  have ht' := Real.log_le_log (zero_lt_one.trans_le ht.1) ht.2
  rw [Real.log_mul hX.ne' (pow_ne_zero _ hPos.ne'), Real.log_pow, Nat.cast_ofNat] at ht'
  linarith only [hLog, ht', Real.log_le_self hPos.le]

/-- A fixed compact extension of an exponent window on the relevant range. -/
private def compactLogWindow {k : ℕ} (W : (Fin k → ℝ) → ℝ)
    (θ : EuclideanSpace ℝ (Fin k)) : ℂ :=
  (W θ.ofLp * ∏ i, (Real.smoothTransition (θ i + 1) *
    Real.smoothTransition (6 - θ i)) : ℝ)
/-- Multiplying the log-coordinate window by its cutoff gives compact support. -/
private theorem hasCompactSupport_compactLogWindow {k : ℕ} (W : (Fin k → ℝ) → ℝ) :
    HasCompactSupport (compactLogWindow W) := by
  let K : Set (Fin k → ℝ) := Set.Icc (fun _ => -1) (fun _ => 6)
  let E := EuclideanSpace.equiv (Fin k) ℝ
  apply HasCompactSupport.of_support_subset_isCompact (isCompact_Icc.image E.symm.continuous)
  intro θ hθ
  refine ⟨θ.ofLp, ?_, rfl⟩
  have hZ (i : Fin k) : Real.smoothTransition (θ i + 1) * Real.smoothTransition (6 - θ i) ≠ 0 := by
    intro he
    apply hθ
    have h : (∏ l : Fin k, Real.smoothTransition (θ l + 1) *
        Real.smoothTransition (6 - θ l)) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) he
    simp only [compactLogWindow, h, mul_zero, Complex.ofReal_zero]
  change θ.ofLp ∈ K
  refine ⟨fun i => le_of_not_gt (fun h => hZ i ?_), fun i => le_of_not_gt (fun h => hZ i ?_)⟩
  · have hL : θ i + 1 ≤ 0 := by change θ i < -1 at h; linarith only [h]
    rw [Real.smoothTransition.zero_of_nonpos hL, zero_mul]
  · have hU : 6 - θ i ≤ 0 := by change 6 < θ i at h; linarith only [h]
    rw [Real.smoothTransition.zero_of_nonpos hU, mul_zero]
/-- The compactly supported extension of a smooth log-coordinate window remains smooth. -/
private theorem contDiff_compactLogWindow {k : ℕ} (W : (Fin k → ℝ) → ℝ) (hW : ContDiff ℝ ∞ W) :
    ContDiff ℝ ∞ (compactLogWindow W) := by
  let E := EuclideanSpace.equiv (Fin k) ℝ
  have hProj (i : Fin k) : ContDiff ℝ ∞ (fun θ : EuclideanSpace ℝ (Fin k) => θ i) :=
    (contDiff_apply ℝ _ i).comp E.contDiff
  have hProd : ContDiff ℝ ∞ (fun θ : EuclideanSpace ℝ (Fin k) =>
      ∏ i, Real.smoothTransition (θ i + 1) * Real.smoothTransition (6 - θ i)) := by
    refine contDiff_prod (fun i _ => ?_)
    exact (Real.smoothTransition.contDiff.comp ((hProj i).add contDiff_const)).mul
      (Real.smoothTransition.contDiff.comp (contDiff_const.sub (hProj i)))
  exact Complex.ofRealCLM.contDiff.comp ((hW.comp E.contDiff).mul hProd)

/-- Smooth exponent windows become Schwartz functions with a cutoff independent of the scale. -/
def logWindowSchwartz {k : ℕ} (W : (Fin k → ℝ) → ℝ) (hW : ContDiff ℝ ∞ W) :
    𝓢(EuclideanSpace ℝ (Fin k), ℂ) :=
  (hasCompactSupport_compactLogWindow W).toSchwartzMap (contDiff_compactLogWindow W hW)
/-- The Schwartz extension agrees with the original window on its defining coordinate box. -/
theorem logWindowSchwartz_eq_of_mem {k : ℕ} (W : (Fin k → ℝ) → ℝ) (hW : ContDiff ℝ ∞ W)
    (θ : Fin k → ℝ) (hθ : ∀ i, θ i ∈ Set.Icc 0 5) :
    logWindowSchwartz W hW (WithLp.toLp 2 θ) = (W θ : ℂ) := by
  have h : (∏ i, Real.smoothTransition (θ i + 1) * Real.smoothTransition (6 - θ i)) = 1 := by
    refine Finset.prod_eq_one fun i _ => ?_
    rw [Real.smoothTransition.one_of_one_le (by linarith only [(hθ i).1]),
      Real.smoothTransition.one_of_one_le (by linarith only [(hθ i).2]), mul_one]
  change (↑(W θ * (∏ i, Real.smoothTransition (θ i + 1) * Real.smoothTransition (6 - θ i))) : ℂ) = _
  rw [h, mul_one]
/-- On the allowed arithmetic support the Schwartz extension reproduces the window in normalized prime coordinates. -/
theorem logWindowSchwartz_eq_of_frequency_support {k : ℕ} (x : Scale)
    (W : (Fin k → ℝ) → ℝ) (hW : ContDiff ℝ ∞ W) (t : Fin k → ℝ)
    (ht : ∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2)) :
    logWindowSchwartz W hW (WithLp.toLp 2 (fun i => roughAtomScale x (t i))) =
      (W (fun i => roughAtomScale x (t i)) : ℂ) :=
  logWindowSchwartz_eq_of_mem W hW _ (fun i => roughAtomScale_mem_Icc x (ht i))
/-- A sum of normalized logarithms over a fixed block is a smooth function of the coordinates. -/
private theorem contDiff_roughBlockScale {k : ℕ} (S : Finset (Fin k)) :
    ContDiff ℝ ∞ (fun θ : Fin k → ℝ => roughBlockScale θ S) :=
  ContDiff.sum (fun i _ => contDiff_apply ℝ _ i)
/-- The smoothed lower cutoff is infinitely differentiable. -/
private theorem contDiff_groupedLowerCut (gap cutoff : ℝ) :
    ContDiff ℝ ∞ (groupedLowerCut gap cutoff) :=
  Real.smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).div_const _)
/-- The product of deletion cutoffs varies smoothly with the tuple of log coordinates. -/
theorem contDiff_cubeRootDeletionProduct (p : CubeRootParameters c) (k : ℕ) :
    ContDiff ℝ ∞ (cubeRootDeletionProduct p (k := k)) := by
  unfold cubeRootDeletionProduct groupedInterval
  refine contDiff_prod (fun S _ => contDiff_const.sub ?_)
  exact ((contDiff_groupedLowerCut _ _).comp (contDiff_roughBlockScale S)).mul
    ((contDiff_groupedLowerCut _ _).comp (contDiff_roughBlockScale S).neg)
/-- The partition multiplier formed with the cube-root block window is smooth. -/
private theorem contDiff_cubeRootRawMultiplier (p : CubeRootParameters c) (k : ℕ) :
    ContDiff ℝ ∞ (fun θ : Fin k → ℝ => roughPartitionMultiplier θ (cubeRootBlockWindow p)) := by
  unfold roughPartitionMultiplier
  refine ContDiff.sum (fun P _ => contDiff_const.mul (contDiff_prod (fun S _ => ?_)))
  have h : ContDiff ℝ ∞ (cubeRootBlockWindow p) := by
    unfold cubeRootBlockWindow
    exact Real.smoothTransition.contDiff.comp ((contDiff_const.sub contDiff_id).div_const _)
  exact h.comp (contDiff_roughBlockScale S)

/-- The coupled exponent-dependent part of the actual signed comparison window. -/
def cubeRootLogWindow (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  cubeRootDeletionProduct p θ * roughPartitionMultiplier θ (cubeRootBlockWindow p) / (k.factorial : ℝ)
/-- The logarithmic comparison window is smooth on the log-coordinate space. -/
theorem contDiff_cubeRootLogWindow (p : CubeRootParameters c) (k : ℕ) :
    ContDiff ℝ ∞ (cubeRootLogWindow p (k := k)) :=
  ((contDiff_cubeRootDeletionProduct p k).mul (contDiff_cubeRootRawMultiplier p k)).div_const _
/-- Factor the logarithmic tuple weight into a radial weight and a Schwartz window on the normalized logs. -/
theorem cubeRootLogTupleWeight_eq_logWindowSchwartz (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (t : Fin k → ℝ) (ht : ∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2)) :
    (cubeRootLogTupleWeight x p t : ℂ) =
      ((Real.log (∏ i, t i) * x.damping (∏ i, t i) * roughProductWindow x (∏ i, t i) : ℝ) : ℂ) *
        logWindowSchwartz (cubeRootLogWindow p) (contDiff_cubeRootLogWindow p k)
          (WithLp.toLp 2 (fun i => roughAtomScale x (t i))) := by
  rw [logWindowSchwartz_eq_of_frequency_support x _ _ t ht, ← Complex.ofReal_mul]
  congr 1
  unfold cubeRootLogTupleWeight cubeRootLogWindow
  ring

/-- Multiply the deletion weight, the selected smooth sign of the partition multiplier and the mode window, then divide by the arity factorial. -/
def cubeRootPartLogWindow (p : CubeRootParameters c) (part : RoughLogPart) {k : ℕ}
    (W : (Fin k → ℝ) → ℝ) (θ : Fin k → ℝ) : ℝ :=
  cubeRootDeletionProduct p θ *
    part.smoothMultiplier (roughPartitionMultiplier θ (cubeRootBlockWindow p)) * W θ / (k.factorial : ℝ)
/-- Multiplying a signed part of the log window by a smooth mode window preserves smoothness. -/
theorem contDiff_cubeRootPartLogWindow (p : CubeRootParameters c) (part : RoughLogPart) {k : ℕ}
    (W : (Fin k → ℝ) → ℝ) (hW : ContDiff ℝ ∞ W) :
    ContDiff ℝ ∞ (cubeRootPartLogWindow p part W) := by
  have hPart : ContDiff ℝ ∞ part.smoothMultiplier := by
    cases part <;> unfold RoughLogPart.smoothMultiplier
    · exact contDiff_id.mul (Real.smoothTransition.contDiff.comp
        (contDiff_const.mul (contDiff_id.sub contDiff_const)))
    · exact contDiff_id.neg.mul (Real.smoothTransition.contDiff.comp
        (contDiff_const.mul (contDiff_id.neg.sub contDiff_const)))
  exact (((contDiff_cubeRootDeletionProduct p k).mul
    (hPart.comp (contDiff_cubeRootRawMultiplier p k))).mul hW).div_const _
/-- Factor the windowed signed tuple weight into its radial and log-coordinate Schwartz factors. -/
theorem cubeRootPartTupleWeight_mul_eq_logWindowSchwartz (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) {k : ℕ} (W : (Fin k → ℝ) → ℝ) (hW : ContDiff ℝ ∞ W)
    (t : Fin k → ℝ) (ht : ∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2)) :
    ((cubeRootPartTupleWeight x p part t * W (fun i => roughAtomScale x (t i)) : ℝ) : ℂ) =
      ((Real.log (∏ i, t i) * x.damping (∏ i, t i) * roughProductWindow x (∏ i, t i) : ℝ) : ℂ) *
        logWindowSchwartz (cubeRootPartLogWindow p part W) (contDiff_cubeRootPartLogWindow p part W hW)
          (WithLp.toLp 2 (fun i => roughAtomScale x (t i))) := by
  rw [logWindowSchwartz_eq_of_frequency_support x _ _ t ht, ← Complex.ofReal_mul]
  congr 1
  dsimp only [cubeRootPartTupleWeight, cubeRootPartLogWindow]
  rw [cubeRootPartition_weight_eq_smooth p]
  ring

/-- The ordinary-prime marked cutoff is smooth in the exponent coordinates. -/
theorem contDiff_cubeRootMarkedMultiplier (p : CubeRootParameters c)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin k)) (j : Fin k → ℕ) (hW : ContDiff ℝ ∞ (markWeight k I)) :
    ContDiff ℝ ∞ (cubeRootMarkedMultiplier p markWeight I j) := by
  unfold cubeRootMarkedMultiplier
  split_ifs
  · exact hW.mul ((contDiff_groupedLowerCut _ _).comp (contDiff_roughBlockScale _))
  · exact contDiff_const
/-- Separate the radial factor of a marked tuple from its Schwartz weight on log coordinates. -/
theorem cubeRootMarkedTupleWeight_eq_logWindowSchwartz (x : Scale) (p : CubeRootParameters c)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) {k : ℕ}
    (I : Finset (Fin k)) (j : Fin k → ℕ) (hW : ContDiff ℝ ∞ (markWeight k I))
    (t : Fin k → ℝ) (ht : ∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2)) :
    (cubeRootMarkedTupleWeight x p markWeight I j t : ℂ) =
      ((Real.log (∏ i, t i) * x.damping (∏ i, t i) * roughProductWindow x (∏ i, t i) : ℝ) : ℂ) *
        logWindowSchwartz
          (fun θ => cubeRootDeletionProduct p θ * cubeRootMarkedMultiplier p markWeight I j θ /
            (k.factorial : ℝ))
          (((contDiff_cubeRootDeletionProduct p k).mul
            (contDiff_cubeRootMarkedMultiplier p markWeight I j hW)).div_const _)
          (WithLp.toLp 2 (fun i => roughAtomScale x (t i))) := by
  rw [logWindowSchwartz_eq_of_frequency_support x _ _ t ht, ← Complex.ofReal_mul]
  congr 1
  unfold cubeRootMarkedTupleWeight cubeRootTupleBaseWeight
  ring

/-- The shift in a coordinate Mellin phase from one exponent Fourier frequency. -/
def logWindowMellinHeight {k : ℕ} (x : Scale) (s : EuclideanSpace ℝ (Fin k)) (i : Fin k) : ℝ :=
  2 * Real.pi * (s i / Real.log x.X)
/-- Bound a coordinate's Mellin-height shift by its Fourier norm times 2π divided by log X. -/
theorem abs_logWindowMellinHeight_le {k : ℕ} (x : Scale) (s : EuclideanSpace ℝ (Fin k)) (i : Fin k) :
    |logWindowMellinHeight x s i| ≤ (2 * Real.pi / Real.log x.X) * ‖s‖ := by
  rw [logWindowMellinHeight, abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi),
    abs_div, abs_of_pos (logScale_pos x)]
  have hi : |s i| ≤ ‖s‖ := by simpa only [← Real.norm_eq_abs] using PiLp.norm_apply_le s i
  calc
    _ ≤ 2 * Real.pi * (‖s‖ / Real.log x.X) :=
      mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right hi (logScale_pos x).le) (by positivity)
    _ = _ := by ring

/-- Translation by the logarithms of the box scales changes only the phase of the Fourier weight. -/
def logWindowFourierAmplitude {k : ℕ} (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (x : Scale) (Y : Fin k → ℝ) (s : EuclideanSpace ℝ (Fin k)) : ℂ :=
  (𝓕 g) s * e (∑ i, s i * roughAtomScale x (Y i))
/-- The additive exponential phase has absolute value one. -/
private theorem norm_exponentialPhase (a : ℝ) : ‖e a‖ = 1 := by
  rw [e, Complex.norm_exp]
  simp [Complex.mul_re, Complex.mul_im]
/-- The shifted Mellin phase has norm one for all heights and coordinates. -/
private theorem norm_shiftedMellinPhase (t y : ℝ) : ‖mellinBoxPhase t y‖ = 1 := by
  rw [mellinBoxPhase, Complex.norm_exp]
  simp [Complex.mul_re, Complex.mul_im]
/-- The scale-dependent modulation preserves the norm of the window's Fourier transform. -/
theorem norm_logWindowFourierAmplitude {k : ℕ} (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (x : Scale) (Y : Fin k → ℝ) (s : EuclideanSpace ℝ (Fin k)) :
    ‖logWindowFourierAmplitude g x Y s‖ = ‖(𝓕 g) s‖ := by
  simp only [logWindowFourierAmplitude, norm_mul, norm_exponentialPhase, mul_one]
/-- The Fourier amplitude of a smooth log window is continuous in frequency. -/
theorem continuous_logWindowFourierAmplitude {k : ℕ} (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (x : Scale) (Y : Fin k → ℝ) :
    Continuous (logWindowFourierAmplitude g x Y) := by
  unfold logWindowFourierAmplitude
  refine (𝓕 g).continuous.mul ?_
  have hE : Continuous e := by unfold e; fun_prop
  exact hE.comp (continuous_finsetSum _ (fun i _ =>
    ((EuclideanSpace.proj i).continuous).mul_const _))

/-- All polynomial Fourier moments are finite with a bound independent of the box scales. -/
theorem integrable_logWindowFourier_moment {k : ℕ} (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (A : ℕ) :
    Integrable (fun s : EuclideanSpace ℝ (Fin k) => (1 + ‖s‖) ^ A * ‖(𝓕 g) s‖) := by
  let G : EuclideanSpace ℝ (Fin k) → ℝ := fun s => ‖(𝓕 g) s‖
  have hI : Integrable G := (𝓕 g).integrable.norm
  have hM : Integrable (fun s => ‖s‖ ^ A * G s) := (𝓕 g).integrable_pow_mul volume A
  have hCont : Continuous (fun s => (1 + ‖s‖) ^ A * G s) :=
    ((continuous_const.add continuous_norm).pow _).mul (𝓕 g).continuous.norm
  refine ((hI.add hM).const_mul ((2 : ℝ) ^ A)).mono'
    hCont.aestronglyMeasurable (Eventually.of_forall fun s => ?_)
  rw [Real.norm_of_nonneg (by positivity)]
  change (1 + ‖s‖) ^ A * G s ≤ (2 : ℝ) ^ A * (G s + ‖s‖ ^ A * G s)
  rw [← one_add_mul, ← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
  by_cases h : ‖s‖ ≤ 1
  · exact (pow_le_pow_left₀ (by positivity) (by linarith only [h] : 1 + ‖s‖ ≤ 2) A).trans
      (le_mul_of_one_le_right (by positivity) (le_add_of_nonneg_right (by positivity)))
  · have h' : 1 + ‖s‖ ≤ 2 * ‖s‖ := by linarith only [lt_of_not_ge h]
    have hPow := pow_le_pow_left₀ (by positivity : 0 ≤ 1 + ‖s‖) h' A
    rw [mul_pow] at hPow
    exact hPow.trans (mul_le_mul_of_nonneg_left
      (le_add_of_nonneg_left (by norm_num : (0 : ℝ) ≤ 1)) (by positivity))

/-- Fourier inversion separates all coupled exponent coordinates in the actual weight. -/
theorem logWindow_fourier_separation {k : ℕ} (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (x : Scale) (Y y : Fin k → ℝ) (hY : ∀ i, 0 < Y i) (hy : ∀ i, 0 < y i) :
    g (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) =
      ∫ s : EuclideanSpace ℝ (Fin k), logWindowFourierAmplitude g x Y s *
        ∏ i, mellinBoxPhase (logWindowMellinHeight x s i) (y i) := by
  have hInv : (𝓕⁻ (𝓕 g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) :
      𝓢(EuclideanSpace ℝ (Fin k), ℂ)) = g := FourierTransform.fourierInv_fourier_eq g
  conv_lhs => rw [← hInv, SchwartzMap.fourierInv_coe, Real.fourierInv_eq']
  apply integral_congr_ae
  exact Eventually.of_forall fun s => by
    simp only [logWindowFourierAmplitude, mellinBoxPhase, e, smul_eq_mul, ← Complex.exp_sum]
    conv_lhs => rw [mul_comm]
    conv_rhs => rw [mul_assoc, ← Complex.exp_add]
    congr 2
    have hTheta (i : Fin k) :
        roughAtomScale x (Y i * y i) = roughAtomScale x (Y i) + Real.log (y i) / Real.log x.X := by
      unfold roughAtomScale
      rw [Real.log_mul (hY i).ne' (hy i).ne', add_div]
    rw [PiLp.inner_apply]
    simp only [Real.inner_apply, hTheta, logWindowMellinHeight]
    push_cast
    have hSum :
        (∑ i, (2 : ℂ) * (Real.pi : ℂ) * ((s i : ℂ) / (Real.log x.X : ℂ)) *
          (Real.log (y i) : ℂ) * Complex.I) =
          (2 : ℂ) * (Real.pi : ℂ) * (∑ i, (s i : ℂ) *
            ((Real.log (y i) : ℂ) / (Real.log x.X : ℂ))) * Complex.I := by
      rw [Finset.mul_sum, Finset.sum_mul]
      exact Finset.sum_congr rfl (fun _ _ => by ring)
    rw [hSum]
    simp only [mul_add, Finset.sum_add_distrib]
    ring
/-- Control the Fourier tail outside radius R by a weighted integral of the full transform. -/
theorem integral_logWindowFourier_tail_le {k : ℕ} (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (A : ℕ) {R : ℝ} (hR : 0 ≤ R) :
    (∫ s in {s : EuclideanSpace ℝ (Fin k) | R < ‖s‖}, ‖(𝓕 g) s‖) ≤
      (∫ s : EuclideanSpace ℝ (Fin k), (1 + ‖s‖) ^ A * ‖(𝓕 g) s‖) / (1 + R) ^ A := by
  let T : Set (EuclideanSpace ℝ (Fin k)) := {s | R < ‖s‖}
  let N (s : EuclideanSpace ℝ (Fin k)) := ‖(𝓕 g) s‖
  let M (s : EuclideanSpace ℝ (Fin k)) := (1 + ‖s‖) ^ A * N s / (1 + R) ^ A
  have hMeas : MeasurableSet T := measurableSet_lt measurable_const continuous_norm.measurable
  have hN : Integrable N := (𝓕 g).integrable.norm
  have hM : Integrable M := (integrable_logWindowFourier_moment g A).div_const _
  calc
    _ ≤ ∫ s in T, M s := by
      refine setIntegral_mono_on hN.integrableOn hM.integrableOn hMeas fun s hs => ?_
      have hS : R < ‖s‖ := hs
      have hDenom : 0 < (1 + R) ^ A := by positivity
      exact (le_div_iff₀ hDenom).mpr (by
        change N s * (1 + R) ^ A ≤ (1 + ‖s‖) ^ A * N s
        rw [mul_comm (N s)]
        exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) (by linarith only [hS]) _) (norm_nonneg _))
    _ ≤ ∫ s : EuclideanSpace ℝ (Fin k), M s := by
      exact setIntegral_le_integral hM (Eventually.of_forall fun _ => by dsimp only [M, N]; positivity)
    _ = _ := by simp only [M, N, integral_div]
/-- The shift of a Mellin height depends continuously on the Fourier variable. -/
private theorem continuous_logWindowMellinHeight {k : ℕ} (x : Scale) (i : Fin k) :
    Continuous (fun s : EuclideanSpace ℝ (Fin k) => logWindowMellinHeight x s i) :=
  Continuous.const_mul ((EuclideanSpace.proj i).continuous.div_const _) _
/-- The Mellin phase shifted by a log-window frequency is jointly measurable. -/
private theorem measurable_shiftedMellinPhase {k : ℕ} (x : Scale) (i : Fin k) :
    Measurable (fun p : EuclideanSpace ℝ (Fin k) × (Fin k → ℝ) =>
      mellinBoxPhase (logWindowMellinHeight x p.1 i) (p.2 i)) := by
  unfold mellinBoxPhase
  exact Complex.continuous_exp.measurable.comp
    ((Complex.measurable_ofReal.comp (((continuous_logWindowMellinHeight x i).measurable.comp measurable_fst).mul
      (Real.measurable_log.comp ((measurable_pi_apply i).comp measurable_snd)))).mul_const _)
/-- Express the log-window box integral as a Fourier superposition of products with shifted Mellin phases. -/
private theorem productBox_logWindow_fourier_separation {k : ℕ}
    (ν : Fin k → Measure ℝ) [∀ i, SigmaFinite (ν i)] (w : Fin k → ℝ → ℂ)
    (hw : ∀ i, Measurable (w i)) (hW : ∀ i, Integrable (w i) (ν i))
    (hPos : ∀ i, ∀ᵐ y ∂ν i, 0 < y) (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (x : Scale) (Y : Fin k → ℝ) (hY : ∀ i, 0 < Y i)
    {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} (hψ : SmoothBoxWeight bounds ψ) (v : ℝ) :
    (∫ y : Fin k → ℝ, (∏ i, w i (y i)) * ψ (∏ i, y i) * e (v * ∏ i, y i) *
      g (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) ∂Measure.pi ν) =
      ∫ s : EuclideanSpace ℝ (Fin k), logWindowFourierAmplitude g x Y s *
        productBoxIntegral ν (fun i u => w i u * mellinBoxPhase (logWindowMellinHeight x s i) u) ψ v := by
  let H := logWindowFourierAmplitude g x Y
  let Q (s : EuclideanSpace ℝ (Fin k)) (i : Fin k) (u : ℝ) :=
    mellinBoxPhase (logWindowMellinHeight x s i) u
  let U (y : Fin k → ℝ) := ∏ i, y i
  let P (y : Fin k → ℝ) := (∏ i, w i (y i)) * ψ (U y) * e (v * U y)
  let F (s : EuclideanSpace ℝ (Fin k)) (y : Fin k → ℝ) := H s * P y * ∏ i, Q s i (y i)
  have hH : Measurable H := (continuous_logWindowFourierAmplitude g x Y).measurable
  have hK (u : ℝ) : ‖ψ u‖ ≤ max 1 (bounds 0) :=
    (by simpa only [iteratedDeriv_zero] using hψ.2.2 0 u : ‖ψ u‖ ≤ bounds 0).trans (le_max_right _ _)
  have hP : Measurable P := by
    have hU : Measurable U := Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
    have hProd : Measurable (fun y : Fin k → ℝ => ∏ i, w i (y i)) :=
      Finset.measurable_fun_prod _ (fun i _ => (hw i).comp (measurable_pi_apply i))
    have hE : Continuous e := by unfold e; fun_prop
    exact (hProd.mul (hψ.1.continuous.measurable.comp hU)).mul (hE.measurable.comp (hU.const_mul _))
  have hWNorm : Integrable (fun y : Fin k → ℝ => ∏ i, ‖w i (y i)‖) (Measure.pi ν) :=
    Integrable.fintype_prod (fun i => (hW i).norm)
  have hF : Integrable (Function.uncurry F) (volume.prod (Measure.pi ν)) := by
    refine ((𝓕 g).integrable.norm.mul_prod (hWNorm.mul_const (max 1 (bounds 0)))).mono' ?_
      (Eventually.of_forall fun p => ?_)
    · exact (((hH.comp measurable_fst).mul (hP.comp measurable_snd)).mul
        (Finset.measurable_fun_prod _ (fun i _ => measurable_shiftedMellinPhase x i))).aestronglyMeasurable
    · change ‖H p.1 * P p.2 * ∏ i, Q p.1 i (p.2 i)‖ ≤
        ‖(𝓕 g) p.1‖ * ((∏ i, ‖w i (p.2 i)‖) * max 1 (bounds 0))
      simp only [H, P, Q, norm_mul, norm_prod, norm_shiftedMellinPhase, norm_exponentialPhase,
        norm_logWindowFourierAmplitude, mul_one, Finset.prod_const_one]
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hK _) (by positivity)) (norm_nonneg _)
  have hTerm (s : EuclideanSpace ℝ (Fin k)) :
      H s * productBoxIntegral ν (fun i u => w i u * Q s i u) ψ v =
        ∫ y : Fin k → ℝ, F s y ∂Measure.pi ν := by
    unfold productBoxIntegral
    rw [← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only [Finset.prod_mul_distrib, F, P, U]
    ring
  change _ = ∫ s : EuclideanSpace ℝ (Fin k), H s * productBoxIntegral ν (fun i u => w i u * Q s i u) ψ v
  simp_rw [hTerm]
  rw [integral_integral_swap hF]
  have hAE : ∀ᵐ y : Fin k → ℝ ∂Measure.pi ν, ∀ i, 0 < y i :=
    Filter.eventually_all.2 (fun i => Measure.tendsto_eval_ae_ae.eventually (hPos i))
  apply integral_congr_ae
  filter_upwards [hAE] with y hy
  change P y * g (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) = _
  rw [logWindow_fourier_separation g x Y y hY hy, ← integral_const_mul]
  exact integral_congr_ae (Eventually.of_forall fun s => by simp only [F]; ring)
/-- Multiplying two Mellin phases at one coordinate adds their heights. -/
private theorem mul_mellinBoxPhase (s t y : ℝ) :
    mellinBoxPhase s y * mellinBoxPhase t y = mellinBoxPhase (s + t) y := by
  unfold mellinBoxPhase
  rw [← Complex.exp_add]
  congr 1
  push_cast
  ring

/-- Separate the true exponent window and product kernel into a Fourier integral of Mellin boxes. -/
theorem productBox_integral_eq_schwartz_mellin {k : ℕ}
    (ν : Fin k → Measure ℝ) [∀ i, SigmaFinite (ν i)] (w : Fin k → ℝ → ℂ)
    (hw : ∀ i, Measurable (w i)) (hW : ∀ i, Integrable (w i) (ν i))
    (hPos : ∀ i, ∀ᵐ y ∂ν i, 0 < y) (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (x : Scale) (Y : Fin k → ℝ) (hY : ∀ i, 0 < Y i)
    {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} (hψ : SmoothBoxWeight bounds ψ) (v : ℝ) :
    (∫ y : Fin k → ℝ, (∏ i, w i (y i)) * ψ (∏ i, y i) * e (v * ∏ i, y i) *
      g (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) ∂Measure.pi ν) =
        (1 / (2 * (Real.pi : ℂ))) *
          ∫ s : EuclideanSpace ℝ (Fin k), logWindowFourierAmplitude g x Y s *
            fullMellinBox ψ (fun t => ∏ i, mellinBoxCoordinate (ν i) (w i)
              (t + logWindowMellinHeight x s i)) v := by
  rw [productBox_logWindow_fourier_separation ν w hw hW hPos g x Y hY hψ v]
  let C : ℂ := 1 / (2 * (Real.pi : ℂ))
  rw [← integral_const_mul]
  refine integral_congr_ae (Eventually.of_forall fun s => ?_)
  let W (i : Fin k) (u : ℝ) := w i u * mellinBoxPhase (logWindowMellinHeight x s i) u
  have hWMeas (i : Fin k) : Measurable (W i) := by
    unfold W mellinBoxPhase
    exact (hw i).mul (Complex.continuous_exp.measurable.comp
      ((Complex.measurable_ofReal.comp (Real.measurable_log.const_mul _)).mul_const _))
  have hWInt (i : Fin k) : Integrable (W i) (ν i) :=
    (hW i).norm.mono' (hWMeas i).aestronglyMeasurable (Eventually.of_forall fun u => by
      simp only [W, norm_mul, norm_shiftedMellinPhase, mul_one, le_rfl])
  change logWindowFourierAmplitude g x Y s * productBoxIntegral ν W ψ v = _
  rw [productBoxIntegral, productBox_integral_eq_fullMellinBox hψ ν W hWMeas hWInt hPos]
  rw [mul_left_comm (logWindowFourierAmplitude g x Y s)]
  apply congrArg (fun F => C * (logWindowFourierAmplitude g x Y s * fullMellinBox ψ F v))
  funext t
  apply Finset.prod_congr rfl
  intro i _
  simp only [W, mellinBoxCoordinate, mul_assoc, mul_mellinBoxPhase, add_comm t]

end LeanGoldbach
