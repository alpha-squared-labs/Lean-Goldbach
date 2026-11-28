/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootActualMajor
import LeanGoldbach.CubeRootTupleFourierDensity

/-! Real densities for the actual signed kernel in the cumulative comparison. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff FourierTransform

namespace LeanGoldbach

variable {c : CubeRootCase} {ι κ : Type*}
/-- A finite sum of densities has Fourier transform equal to the sum of their transforms. -/
theorem CubeRootFourierDensity.finsetSum {α : Type*} (S : Finset α) (d : α → ℝ → ℝ)
    (F : α → ℝ → ℂ) (h : ∀ i ∈ S, CubeRootFourierDensity (d i) (F i)) :
    CubeRootFourierDensity (fun u => ∑ i ∈ S, d i u) (fun β => ∑ i ∈ S, F i β) := by
  classical
  refine ⟨integrable_finsetSum S (fun i hi => (h i hi).integrable), ?_, ?_⟩
  · choose B hB using (fun (i : α) (hi : i ∈ S) => (h i hi).bounded)
    refine ⟨∑ i ∈ S.attach, B i i.property, fun u => ?_⟩
    rw [← sum_attach S (fun i => d i u)]
    exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun i _ => hB i i.property u))
  · intro β
    rw [Real.fourierInv_eq_fourier_neg, Real.fourier_eq]
    simp only [Complex.ofReal_sum, Finset.smul_sum]
    rw [integral_finsetSum S]
    · exact sum_congr rfl (fun i hi => by rw [(h i hi).reference, Real.fourierInv_eq_fourier_neg, Real.fourier_eq])
    · intro i hi
      exact (Real.fourierIntegral_convergent_iff (-β)).mpr (Complex.ofRealCLM.integrable_comp (h i hi).integrable)

/-- Extend the continuous tuple density to all arities by assigning zero to arity zero. -/
def cubeRootDensityAtArity (x : Scale) : {k : ℕ} → (Fin k → ℝ) → ((Fin k → ℝ) → ℝ) → ℝ → ℝ
  | 0, _, _, _ => 0
  | _ + 1, cutoff, weight, u => cubeRootContinuousTupleDensity x cutoff weight u
/-- At positive arity, with cutoffs above one and a measurable weight continuous on the coordinate box, the tuple density has the continuous tuple reference as its Fourier transform. -/
private theorem cubeRootDensityAtArity_data (x : Scale) {k : ℕ} (hk : 1 ≤ k) (cutoff : Fin k → ℝ)
    {weight : (Fin k → ℝ) → ℝ} (hCut : ∀ i, 1 < cutoff i) (hMeas : Measurable weight)
    (hCont : ContinuousOn weight (Set.univ.pi (fun _ => Set.Icc 1 (x.X * x.log^2)))) :
    CubeRootFourierDensity (cubeRootDensityAtArity x cutoff weight) (cubeRootContinuousTupleReference x cutoff weight) := by
  cases k with
  | zero => omega
  | succ k =>
    apply cubeRootContinuousTuple_fourierDensity x cutoff hCut hMeas
    exact hCont.mono (fun t ht i _ => ⟨ht.1 i, ht.2 i⟩)
