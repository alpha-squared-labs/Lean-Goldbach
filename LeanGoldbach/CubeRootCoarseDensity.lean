/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootActualConvolution
import LeanGoldbach.CubeRootExponentDensity

/-! Scale-independent bounds for the densities over the full addend interval. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
/-- The continuous tuple density vanishes at products at most one under the coordinate cutoff hypotheses. -/
private theorem cubeRootContinuousTupleDensity_eq_zero_of_le_one (x : Scale) {k : ℕ}
    (cutoff : Fin (k + 1) → ℝ) (hCut : ∀ i, 1 < cutoff i)
    (weight : (Fin (k + 1) → ℝ) → ℝ) {u : ℝ} (hu : u ≤ 1) :
    cubeRootContinuousTupleDensity x cutoff weight u = 0 := by
  let i₀ : Fin (k + 1) := 0
  let ν (i : Fin k) := groupedContinuousCoordinate x (cutoff (i₀.succAbove i))
  let hFinite (i : Fin k) := finite_groupedContinuousCoordinate x _ (hCut (i₀.succAbove i))
  have hCoord (i : Fin k) : ∀ᵐ t ∂ν i, 1 ≤ t :=
    (ae_cutoff_lt_groupedContinuousCoordinate x (zero_lt_one.trans (hCut (i₀.succAbove i)))).mono
      (fun _ ht => (hCut (i₀.succAbove i)).le.trans ht.le)
  have hAll : ∀ᵐ t ∂Measure.pi ν, ∀ i, 1 ≤ t i :=
    Filter.eventually_all.mpr (fun i => Measure.tendsto_eval_ae_ae.eventually (hCoord i))
  unfold cubeRootContinuousTupleDensity
  refine (integral_congr_ae (g := fun _ => (0 : ℝ)) ?_).trans (integral_zero _ _)
  filter_upwards [hAll] with t ht
  let a := ∏ i, t i
  let v := u / a
  have ha : 1 ≤ a := Finset.one_le_prod₀ (fun i _ => ht i)
  have hv : v ≤ 1 := (div_le_one (zero_lt_one.trans_le ha)).mpr (hu.trans ha)
  have hDensity : groupedContinuousCoordinateDensity x (cutoff i₀) v = 0 := by
    unfold groupedContinuousCoordinateDensity
    by_cases h : v ∈ Set.Icc 1 (x.X * x.log ^ 2)
    · rw [Set.indicator_of_mem h, hv.antisymm h.1, Real.log_one, div_zero, Real.toNNReal_zero]
    · exact Set.indicator_of_notMem h _
  change a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i₀) v : ℝ) *
    weight (i₀.insertNth v t)) = 0
  simp only [hDensity, NNReal.coe_zero, zero_mul, mul_zero]

