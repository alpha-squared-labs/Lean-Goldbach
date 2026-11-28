/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootDensity
import LeanGoldbach.CubeRootWindowDensityPartition

/-! The pointwise central budget for the actual signed comparison. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase} {ι κ : Type*}

/-- Apply the per-row bounds at both addends because each selected compensation
occupies the first factor. Selection uses the nominal bounds and the cost uses
the enlarged bounds. The boundary loss includes the coefficient two. -/
theorem cubeRootMarkedAdjustmentDensity_le_of_rowBounds (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ) {u v lower σ τ boundaryLoss : ℝ}
    (hPos : ∀ t ∈ ({u, v} : Set ℝ), ∀ i ∈ pos.modes,
      cubeRootWindowDensity x p .positive (pos.window i) t ≤ (pos.modeDensityBound i + τ) * dampedPositiveDensity x t ∧
      cubeRootMarkedDensity x p (pos.mark i) t ≤ (pos.markDensityBound i + τ) * dampedPositiveDensity x t)
    (hNeg : ∀ t ∈ ({u, v} : Set ℝ), ∀ j ∈ neg.modes,
      cubeRootWindowDensity x p .negative (neg.window j) t ≤ (neg.modeDensityBound j + τ) * dampedPositiveDensity x t ∧
      cubeRootMarkedDensity x p (neg.mark j) t ≤ (neg.markDensityBound j + τ) * dampedPositiveDensity x t)
    (hLog : ∀ t ∈ ({u, v} : Set ℝ), |cubeRootLogDensity x p t| ≤
      (max ((∑ i ∈ pos.modes, pos.modeDensityBound i) - lower) (∑ j ∈ neg.modes, neg.modeDensityBound j) + σ) *
        dampedPositiveDensity x t)
    (hBoundary : 2 * (((∑ i ∈ pos.modes, cubeRootMarkedDensity x p (pos.mark i) u) *
          cubeRootWindowDensity x p .negative neg.boundary v) +
        ((∑ j ∈ neg.modes, cubeRootMarkedDensity x p (neg.mark j) u) *
          cubeRootWindowDensity x p .positive pos.boundary v)) ≤
      boundaryLoss * (dampedPositiveDensity x u * dampedPositiveDensity x v)) :
    cubeRootMarkedAdjustmentDensity x p pos neg u v ≤
      ((max ((∑ i ∈ pos.modes, pos.modeDensityBound i) - lower) (∑ j ∈ neg.modes, neg.modeDensityBound j) + σ) ^ 2 +
        2 * cubeRootPairedCompensation pos.modes neg.modes pos.modeDensityBound pos.markDensityBound
          neg.modeDensityBound neg.markDensityBound (fun i => pos.modeDensityBound i + τ)
          (fun i => pos.markDensityBound i + τ) (fun j => neg.modeDensityBound j + τ)
          (fun j => neg.markDensityBound j + τ) + boundaryLoss) *
        (dampedPositiveDensity x u * dampedPositiveDensity x v) := by
  let base := dampedPositiveDensity x u * dampedPositiveDensity x v
  let M := max ((∑ i ∈ pos.modes, pos.modeDensityBound i) - lower) (∑ j ∈ neg.modes, neg.modeDensityBound j)
  let C := cubeRootPairedCompensation pos.modes neg.modes pos.modeDensityBound pos.markDensityBound
    neg.modeDensityBound neg.markDensityBound (fun i => pos.modeDensityBound i + τ)
    (fun i => pos.markDensityBound i + τ) (fun j => neg.modeDensityBound j + τ)
    (fun j => neg.markDensityBound j + τ)
  let D (k : (ι × κ) ⊕ Bool) :=
    (cubeRootMarkedCrossDensities x p pos neg k).1 u * (cubeRootMarkedCrossDensities x p pos neg k).2 v
  have hu : u ∈ ({u, v} : Set ℝ) := by simp
  have hv : v ∈ ({u, v} : Set ℝ) := by simp
  have hProd {a b A B : ℝ} (ha₀ : 0 ≤ a) (hb₀ : 0 ≤ b)
      (ha : a ≤ A * dampedPositiveDensity x u) (hb : b ≤ B * dampedPositiveDensity x v) :
      a * b ≤ A * B * base := by
    calc
      _ ≤ (A * dampedPositiveDensity x u) * (B * dampedPositiveDensity x v) :=
        mul_le_mul ha hb hb₀ (ha₀.trans ha)
      _ = _ := by unfold base; ring
  have hSquare : cubeRootLogDensity x p u * cubeRootLogDensity x p v ≤ (M + σ) ^ 2 * base := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul, pow_two]
    exact hProd (abs_nonneg _) (abs_nonneg _) (hLog u hu) (hLog v hv)
  have hPair : (∑ i ∈ pos.modes, ∑ j ∈ neg.modes, D (.inl (i, j))) ≤ C * base := by
    unfold C cubeRootPairedCompensation
    simp only [Finset.sum_mul]
    refine Finset.sum_le_sum (fun i hi => Finset.sum_le_sum (fun j hj => ?_))
    simp only [D, cubeRootMarkedCrossDensities, cubeRootModePairProduct]
    split_ifs with h
    · exact hProd (cubeRootMarkedDensity_nonneg x p _ (pos.mark_nonneg i) u)
        (cubeRootWindowDensity_nonneg x p .negative _ (fun k => neg.window_nonneg j k _) v)
        (hPos u hu i hi).2 (hNeg v hv j hj).1
    · rw [mul_comm (pos.modeDensityBound i + τ) (neg.markDensityBound j + τ)]
      exact hProd (cubeRootMarkedDensity_nonneg x p _ (neg.mark_nonneg j) u)
        (cubeRootWindowDensity_nonneg x p .positive _ (fun k => pos.window_nonneg i k _) v)
        (hNeg u hu j hj).2 (hPos v hv i hi).1
  have hEdge : 2 * (D (.inr false) + D (.inr true)) ≤ boundaryLoss * base := hBoundary
  calc
    _ = cubeRootLogDensity x p u * cubeRootLogDensity x p v +
          2 * (∑ i ∈ pos.modes, ∑ j ∈ neg.modes, D (.inl (i, j))) +
          2 * (D (.inr false) + D (.inr true)) := by
      change _ + 2 * ∑ k ∈ (pos.modes ×ˢ neg.modes).disjSum (Finset.univ : Finset Bool), D k = _
      rw [Finset.sum_disjSum, Finset.sum_product, Fintype.sum_bool]
      ring
    _ ≤ (M + σ) ^ 2 * base + 2 * (C * base) + boundaryLoss * base :=
      add_le_add (add_le_add hSquare (mul_le_mul_of_nonneg_left hPair (by norm_num))) hEdge
    _ = _ := by
      change _ = ((M + σ) ^ 2 + 2 * C + boundaryLoss) * base
      ring

end LeanGoldbach
