/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootReduction
import LeanGoldbach.CubeRootDirectDensity
import LeanGoldbach.CubeRootWindowDensityPartition

/-! The window [1/5, 2/5] leaves no nonzero central tuple in the signed comparison. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
namespace TwoFifths
/-- At saving 1/10 the strict central interval has equal endpoints, so it contains no coordinate. -/
private theorem noCentralCoordinate (p : CubeRootParameters .savingOneTenth) {v : ℝ}
    (hv : v ∈ Set.Ioo p.width p.lower) : False := by
  have hw : p.width = p.lower := by
    norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower,
      CubeRootCase.endpoint]
  rw [hw] at hv
  exact lt_asymm hv.1 hv.2
/-- Each signed part of the arithmetic comparison vanishes throughout the central logarithmic window. -/
private theorem partCoefficient_eq_zero (x : Scale) (p : CubeRootParameters .savingOneTenth)
    (part : RoughLogPart) (n : ℕ) (hn : 1 < (n : ℝ))
    (hScale : |Real.log (n : ℝ) / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootPartCoefficient x p part n = 0 := by
  unfold cubeRootPartCoefficient cubeRootWindowCoefficient
  refine sum_eq_zero fun k hk => sum_eq_zero fun j _ => sum_eq_zero fun a ha => ?_
  let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
  have hProduct : (∏ i, t i) = (n : ℝ) := by
    dsimp only [t]
    rw [← Nat.cast_prod]
    exact congrArg (fun m : ℕ => (m : ℝ)) (mem_filter.mp ha).2
  have hPositive (i : Fin k) : 1 ≤ t i := by
    have hp := (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
    change (1 : ℝ) ≤ ((a i ^ j i : ℕ) : ℝ)
    exact_mod_cast (show (1 : ℕ) ≤ a i ^ j i from one_le_pow₀ hp.one_lt.le)
  have hWeight : cubeRootPartTupleWeight x p part t = 0 := by
    by_contra hnz
    have hActive := lt_of_le_of_ne (cubeRootPartTupleWeight_nonneg x p part t (hProduct.symm ▸ hn.le))
      (fun h => hnz h.symm)
    have hCoords := (cubeRootActiveTuple_coordinates x p part t hProduct hn hPositive hScale hActive).2.2.2
    exact noCentralCoordinate p (hCoords ⟨0, (mem_Icc.mp hk).1⟩)
  change (cubeRootPartTupleWeight x p part t * _) * 1 = 0
  rw [hWeight, zero_mul, zero_mul]
/-- Each signed continuous window density with unit weights vanishes in the central window. -/
private theorem windowDensity_eq_zero (x : Scale) (p : CubeRootParameters .savingOneTenth)
    (part : RoughLogPart) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (fun _ _ _ => 1) u = 0 := by
  refine le_antisymm ?_ (cubeRootWindowDensity_nonneg x p part _ (fun _ _ => zero_le_one) u)
  unfold cubeRootWindowDensity
  refine sum_nonpos fun k _ => ?_
  cases k with
  | zero => exact le_rfl
  | succ k =>
    have h := cubeRootWindowTupleDensity_le_of_activeSimplexCover x p part (k := k)
      (fun _ _ _ => 1) contDiff_const (fun _ => zero_le_one) hu hScale
      (K := ∅) isCompact_empty (by simp) (by simp) (C := 0) le_rfl
      (fun _ hCoords _ _ _ _ _ => (noCentralCoordinate p (hCoords 0)).elim)
    simpa only [cubeRootDensityAtArity, zero_mul, mul_zero] using h
/-- The combined logarithmic density vanishes throughout the central window. -/
private theorem logDensity_eq_zero (x : Scale) (p : CubeRootParameters .savingOneTenth)
    {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootLogDensity x p u = 0 := by
  rw [cubeRootLogDensity_eq_window_parts, windowDensity_eq_zero x p .positive hu hScale,
    windowDensity_eq_zero x p .negative hu hScale, sub_self]

/-- The full signed weight is held in the boundary windows. There are no central modes. -/
private def emptyMarkedSide : CubeRootMarkedSide ℕ where
  modes := ∅
  window := fun _ _ _ _ => 0
  boundary := fun _ _ _ => 1
  mark := fun _ _ _ _ => 0
  window_nonneg := fun _ _ _ _ => le_rfl
  boundary_nonneg := fun _ _ _ => zero_le_one
  mark_nonneg := fun _ _ _ _ => le_rfl
  partition := fun _ _ _ => by simp
  measurable_window := fun _ _ _ => measurable_const
  measurable_boundary := fun _ _ => measurable_const
  measurable_mark := fun _ _ _ => measurable_const
  modeDensityBound := fun _ => 0
  markDensityBound := fun _ => 0
/-- The empty marking on both sides satisfies the discrete coverage, density and sampling estimates. -/
private theorem markedEstimates (p : CubeRootParameters .savingOneTenth) :
    CubeRootMarkedEstimates p emptyMarkedSide emptyMarkedSide := by
  have hWeights : emptyMarkedSide.HasSamplingWeights p :=
    ⟨fun _ _ _ _ => contDiff_const, fun _ _ => contDiff_const, fun _ _ => .zero⟩
  obtain ⟨Y, hY, hScale⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨hWeights, hWeights, ⟨Y, hY, ?_⟩, ?_⟩
  · intro x n hx hn hTop _
    obtain ⟨hn, hLog⟩ := hScale x n hx hn hTop
    apply cubeRootMarkedComparison_centralCover_of_boundary_zero
    · simp [emptyMarkedSide]
    · simp [emptyMarkedSide]
    · exact partCoefficient_eq_zero x p .positive n hn hLog
  · obtain ⟨C, hC, hCoarse⟩ := cubeRootMarkedAdjustmentDensity_coarse_bound p
      emptyMarkedSide emptyMarkedSide hWeights.smooth hWeights.smooth
    have hRetained : (cubeRootMarkedComparison p emptyMarkedSide emptyMarkedSide).retention 0 = 1 := by
      simp [CubeRootComparison.retention, cubeRootMarkedComparison, cubeRootRetention, cubeRootPairCost,
        emptyMarkedSide]
    refine ⟨0, 1 / 8, C, le_rfl, by norm_num, hC, ?_, Y, ?_⟩
    · rw [hRetained]
      norm_num [CubeRootCase.retention, CubeRootCase.threshold, CubeRootCase.certifiedRetention]
    · intro x hx N _ hTop _
      constructor
      · refine Filter.Eventually.of_forall fun u => (le_abs_self _).trans ((hCoarse x u (N - u)).trans ?_)
        rw [hRetained]
        exact mul_le_mul_of_nonneg_right (by linarith)
          (mul_nonneg (dampedPositiveDensity_nonneg x _) (dampedPositiveDensity_nonneg x _))
      · refine Filter.Eventually.of_forall fun u hu => ?_
        have hEnd : 0 ≤ x.X / x.log ^ 8 := div_nonneg (by linarith only [x.two_le]) (by positivity)
        have huTop : u ≤ 2 * x.X := hu.2.trans ((sub_le_self _ hEnd).trans hTop)
        obtain ⟨huOne, huLog⟩ := hScale x u hx hu.1 huTop
        have hAdjust : cubeRootMarkedAdjustmentDensity x p emptyMarkedSide emptyMarkedSide u (N - u) = 0 := by
          simp [cubeRootMarkedAdjustmentDensity, CubeRootComparison.crossIndices, cubeRootMarkedComparison,
            cubeRootMarkedCrossDensities, emptyMarkedSide, logDensity_eq_zero x p huOne huLog]
        rw [hAdjust, hRetained]
        exact mul_nonneg (by norm_num)
          (mul_nonneg (dampedPositiveDensity_nonneg x _) (dampedPositiveDensity_nonneg x _))

/-- Under Dirichlet GRH, for every ε > 0, the number of even centres from 4 through X with weighted prime-pair count below 4/25 of the main term is O_ε(X^(2/5+ε)). -/
theorem lowRepresentationCount_bound (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (4 / 25) X : ℝ) ≤ C * X ^ (2 / 5 + ε) := by
  let gap : ℝ := min (1 / 10 ^ 6) (ε / 2)
  have hGap : 0 < gap := lt_min (by norm_num) (half_pos hε)
  have hSmall : gap < 1 / 100000 := (min_le_left _ _).trans_lt (by norm_num)
  let p : CubeRootParameters .savingOneTenth := ⟨gap, hGap, hSmall⟩
  have hExp : CubeRootCase.savingOneTenth.exponent = (2 / 5 : ℝ) := by
    norm_num [CubeRootCase.exponent, CubeRootCase.endpoint]
  simpa only [CubeRootCase.threshold, hExp] using
    ((markedEstimates p).certificate hGRH (cubeRootBilinearEstimate p)).lowRepresentationCount_bound
      ε hε (min_le_right _ _)

/-- Under Dirichlet GRH, for every ε > 0, the number of even integers from 4 through X with no representation as a sum of two primes is O_ε(X^(2/5+ε)). -/
theorem exceptionCount_bound (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X → (exceptionCount X : ℝ) ≤ C * X ^ (2 / 5 + ε) := by
  obtain ⟨C, hC, hBound⟩ := lowRepresentationCount_bound hGRH ε hε
  exact ⟨C, hC, fun X hX =>
    (Nat.cast_le.mpr (exceptionCount_le_lowRepresentationCountAt (4 / 25) (by norm_num) X)).trans
      (hBound X hX)⟩

end TwoFifths
end LeanGoldbach