/-- A positive exponent cutoff makes the harmonic coordinates uniformly
bounded. The factor depending on the scale is the original damping. -/
private theorem cubeRootContinuousTupleDensity_coarse {k : ℕ} {ζ : ℝ} (hζ : 0 < ζ)
    (exponent : Fin (k + 1) → ℝ) (hExponent : ∀ i, ζ ≤ exponent i)
    (W : (Fin (k + 1) → ℝ) → ℝ) (hW : Continuous W) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u : ℝ),
      |cubeRootContinuousTupleDensity x (fun i => x.X ^ exponent i)
        (fun t =>
          let n := ∏ i, t i
          Real.log n * (x.damping n * roughProductWindow x n) * W (fun i => roughAtomScale x (t i))) u| ≤
        C * dampedPositiveDensity x u := by
  let K : Set (Fin (k + 1) → ℝ) := Set.Icc (fun _ => 0) (fun _ => 5)
  let B : Set (Fin k → ℝ) := Set.Icc (fun _ => 0) (fun _ => 1)
  have hB : IsCompact B := isCompact_Icc
  have hK : IsCompact K := isCompact_Icc
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn hW.continuousOn
  let D := (ζ / 5)⁻¹
  let A := max 0 M * D ^ (k + 1)
  have hD : 0 ≤ D := inv_nonneg.mpr (by positivity)
  have hA : 0 ≤ A := mul_nonneg (le_max_left _ _) (pow_nonneg hD _)
  have hC : 0 ≤ A * volume.real B := mul_nonneg hA measureReal_nonneg
  refine ⟨A * volume.real B, hC, fun x u => ?_⟩
  let cutoff (i : Fin (k + 1)) := x.X ^ exponent i
  have hX : 1 < x.X := by linarith only [x.two_le]
  have hX₀ : 0 < x.X := zero_lt_one.trans hX
  have hCut (i : Fin (k + 1)) : 1 < cutoff i :=
    Real.one_lt_rpow hX (hζ.trans_le (hExponent i))
  by_cases hu : 1 < u
  · have hMeas : Measurable (fun t : Fin (k + 1) → ℝ => W (fun i => roughAtomScale x (t i))) :=
      hW.measurable.comp (Measurable.of_eval (fun i =>
        (Real.measurable_log.comp (measurable_pi_apply i)).div_const _))
    have hf : Measurable (fun n : ℝ => x.damping n * roughProductWindow x n) := by
      apply Continuous.measurable
      unfold Scale.damping roughProductWindow
      fun_prop
    change |cubeRootContinuousTupleDensity x cutoff _ u| ≤ _
    rw [cubeRootContinuousTupleDensity_eq_exponentIntegral x cutoff hMeas hf hu]
    by_cases hTop : x.X * x.log ^ 2 ≤ u
    · rw [roughProductWindow_zero_of_ge x hTop, mul_zero, zero_mul, abs_zero]
      exact mul_nonneg hC (dampedPositiveDensity_nonneg x u)
    have hu₀ := zero_lt_one.trans hu
    let s := roughAtomScale x u
    have hs := roughAtomScale_mem_Icc x ⟨hu.le, (lt_of_not_ge hTop).le⟩
    have hs₅ : Real.log u ≤ 5 * Real.log x.X :=
      (div_le_iff₀ (Real.log_pos hX)).mp hs.2
    have hPow : u ^ (ζ / 5) ≤ x.X ^ ζ := by
      rw [Real.rpow_def_of_pos hu₀, Real.rpow_def_of_pos hX₀]
      apply Real.exp_le_exp.mpr
      calc
        _ ≤ (5 * Real.log x.X) * (ζ / 5) := mul_le_mul_of_nonneg_right hs₅ (by positivity)
        _ = _ := by ring
    let i₀ : Fin (k + 1) := 0
    let t (v : Fin k → ℝ) : Fin (k + 1) → ℝ := i₀.insertNth (1 - ∑ i, v i) v
    let q (v : Fin k → ℝ) (i : Fin (k + 1)) := cubeRootExponentCoordinateWeight x (cutoff i) u (t v i)
    let G (v : Fin k → ℝ) := W (fun i => s * t v i) * ∏ i, q v i
    have hAt (v : Fin k → ℝ) (hNZ : G v ≠ 0) : v ∈ B ∧ ‖G v‖ ≤ A := by
      have hLower (i : Fin (k + 1)) : ζ / 5 < t v i := by
        by_contra! h
        have hBelow := ((Real.strictMono_rpow_of_base_gt_one hu).monotone h).trans
          (hPow.trans (Real.rpow_le_rpow_of_exponent_le hX.le (hExponent i)))
        have hZero : q v i = 0 :=
          cubeRootExponentCoordinateWeight_eq_zero_of_le_cutoff x (zero_lt_one.trans (hCut i)) hBelow
        exact hNZ (by simp only [G, Finset.prod_eq_zero (Finset.mem_univ i) hZero, mul_zero])
      have ht₀ (i : Fin (k + 1)) : 0 ≤ t v i := (div_nonneg hζ.le (by norm_num)).trans (hLower i).le
      have hSum : ∑ i, t v i = 1 := by
        rw [i₀.sum_univ_succAbove]
        simp only [t, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove, sub_add_cancel]
      have ht₁ (i : Fin (k + 1)) : t v i ≤ 1 :=
        (Finset.single_le_sum (f := t v) (fun j _ => ht₀ j) (Finset.mem_univ i)).trans_eq hSum
      refine ⟨⟨fun i => ?_, fun i => ?_⟩, ?_⟩
      · simpa only [t, Fin.insertNth_apply_succAbove] using ht₀ (i₀.succAbove i)
      · simpa only [t, Fin.insertNth_apply_succAbove] using ht₁ (i₀.succAbove i)
      have hAbs : (fun i => s * t v i) ∈ K :=
        ⟨fun i => mul_nonneg hs.1 (ht₀ i), fun i => (mul_le_of_le_one_right hs.1 (ht₁ i)).trans hs.2⟩
      have hq (i : Fin (k + 1)) := cubeRootExponentCoordinateWeight_mem_Icc x (cutoff i) (θ := t v i) hu
      have hq₀ (i : Fin (k + 1)) : 0 ≤ q v i := (hq i).1
      have hq₁ (i : Fin (k + 1)) : q v i ≤ D := by
        have h := (hq i).2
        rw [max_eq_right (inv_nonneg.mpr (ht₀ i))] at h
        have hBase : 0 < ζ / 5 := by positivity
        exact h.trans ((inv_le_inv₀ (hBase.trans (hLower i)) hBase).mpr (hLower i).le)
      have hProd : (∏ i : Fin (k + 1), q v i) ≤ D ^ (k + 1) := by
        simpa only [Finset.prod_const, Finset.card_univ, Fintype.card_fin] using
          Finset.prod_le_prod₀ (s := Finset.univ) (fun i _ => hq₀ i) (fun i _ => hq₁ i)
      change ‖W (fun i => s * t v i) * ∏ i, q v i‖ ≤ A
      rw [norm_mul, Real.norm_of_nonneg (Finset.prod_nonneg (fun i _ => hq₀ i))]
      exact mul_le_mul ((hM _ hAbs).trans (le_max_right _ _)) hProd
        (Finset.prod_nonneg (fun i _ => hq₀ i)) (le_max_left _ _)
    have hG : ‖∫ v, G v‖ ≤ A * volume.real B := by
      rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (fun v hv =>
        not_not.mp (mt (fun h => (hAt v h).1) hv))]
      exact norm_setIntegral_le_of_norm_le_const hB.measure_lt_top (fun v _ => by
        by_cases h : G v = 0
        · simpa only [h, norm_zero] using hA
        · exact (hAt v h).2)
    have hScale (θ : ℝ) : roughAtomScale x (u ^ θ) = s * θ := by
      dsimp only [s, roughAtomScale]
      rw [Real.log_rpow hu₀]
      ring
    simp_rw [hScale]
    change |x.damping u * roughProductWindow x u * ∫ v, G v| ≤ _
    have hDamp : 0 ≤ x.damping u := Real.exp_nonneg _
    have hWindow : 0 ≤ roughProductWindow x u := Real.smoothTransition.nonneg _
    have hWindow₁ : roughProductWindow x u ≤ 1 := Real.smoothTransition.le_one _
    rw [dampedPositiveDensity, ite_eq_left hu₀, abs_mul, abs_of_nonneg
      (mul_nonneg hDamp hWindow), ← Real.norm_eq_abs]
    calc
      _ ≤ (x.damping u * roughProductWindow x u) * (A * volume.real B) :=
        mul_le_mul_of_nonneg_left hG (mul_nonneg hDamp hWindow)
      _ ≤ _ := by
        rw [mul_comm (A * volume.real B)]
        exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hDamp hWindow₁) hC
  · rw [cubeRootContinuousTupleDensity_eq_zero_of_le_one x cutoff hCut _ (le_of_not_gt hu), abs_zero]
    exact mul_nonneg hC (dampedPositiveDensity_nonneg x u)
