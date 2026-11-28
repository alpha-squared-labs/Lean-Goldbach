/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLongBlockSampling
import LeanGoldbach.CubeRootShortProductExpansion

/-! The first omission of the actual comparison logarithm, grouped by free quotient. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- Factors the long-block omission coefficient into its outer tuple and a rough cofactor contribution. -/
private theorem cubeRootLongBlockOmissionCoefficient_eq_factors (x : Scale) (p : CubeRootParameters c)
    (n : ℕ) (hn : n ≤ x.H0) (hCut : (n : ℝ) < (x.X ^ p.roughExponent) ^ (groupedMaxAtoms + 1)) :
    cubeRootLogCoefficientOfMultiplier x p (fun _ t => cubeRootLongBlockOmissionMultiplier p t) n =
      Real.log n * x.damping n * roughProductWindow x n *
      (∑ r ∈ range groupedMaxAtoms, (r.factorial : ℝ)⁻¹ *
        ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1,
          (cubeRootLongBlockOuterWeight x p a * cubeRootOmittedBlockWeight x p q.2) *
            cubeRootRoughWeight (x.X ^ p.roughExponent) q.2) := by
  rw [← cubeRootLongBlockAtoms_eq_roughCofactor x p groupedMaxAtoms n hCut]
  unfold cubeRootLogCoefficientOfMultiplier
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  let R := Real.log n * x.damping n * roughProductWindow x n
  let W (t : Fin k → ℕ) := cubeRootLongBlockOmissionMultiplier p (fun i => roughAtomScale x (t i))
  have hY : 1 ≤ x.X ^ p.roughExponent := Real.one_le_rpow (one_le_two.trans x.two_le) p.roughExponent_pos.le
  change _ = R * ((k.factorial : ℝ)⁻¹ * ∑ t ∈ orderedDivisorTuples k n,
    W t * ∏ i, cubeRootEulerAtom (x.X ^ p.roughExponent) (t i))
  rw [sum_orderedDivisorTuples_eq_roughAtomTuples x hY groupedMaxAtoms k n hn hCut
    (fun _ => x.X ^ p.roughExponent) (fun _ => le_rfl) W, ← mul_assoc R, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun a _ => by dsimp only [R, W]; ring
/-- Cofactor-window amplitude times the residual weight of the outer tuple. -/
def cubeRootLongBlockBaseWeight (x : Scale) (p : CubeRootParameters c) {r : ℕ}
    (a : Fin r → ℕ) (v : ℕ) : ℂ :=
  (roughCofactorWindowWeight x (cubeRootOmittedBlockWeight x p) (∏ i, a i) v *
    cubeRootLongBlockOuterWeight x p a : ℝ)
/-- For large scales the omission Fourier sum expands as rough sums over the outer atom tuples. -/
theorem eventually_cubeRootLongBlockOmissionSum_eq_rough (p : CubeRootParameters c) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ θ : Circle,
      cubeRootLogSumOfMultiplier x p (fun _ t => cubeRootLongBlockOmissionMultiplier p t) θ =
        ∑ r ∈ range groupedMaxAtoms, (r.factorial : ℂ)⁻¹ *
          ∑ a ∈ markedProductTuples r x.H0, cubeRootRoughSum x (x.X ^ p.roughExponent) (∏ i, a i)
            (cubeRootLongBlockBaseWeight x p a) θ := by
  obtain ⟨Y, hY, hCut⟩ := p.eventually_H0_lt_roughPower le_rfl
  refine ⟨Y, hY, fun x hx θ => ?_⟩
  let F (r : ℕ) (a : Fin r → ℕ) (v : ℕ) :=
    let n := (∏ i, a i) * v
    (cubeRootRoughWeight (x.X ^ p.roughExponent) v : ℂ) * cubeRootLongBlockBaseWeight x p a v *
      (x.damping n : ℂ) * frequency n θ
  unfold cubeRootLogSumOfMultiplier
  calc
    _ = ∑ n ∈ Icc 1 x.H0, ∑ r ∈ range groupedMaxAtoms, (r.factorial : ℂ)⁻¹ *
        ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, F r a q.2 := by
      refine Finset.sum_congr rfl fun n hn => ?_
      have hN := (mem_Icc.mp hn).2
      rw [cubeRootLongBlockOmissionCoefficient_eq_factors x p n hN ((Nat.cast_le.mpr hN).trans_lt (hCut x hx))]
      simp only [Complex.ofReal_mul, Complex.ofReal_sum, Complex.ofReal_inv, Complex.ofReal_natCast,
        Finset.sum_mul, Finset.mul_sum]
      refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun q hq => Finset.sum_congr rfl fun a ha => ?_
      have hQ := (Nat.mem_divisorsAntidiagonal.mp hq).1
      have hA := (mem_orderedDivisorTuples.mp ha).2
      simp only [F, hA, hQ, cubeRootLongBlockBaseWeight, roughCofactorWindowWeight, Complex.ofReal_mul]
      ring
    _ = ∑ r ∈ range groupedMaxAtoms, (r.factorial : ℂ)⁻¹ *
        ∑ n ∈ Icc 1 x.H0, ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples r q.1, F r a q.2 := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun r _ => (Finset.mul_sum _ _ _).symm
    _ = _ := by
      refine Finset.sum_congr rfl fun r _ => congrArg (fun z : ℂ => (r.factorial : ℂ)⁻¹ * z) ?_
      rw [sum_frequency_markedProducts r x.H0 (F r)]
      rfl
/-- Part of the omission expansion with quotient above the long Type I cutoff. -/
def cubeRootLongBlockOmissionLongSum (s : DualHeightParameters) (x : Scale) (p : CubeRootParameters c)
    (θ : Circle) : ℂ :=
  ∑ r ∈ range groupedMaxAtoms, (r.factorial : ℂ)⁻¹ *
    ∑ a ∈ markedProductTuples r x.H0, cubeRootLongRoughSum x (x.X ^ p.roughExponent) (s.longTypeICutoff x)
      (∏ i, a i) (cubeRootLongBlockBaseWeight x p a) θ
/-- Part of the omission expansion with quotient below the long Type I cutoff. -/
def cubeRootLongBlockOmissionShortSum (s : DualHeightParameters) (x : Scale) (p : CubeRootParameters c)
    (θ : Circle) : ℂ :=
  ∑ r ∈ range groupedMaxAtoms, (r.factorial : ℂ)⁻¹ *
    ∑ a ∈ markedProductTuples r x.H0, cubeRootShortRoughSum x (x.X ^ p.roughExponent) (s.longTypeICutoff x)
      (∏ i, a i) (cubeRootLongBlockBaseWeight x p a) θ
/-- At sufficiently large scales the two quotient ranges recover the full omission sum. -/
theorem eventually_cubeRootLongBlockOmissionSum_eq_long_add_short (s : DualHeightParameters)
    (p : CubeRootParameters c) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ θ : Circle,
      cubeRootLogSumOfMultiplier x p (fun _ t => cubeRootLongBlockOmissionMultiplier p t) θ =
        cubeRootLongBlockOmissionLongSum s x p θ + cubeRootLongBlockOmissionShortSum s x p θ := by
  obtain ⟨Y, hY, hEq⟩ := eventually_cubeRootLongBlockOmissionSum_eq_rough p
  refine ⟨Y, hY, fun x hx θ => ?_⟩
  rw [hEq x hx θ, cubeRootLongBlockOmissionLongSum, cubeRootLongBlockOmissionShortSum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [← mul_add, ← Finset.sum_add_distrib]
  exact congrArg (fun z : ℂ => (r.factorial : ℂ)⁻¹ * z) (Finset.sum_congr rfl fun a _ =>
    cubeRootRoughSum_eq_long_add_short x (x.X ^ p.roughExponent) (s.longTypeICutoff x)
      (∏ i, a i) (cubeRootLongBlockBaseWeight x p a) θ)
/-- The omission weight on the outer tuple is uniformly bounded at fixed arity. -/
private theorem exists_abs_cubeRootLongBlockOuterWeight_le (p : CubeRootParameters c) (r : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : Scale) (a : Fin r → ℕ), |cubeRootLongBlockOuterWeight x p a| ≤ C := by
  obtain ⟨C, hC, hResidual⟩ := exists_abs_cubeRootLongBlockResidual_le p (univ : Finset (Fin r))
  refine ⟨C, hC, fun x a => ?_⟩
  unfold cubeRootLongBlockOuterWeight
  rw [abs_mul, Finset.abs_prod]
  have hProd : (∏ i, |cubeRootEulerAtom (x.X ^ p.roughExponent) (a i)|) ≤ 1 := by
    refine Finset.prod_le_one₀ (fun _ _ => abs_nonneg _) (fun i _ => ?_)
    simpa only [Complex.norm_real, Real.norm_eq_abs] using norm_cubeRootEulerAtom_le_one (x.X ^ p.roughExponent) (a i)
  exact (mul_le_of_le_one_right (abs_nonneg _) hProd).trans (hResidual _)
/-- The weight rejecting a short block lies between zero and one. -/
private theorem cubeRootOmittedBlockWeight_mem_Icc (p : CubeRootParameters c) (x : Scale) (n : ℕ) :
    cubeRootOmittedBlockWeight x p n ∈ Set.Icc 0 1 :=
  ⟨sub_nonneg.mpr (Real.smoothTransition.le_one _), sub_le_self _ (Real.smoothTransition.nonneg _)⟩
/-- The omission weight increases with the integer block product. -/
private theorem monotone_cubeRootOmittedBlockWeight (p : CubeRootParameters c) (x : Scale) :
    Monotone (cubeRootOmittedBlockWeight x p) :=
  fun _ _ hm => sub_le_sub_left (antitone_cubeRootBlockWindow_nat x p hm) 1
/-- A nonzero omission weight forces the block product to be at least X raised to the lower window exponent. -/
private theorem cubeRootOmittedBlockWeight_support (p : CubeRootParameters c) (x : Scale) (n : ℕ)
    (hn : cubeRootOmittedBlockWeight x p n ≠ 0) : x.X ^ p.lower ≤ (n : ℝ) := by
  have hWindow : p.lower + p.width / 3 < roughAtomScale x n := by
    apply lt_of_not_ge
    intro h
    exact hn (by simp only [cubeRootOmittedBlockWeight, cubeRootBlockWindow_eq_one p h, sub_self])
  have hn₀ : 0 < n := by
    by_contra! hn₀
    have hnZ : n = 0 := Nat.eq_zero_of_le_zero hn₀
    simp only [hnZ, Nat.cast_zero, roughAtomScale, Real.log_zero, zero_div] at hWindow
    unfold CubeRootParameters.lower at hWindow
    linarith [c.endpoint_bounds.1, p.width_bounds.1]
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  calc
    _ ≤ x.X ^ roughAtomScale x n := Real.rpow_le_rpow_of_exponent_le hX₁.le (by linarith [p.width_bounds.1])
    _ = _ := by
      unfold roughAtomScale
      rw [Real.rpow_def_of_pos hX, mul_div_cancel₀ _ (Real.log_pos hX₁).ne', Real.exp_log (Nat.cast_pos.mpr hn₀)]

/-- The true long-block omission with long free quotient is a Type I sum. -/
theorem hasDualHeightMeanSaving_cubeRootLongBlockOmissionLongSum (s : DualHeightParameters) (p : CubeRootParameters c) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootLongBlockOmissionLongSum s x p θ) := by
  unfold cubeRootLongBlockOmissionLongSum
  apply HasDualHeightMeanSaving.finsetSum
  intro r _
  obtain ⟨C, hC, hOuter⟩ := exists_abs_cubeRootLongBlockOuterWeight_le p r
  exact (hasDualHeightMeanSaving_longRoughProductWindow s (fun x => x.X ^ p.roughExponent)
    (fun x => cubeRootLongBlockOuterWeight x p) (fun x => cubeRootOmittedBlockWeight x p)
    hC hOuter (monotone_cubeRootOmittedBlockWeight p) (cubeRootOmittedBlockWeight_mem_Icc p)).const_mul _
/-- Reduces the mean saving for the omission sum to the contribution of short quotients. -/
theorem hasDualHeightMeanSaving_cubeRootLongBlockOmission_of_short (s : DualHeightParameters)
    (p : CubeRootParameters c) (hShort : HasDualHeightMeanSaving s (fun x θ => cubeRootLongBlockOmissionShortSum s x p θ)) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootLogSumOfMultiplier x p
      (fun _ t => cubeRootLongBlockOmissionMultiplier p t) θ) := by
  obtain ⟨Y, _, hEq⟩ := eventually_cubeRootLongBlockOmissionSum_eq_long_add_short s p
  exact ((hasDualHeightMeanSaving_cubeRootLongBlockOmissionLongSum s p).add hShort).congr_eventually
    ⟨Y, fun x hx θ => (hEq x hx θ).symm⟩
/-- The bilinear sampling estimate gives the required dual-height saving for the short-quotient sum. -/
theorem hasDualHeightMeanSaving_cubeRootLongBlockOmissionShortSum (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootLongBlockOmissionShortSum s x p θ) := by
  unfold cubeRootLongBlockOmissionShortSum
  apply HasDualHeightMeanSaving.finsetSum
  intro r _
  obtain ⟨C, hC, hOuter⟩ := exists_abs_cubeRootLongBlockOuterWeight_le p r
  exact (hasDualHeightMeanSaving_shortRoughProductWindow s p hδ hσ hBilinear p.compensationRoughExponent_bounds.1.le
    (fun x => cubeRootLongBlockOuterWeight x p) (fun x => cubeRootOmittedBlockWeight x p) hC hOuter
    (monotone_cubeRootOmittedBlockWeight p) (cubeRootOmittedBlockWeight_mem_Icc p)
    (cubeRootOmittedBlockWeight_support p)).const_mul _
/-- The full omission sum has the dual-height mean saving under the bilinear sampling hypotheses. -/
theorem hasDualHeightMeanSaving_cubeRootLongBlockOmission (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) :
    HasDualHeightMeanSaving s (fun x θ => cubeRootLogSumOfMultiplier x p
      (fun _ t => cubeRootLongBlockOmissionMultiplier p t) θ) :=
  hasDualHeightMeanSaving_cubeRootLongBlockOmission_of_short s p
    (hasDualHeightMeanSaving_cubeRootLongBlockOmissionShortSum s p hδ hσ hBilinear)
/-- Transfers the bilinear mean saving to the difference of the Mangoldt and truncated logarithmic signals. -/
theorem cubeRootLogDifference_hasDualHeightMeanSaving_of_bilinear (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) :
    HasDualHeightMeanSaving s (mangoldtSignal.sub (cubeRootLogSignal p)).value :=
  cubeRootLogDifference_hasDualHeightMeanSaving s p
    (hasDualHeightMeanSaving_cubeRootLongBlockOmission s p hδ hσ hBilinear)
    (hasDualHeightMeanSaving_cubeRootLogDeletionOmission s p hδ hσ hBilinear)

/-- Both omitted pieces are bounded for the same marked comparison used in
the cumulative certificate. -/
theorem cubeRootMarkedComparison_mainExclusion {ι κ : Type*} (s : DualHeightParameters)
    (p : CubeRootParameters c) (hδ : s.delta = p.delta) (hσ : s.sigma = p.sigma)
    (hBilinear : HasCubeRootBilinearEstimate s) (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) :
    let m := cubeRootMarkedComparison p pos neg
    HasDualHeightExclusion s (mangoldtSignal.sub m.comparisonSignal) (mangoldtSignal.add m.comparisonSignal) :=
  (cubeRootMarkedComparison p pos neg).mainExclusion_of_logOmissions s p
    (fun x θ => cubeRootMarkedComparison_value_eq p pos neg x θ)
    (hasDualHeightMeanSaving_cubeRootLongBlockOmission s p hδ hσ hBilinear)
    (hasDualHeightMeanSaving_cubeRootLogDeletionOmission s p hδ hσ hBilinear)

end LeanGoldbach