/-- Sum the continuous logarithmic tuple densities over the allowed arities. -/
def cubeRootLogDensity (x : Scale) (p : CubeRootParameters c) (u : ℝ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, cubeRootDensityAtArity x (fun _ : Fin k => x.X ^ p.roughExponent)
    (cubeRootLogTupleWeight x p) u
/-- Density of the selected sign of the tuple expansion after applying the specified windows. -/
def cubeRootWindowDensity (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (u : ℝ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, cubeRootDensityAtArity x (fun _ : Fin k => x.X ^ p.roughExponent)
    (cubeRootWindowTupleWeight x p part window (fun _ => 1)) u
/-- Compensation density summed over tuple arities and allowed sets of marked coordinates. -/
def cubeRootMarkedDensity (x : Scale) (p : CubeRootParameters c)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (u : ℝ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ I ∈ groupedMarkSets k .compensation,
    cubeRootDensityAtArity x (cubeRootMarkedCutoff x p p.compensationRoughExponent I)
      (cubeRootMarkedTupleWeight x p mark I (fun _ => 1)) u
/-- The Fourier transform of the logarithmic density is the continuous logarithmic reference. -/
theorem cubeRootLogDensity_fourier (x : Scale) (p : CubeRootParameters c) :
    CubeRootFourierDensity (cubeRootLogDensity x p) (cubeRootLogContinuousReference x p) := by
  apply CubeRootFourierDensity.finsetSum
  intro k hk
  exact cubeRootDensityAtArity_data x (mem_Icc.mp hk).1 _ (fun _ => Real.one_lt_rpow
    (by linarith only [x.two_le]) p.roughExponent_pos) (measurable_cubeRootLogTupleWeight x p k)
    (continuousOn_cubeRootLogTupleWeight_of_pos x p (fun t ht i => zero_lt_one.trans_le (ht i (Set.mem_univ i)).1))
/-- The Fourier transform of the windowed density is the continuous reference for that window. -/
theorem cubeRootWindowDensity_fourier (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (hW : ∀ k, ContDiff ℝ ∞ (window k (fun _ => 1))) :
    CubeRootFourierDensity (cubeRootWindowDensity x p part window) (cubeRootWindowContinuousReference x p part window) := by
  apply CubeRootFourierDensity.finsetSum
  intro k hk
  exact cubeRootDensityAtArity_data x (mem_Icc.mp hk).1 _ (fun _ => Real.one_lt_rpow
    (by linarith only [x.two_le]) p.roughExponent_pos)
    (measurable_cubeRootWindowTupleWeight x p part _ (hW k).continuous.measurable)
    (continuousOn_cubeRootWindowTupleWeight x p part _ window (hW k))
/-- The Fourier transform of the compensation density is the reference with the marked prime cutoff. -/
theorem cubeRootMarkedDensity_fourier (x : Scale) (p : CubeRootParameters c)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (hW : ∀ k I, ContDiff ℝ ∞ (mark k I)) :
    CubeRootFourierDensity (cubeRootMarkedDensity x p mark) (cubeRootMarkedContinuousReference x p p.compensationRoughExponent mark) := by
  apply CubeRootFourierDensity.finsetSum
  intro k hk
  apply CubeRootFourierDensity.finsetSum
  intro I _
  have hCut (i : Fin k) : 1 < cubeRootMarkedCutoff x p p.compensationRoughExponent I i := by
    apply Real.one_lt_rpow (by linarith only [x.two_le])
    split_ifs <;> first | exact p.roughExponent_pos | exact p.roughExponent_pos.trans p.compensationRoughExponent_bounds.1
  exact cubeRootDensityAtArity_data x (mem_Icc.mp hk).1 _ hCut
    (measurable_cubeRootMarkedTupleWeight x p I _ (hW k I).continuous.measurable)
    (continuousOn_cubeRootMarkedTupleWeight x p _ I mark (hW k I))

/-- Use the same orientation of each marked pair and both boundary terms as the major-arc kernel. -/
def cubeRootMarkedCrossDensities (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) : (ι × κ) ⊕ Bool → (ℝ → ℝ) × (ℝ → ℝ)
  | .inl (i, j) =>
    if pos.markDensityBound i * neg.modeDensityBound j ≤ pos.modeDensityBound i * neg.markDensityBound j then
      (cubeRootMarkedDensity x p (pos.mark i), cubeRootWindowDensity x p .negative (neg.window j))
    else (cubeRootMarkedDensity x p (neg.mark j), cubeRootWindowDensity x p .positive (pos.window i))
  | .inr false => (fun u => ∑ i ∈ pos.modes, cubeRootMarkedDensity x p (pos.mark i) u,
      cubeRootWindowDensity x p .negative neg.boundary)
  | .inr true => (fun u => ∑ j ∈ neg.modes, cubeRootMarkedDensity x p (neg.mark j) u,
      cubeRootWindowDensity x p .positive pos.boundary)
/-- Identify both Fourier transforms for each pair of densities used in a marked cross term. -/
private theorem cubeRootMarkedCrossDensities_fourier (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) :
    ∀ k ∈ (cubeRootMarkedComparison p pos neg).crossIndices,
      CubeRootFourierDensity (cubeRootMarkedCrossDensities x p pos neg k).1 (fun β => (cubeRootMarkedCrossContinuousReferences p pos neg k).1 x β) ∧
      CubeRootFourierDensity (cubeRootMarkedCrossDensities x p pos neg k).2 (fun β => (cubeRootMarkedCrossContinuousReferences p pos neg k).2 x β) := by
  have hP (i : ι) (hi : i ∈ pos.modes) := cubeRootMarkedDensity_fourier x p (pos.mark i) (hPos.1 i hi).2
  have hN (j : κ) (hj : j ∈ neg.modes) := cubeRootMarkedDensity_fourier x p (neg.mark j) (hNeg.1 j hj).2
  rintro (⟨i,j⟩ | b) hk
  · have h : i ∈ pos.modes ∧ j ∈ neg.modes := by
      simpa only [CubeRootComparison.crossIndices, cubeRootMarkedComparison, inl_mem_disjSum, mem_product] using hk
    simp only [cubeRootMarkedCrossDensities, cubeRootMarkedCrossContinuousReferences]
    split_ifs
    · exact ⟨hP i h.1, cubeRootWindowDensity_fourier x p .negative _ (fun k => (hNeg.1 j h.2).1 k _)⟩
    · exact ⟨hN j h.2, cubeRootWindowDensity_fourier x p .positive _ (fun k => (hPos.1 i h.1).1 k _)⟩
  · cases b
    · exact ⟨CubeRootFourierDensity.finsetSum _ _ _ hP, cubeRootWindowDensity_fourier x p .negative _ (fun k => hNeg.2 k _)⟩
    · exact ⟨CubeRootFourierDensity.finsetSum _ _ _ hN, cubeRootWindowDensity_fourier x p .positive _ (fun k => hPos.2 k _)⟩
/-- Evaluate the signed comparison convolution at the real centre using the selected cross densities. -/
def cubeRootMarkedConvolution (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (n : ℝ) : ℝ :=
  cubeRootSignedConvolution x (cubeRootLogDensity x p)
    (fun u v => ∑ k ∈ (cubeRootMarkedComparison p pos neg).crossIndices,
      (cubeRootMarkedCrossDensities x p pos neg k).1 u * (cubeRootMarkedCrossDensities x p pos neg k).2 v) n
/-- The two-variable correction consists of the product of log densities plus twice the sum of the marked cross products. -/
def cubeRootMarkedAdjustmentDensity (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (u v : ℝ) : ℝ :=
  cubeRootLogDensity x p u * cubeRootLogDensity x p v +
    2 * ∑ k ∈ (cubeRootMarkedComparison p pos neg).crossIndices,
      (cubeRootMarkedCrossDensities x p pos neg k).1 u * (cubeRootMarkedCrossDensities x p pos neg k).2 v

/-- Bound the adjustment density almost everywhere by the product of the damped base densities times one minus the retained fraction, allowing an additional coarse loss outside the central interval. -/
structure CubeRootMarkedDensityBounds (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (n retained coarse : ℝ) : Prop where
  full : ∀ᵐ u : ℝ, cubeRootMarkedAdjustmentDensity x p pos neg u (n - u) ≤
    (1 - retained + coarse) * (dampedPositiveDensity x u * dampedPositiveDensity x (n - u))
  central : ∀ᵐ u : ℝ, u ∈ Set.Icc (x.X / x.log ^ 8) (n - x.X / x.log ^ 8) →
    cubeRootMarkedAdjustmentDensity x p pos neg u (n - u) ≤
      (1 - retained) * (dampedPositiveDensity x u * dampedPositiveDensity x (n - u))
/-- Lower-bound the marked convolution by the retained main term with an explicit loss from its two endpoints. -/
theorem CubeRootMarkedDensityBounds.convolution_lower {x : Scale} {p : CubeRootParameters c}
    {pos : CubeRootMarkedSide ι} {neg : CubeRootMarkedSide κ} {n retained coarse : ℝ}
    (h : CubeRootMarkedDensityBounds x p pos neg n retained coarse) (hPos : pos.SmoothWeights)
    (hNeg : neg.SmoothWeights) (hn : 0 ≤ n) (hCoarse : 0 ≤ coarse) :
    retained * (n * x.damping n) - 2 * coarse * (x.X / x.log ^ 8) ≤ cubeRootMarkedConvolution x p pos neg n := by
  have hPair := cubeRootMarkedCrossDensities_fourier x p pos neg hPos hNeg
  have hProd {d₁ d₂ : ℝ → ℝ} {F G : ℝ → ℂ} (h₁ : CubeRootFourierDensity d₁ F) (h₂ : CubeRootFourierDensity d₂ G) :
      Integrable (fun u => d₁ u * d₂ (n - u)) := by
    obtain ⟨B, hB⟩ := h₂.bounded
    refine h₁.integrable.mul_bdd (h₂.integrable.aestronglyMeasurable.comp_measurePreserving
      ((volume : Measure ℝ).measurePreserving_sub_left n)) (c := B) ?_
    exact Filter.Eventually.of_forall (fun u => hB (n-u))
  have hX := x.two_le
  exact cubeRootSignedConvolution_lower_of_central x hn (div_nonneg (by linarith only [hX]) (by positivity)) hCoarse
    (hProd (cubeRootLogDensity_fourier x p) (cubeRootLogDensity_fourier x p))
    (integrable_finsetSum _ (fun k hk => hProd (hPair k hk).1 (hPair k hk).2)) h.full h.central

/-- In a dyadic range the two additive end errors cost an arbitrarily small
fraction of n exp(-n/X), for any fixed coarse density bound. -/
theorem eventually_cubeRootMarkedEndpoints_le (coarse : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ Y : ℝ, ∀ x : Scale, Y ≤ x.X → ∀ n : ℝ, x.X ≤ n → n ≤ 2 * x.X →
      2 * coarse * (x.X / x.log ^ 8) ≤ ε * (n * x.damping n) := by
  have hLog : Filter.Tendsto (fun X : ℝ => Real.log (2 * X)) Filter.atTop Filter.atTop :=
    Real.tendsto_log_atTop.comp (Filter.tendsto_id.const_mul_atTop (by norm_num : (0 : ℝ) < 2))
  have hLim := ((tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 8)).comp hLog).const_mul (2 * coarse)
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp (hLim.eventually_lt_const
    (by simpa only [mul_zero] using mul_pos hε (Real.exp_pos (-2))))
  refine ⟨Y, fun x hx n hn hTop => ?_⟩
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hLogPos : 0 < x.log := Real.log_pos (by linarith only [x.two_le])
  have hSmall : 2 * coarse * (x.log ^ 8)⁻¹ ≤ ε * Real.exp (-2) := by
    have ht := (hY x.X hx).le
    change 2 * coarse * (x.log ^ (-(8 : ℝ))) ≤ _ at ht
    simpa only [Real.rpow_neg hLogPos.le, Real.rpow_ofNat] using ht
  have hDamp : Real.exp (-2) ≤ x.damping n := by
    apply Real.exp_le_exp.mpr
    rw [le_div_iff₀ hX]
    linarith only [hTop]
  calc
    _ = x.X * (2 * coarse * (x.log ^ 8)⁻¹) := by ring
    _ ≤ x.X * (ε * Real.exp (-2)) := mul_le_mul_of_nonneg_left hSmall hX.le
    _ = ε * (x.X * Real.exp (-2)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul hn hDamp (Real.exp_nonneg _) (hX.le.trans hn)) hε.le

/-- At each natural centre the real part of the marked major-kernel coefficient equals the signed convolution, including both boundary compensations. -/
theorem cubeRootMarkedMajorKernel_coefficient_eq_convolution (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) (N : ℕ) :
    (majorArcContinuousCoefficient (cubeRootMarkedMajorKernel p pos neg x) N).re =
      cubeRootMarkedConvolution x p pos neg N := by
  let m := cubeRootMarkedComparison p pos neg
  let D := cubeRootMarkedCrossDensities x p pos neg
  let F := cubeRootMarkedCrossContinuousReferences p pos neg
  have hT := cubeRootLogDensity_fourier x p
  have hPair := cubeRootMarkedCrossDensities_fourier x p pos neg hPos hNeg
  have hData {f : ℝ → ℝ} {g : ℝ → ℂ} (h : CubeRootFourierDensity f g) :
      Integrable f ∧ ∃ C : ℝ, ∀ᵐ u, |f u| ≤ C :=
    ⟨h.integrable, h.bounded.choose, Filter.Eventually.of_forall h.bounded.choose_spec⟩
  rw [cubeRootMarkedConvolution, ← majorArcContinuousCoefficient_re_signed_density x m.crossIndices N (hData hT)
    (fun k hk => hData (hPair k hk).1) (fun k hk => hData (hPair k hk).2)]
  congr 2
  ext β
  change mangoldtReference x 1 β ^ 2 - (cubeRootLogContinuousReference x p β ^ 2 +
    2 * ∑ k ∈ m.crossIndices, (F k).1 x β * (F k).2 x β) = _
  rw [hT.reference, show mangoldtReference x 1 β = 1 / laplaceZ x β by simp [mangoldtReference, gaussPrincipal]]
  congr 3
  exact sum_congr rfl (fun k hk => congrArg₂ (· * ·) ((hPair k hk).1.reference β) ((hPair k hk).2.reference β))

end LeanGoldbach