/-- A finite sum of densities with global damped bounds again admits a global damped bound. -/
private theorem coarseDensity_finsetSum {ι : Type*} (S : Finset ι) (d : ι → Scale → ℝ → ℝ)
    (h : ∀ i ∈ S, ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u : ℝ),
      |d i x u| ≤ C * dampedPositiveDensity x u) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u : ℝ), |∑ i ∈ S, d i x u| ≤ C * dampedPositiveDensity x u := by
  classical
  choose C hC hBound using h
  refine ⟨∑ i ∈ S.attach, C i i.property, Finset.sum_nonneg (fun i _ => hC i i.property), fun x u => ?_⟩
  rw [← Finset.sum_attach S (fun i => d i x u), Finset.sum_mul]
  exact (abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum (fun i _ => hBound i i.property x u))
/-- Globally bound the logarithmic density by a constant multiple of the damped positive density. -/
theorem cubeRootLogDensity_coarse_bound {c : CubeRootCase} (p : CubeRootParameters c) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u : ℝ),
      |cubeRootLogDensity x p u| ≤ C * dampedPositiveDensity x u := by
  unfold cubeRootLogDensity
  apply coarseDensity_finsetSum
  intro k hk
  cases k with
  | zero => exact ⟨0, le_rfl, fun _ _ => by simp [cubeRootDensityAtArity]⟩
  | succ k =>
    obtain ⟨C, hC, hBound⟩ := cubeRootContinuousTupleDensity_coarse (k := k) p.roughExponent_pos
      (fun _ => p.roughExponent) (fun _ => le_rfl) (cubeRootLogWindow p) (contDiff_cubeRootLogWindow p _).continuous
    refine ⟨C, hC, fun x u => ?_⟩
    have hWeight : cubeRootLogTupleWeight x p (k := k + 1) = fun t =>
        let n := ∏ i, t i
        Real.log n * (x.damping n * roughProductWindow x n) * cubeRootLogWindow p (fun i => roughAtomScale x (t i)) := by
      funext t
      unfold cubeRootLogTupleWeight cubeRootLogWindow
      ring
    simpa only [cubeRootDensityAtArity, hWeight] using hBound x u
/-- Globally bound a smooth signed window density by the damped positive reference. -/
theorem cubeRootWindowDensity_coarse_bound {c : CubeRootCase} (p : CubeRootParameters c)
    (part : RoughLogPart) (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hW : ∀ k, ContDiff ℝ ∞ (window k (fun _ => 1))) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u : ℝ),
      |cubeRootWindowDensity x p part window u| ≤ C * dampedPositiveDensity x u := by
  unfold cubeRootWindowDensity
  apply coarseDensity_finsetSum
  intro k hk
  cases k with
  | zero => exact ⟨0, le_rfl, fun _ _ => by simp [cubeRootDensityAtArity]⟩
  | succ k =>
    let W := cubeRootPartLogWindow p part (window (k+1) (fun _ => 1))
    obtain ⟨C, hC, hBound⟩ := cubeRootContinuousTupleDensity_coarse (k := k) p.roughExponent_pos
      (fun _ => p.roughExponent) (fun _ => le_rfl) W (contDiff_cubeRootPartLogWindow p part _ (hW _)).continuous
    refine ⟨C, hC, fun x u => ?_⟩
    have hWeight : cubeRootWindowTupleWeight x p part window (fun _ : Fin (k + 1) => 1) = fun t =>
        let n := ∏ i, t i
        Real.log n * (x.damping n * roughProductWindow x n) * W (fun i => roughAtomScale x (t i)) := by
      funext t
      dsimp only [cubeRootWindowTupleWeight, cubeRootPartTupleWeight, W, cubeRootPartLogWindow]
      rw [cubeRootPartition_weight_eq_smooth p]
      ring
    simpa only [cubeRootDensityAtArity, hWeight] using hBound x u
/-- Globally bound the compensation density of a mark by the damped positive reference. -/
theorem cubeRootMarkedDensity_coarse_bound {c : CubeRootCase} (p : CubeRootParameters c)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (hMark : ∀ k I, ContDiff ℝ ∞ (mark k I)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u : ℝ),
      |cubeRootMarkedDensity x p mark u| ≤ C * dampedPositiveDensity x u := by
  unfold cubeRootMarkedDensity
  apply coarseDensity_finsetSum
  intro k hk
  apply coarseDensity_finsetSum
  intro I hI
  cases k with
  | zero => exact ⟨0, le_rfl, fun _ _ => by simp [cubeRootDensityAtArity]⟩
  | succ k =>
    let exponent (i : Fin (k + 1)) := if i ∈ I then p.roughExponent else p.compensationRoughExponent
    have hExponent (i : Fin (k + 1)) : p.roughExponent ≤ exponent i := by
      unfold exponent
      split_ifs
      · exact le_rfl
      · exact p.compensationRoughExponent_bounds.1.le
    let W (θ : Fin (k + 1) → ℝ) :=
      cubeRootDeletionProduct p θ * cubeRootMarkedMultiplier p mark I (fun _ => 1) θ / ((k + 1).factorial : ℝ)
    have hW : Continuous W := ((contDiff_cubeRootDeletionProduct p (k + 1)).mul
      (contDiff_cubeRootMarkedMultiplier p mark I (fun _ => 1) (hMark _ _))).continuous.div_const _
    obtain ⟨C, hC, hBound⟩ := cubeRootContinuousTupleDensity_coarse p.roughExponent_pos exponent hExponent W hW
    refine ⟨C, hC, fun x u => ?_⟩
    have hWeight : cubeRootMarkedTupleWeight x p mark I (fun _ => 1) = fun t =>
        let n := ∏ i, t i
        Real.log n * (x.damping n * roughProductWindow x n) * W (fun i => roughAtomScale x (t i)) := by
      funext t
      dsimp only [cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight, W]
      ring
    rw [cubeRootDensityAtArity, hWeight]
    exact hBound x u

/-- The same coarse bound controls both orientations and both boundary
products in the actual comparison, on the entire real line. -/
theorem cubeRootMarkedAdjustmentDensity_coarse_bound {c : CubeRootCase} {ι κ : Type*}
    (p : CubeRootParameters c) (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ)
    (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u v : ℝ),
      |cubeRootMarkedAdjustmentDensity x p pos neg u v| ≤
        C * (dampedPositiveDensity x u * dampedPositiveDensity x v) := by
  classical
  let I := (cubeRootMarkedComparison p pos neg).crossIndices
  let U (i : (ι × κ) ⊕ Bool) (x : Scale) := (cubeRootMarkedCrossDensities x p pos neg i).1
  let V (i : (ι × κ) ⊕ Bool) (x : Scale) := (cubeRootMarkedCrossDensities x p pos neg i).2
  let Bound (f : Scale → ℝ → ℝ) : Prop :=
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (u : ℝ), |f x u| ≤ C * dampedPositiveDensity x u
  have hPosMark (i : ι) (hi : i ∈ pos.modes) :=
    cubeRootMarkedDensity_coarse_bound p (pos.mark i) (hPos.1 i hi).2
  have hNegMark (i : κ) (hi : i ∈ neg.modes) :=
    cubeRootMarkedDensity_coarse_bound p (neg.mark i) (hNeg.1 i hi).2
  have hPairs : ∀ i ∈ I, Bound (U i) ∧ Bound (V i) := by
    rintro (⟨i, j⟩ | b) hi
    · have hij : i ∈ pos.modes ∧ j ∈ neg.modes := by
        simpa only [I, CubeRootComparison.crossIndices, cubeRootMarkedComparison, inl_mem_disjSum, mem_product] using hi
      simp only [U, V, cubeRootMarkedCrossDensities]
      split_ifs
      · exact ⟨hPosMark i hij.1, cubeRootWindowDensity_coarse_bound p .negative _ (fun k => (hNeg.1 j hij.2).1 k _)⟩
      · exact ⟨hNegMark j hij.2, cubeRootWindowDensity_coarse_bound p .positive _ (fun k => (hPos.1 i hij.1).1 k _)⟩
    · cases b
      · exact ⟨coarseDensity_finsetSum _ _ hPosMark,
          cubeRootWindowDensity_coarse_bound p .negative neg.boundary (fun k => hNeg.2 k _)⟩
      · exact ⟨coarseDensity_finsetSum _ _ hNegMark,
          cubeRootWindowDensity_coarse_bound p .positive pos.boundary (fun k => hPos.2 k _)⟩
  obtain ⟨A, _, hLog⟩ := cubeRootLogDensity_coarse_bound p
  choose C hC hU using (fun i hi => (hPairs i hi).1)
  choose D hD hV using (fun i hi => (hPairs i hi).2)
  let B := ∑ i ∈ I.attach, C i i.property * D i i.property
  have hB : 0 ≤ B := Finset.sum_nonneg (fun i _ => mul_nonneg (hC i i.property) (hD i i.property))
  refine ⟨A ^ 2 + 2 * B, by positivity, fun x u v => ?_⟩
  let base := dampedPositiveDensity x u * dampedPositiveDensity x v
  have hProd {a b C₁ C₂ : ℝ} (ha : |a| ≤ C₁ * dampedPositiveDensity x u)
      (hb : |b| ≤ C₂ * dampedPositiveDensity x v) : |a * b| ≤ (C₁ * C₂) * base := by
    rw [abs_mul]
    calc
      _ ≤ (C₁ * dampedPositiveDensity x u) * (C₂ * dampedPositiveDensity x v) :=
        mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha)
      _ = _ := by unfold base; ring
  have hSum : |∑ i ∈ I, U i x u * V i x v| ≤ B * base := by
    unfold B
    rw [← Finset.sum_attach I (fun i => U i x u * V i x v), Finset.sum_mul]
    exact (abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum (fun i _ =>
      hProd (hU i i.property x u) (hV i i.property x v)))
  change |cubeRootLogDensity x p u * cubeRootLogDensity x p v + 2 * ∑ i ∈ I, U i x u * V i x v| ≤
    (A ^ 2 + 2 * B) * base
  calc
    _ ≤ |cubeRootLogDensity x p u * cubeRootLogDensity x p v| + |2 * ∑ i ∈ I, U i x u * V i x v| :=
      abs_add_le ..
    _ ≤ (A * A) * base + 2 * (B * base) := by
      rw [abs_mul (2 : ℝ), abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
      exact add_le_add (hProd (hLog x u) (hLog x v)) (mul_le_mul_of_nonneg_left hSum (by norm_num))
    _ = _ := by ring

end LeanGoldbach
