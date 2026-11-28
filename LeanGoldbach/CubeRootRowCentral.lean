/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRowSmoothing
import LeanGoldbach.CubeRootCentralRowBounds
import LeanGoldbach.CubeRootWindowDensityPartition

/-! Combining the row and boundary densities at the two actual addends of a central convolution. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase} {ι κ : Type*}

/-- The direct windows partition their full side, leaving just its one boundary charge. -/
private theorem fullWindow_le {α} (x : Scale) (p : CubeRootParameters c) (s : CubeRootMarkedSide α)
    (hS : s.SmoothWeights) (part : RoughLogPart) {t u : ℝ}
    (hRow : ∀ i ∈ s.modes, cubeRootWindowDensity x p part (s.window i) u ≤
      (s.modeDensityBound i + t) * dampedPositiveDensity x u)
    (hEdge : cubeRootWindowDensity x p part s.boundary u ≤ t * dampedPositiveDensity x u) :
    cubeRootWindowDensity x p part (fun _ _ _ => 1) u ≤
      ((∑ i ∈ s.modes, s.modeDensityBound i) + (s.modes.card + 1 : ℝ)*t) * dampedPositiveDensity x u := by
  rw [CubeRootMarkedSide.windowDensity_partition x p s hS part u]
  refine (add_le_add (sum_le_sum hRow) hEdge).trans_eq ?_
  simp only [← Finset.sum_mul, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
  ring
/-- Sums the modewise upper bounds for marked densities with a common additive slack. -/
private theorem markSum_le {α : Type*} (x : Scale) (p : CubeRootParameters c) (s : CubeRootMarkedSide α) {t u : ℝ}
    (hs : ∀ i ∈ s.modes, cubeRootMarkedDensity x p (s.mark i) u ≤ (s.markDensityBound i+t) * dampedPositiveDensity x u) :
    (∑ i ∈ s.modes, cubeRootMarkedDensity x p (s.mark i) u) ≤
      (∑ i ∈ s.modes, (s.markDensityBound i+t)) * dampedPositiveDensity x u := by
  rw [Finset.sum_mul]
  exact sum_le_sum hs
/-- Bounds a product of the total marked density and a boundary contribution by their two density budgets. -/
private theorem boundaryProduct_le {α : Type*} (x : Scale) (p : CubeRootParameters c) (s : CubeRootMarkedSide α)
    {t u v e F : ℝ} (hF : (∑ i ∈ s.modes, cubeRootMarkedDensity x p (s.mark i) u) ≤ F*dampedPositiveDensity x u)
    (he : 0 ≤ e) (he' : e ≤ t*dampedPositiveDensity x v) :
    (∑ i ∈ s.modes, cubeRootMarkedDensity x p (s.mark i) u)*e ≤ (F*dampedPositiveDensity x u)*(t*dampedPositiveDensity x v) :=
  mul_le_mul hF he' he ((sum_nonneg (fun i _ => cubeRootMarkedDensity_nonneg x p _ (s.mark_nonneg i) u)).trans hF)

/-- A common smoothing error t on all direct windows, compensation weights and both
boundaries suffices. The quartic lower bound applies to the full negative density. -/
theorem cubeRootMarkedAdjustmentDensity_le_smoothedRowCost (x : Scale) (p : CubeRootParameters c)
    (P : CubeRootMarkedSide ι) (Q : CubeRootMarkedSide κ) (hP : P.SmoothWeights) (hQ : Q.SmoothWeights)
    {u v lower t : ℝ} (ht : 0 ≤ t)
    (hPos : ∀ z ∈ ({u,v} : Set ℝ),
      (∀ i ∈ P.modes, cubeRootWindowDensity x p .positive (P.window i) z ≤
        (P.modeDensityBound i+t)*dampedPositiveDensity x z ∧ cubeRootMarkedDensity x p (P.mark i) z ≤
        (P.markDensityBound i+t)*dampedPositiveDensity x z) ∧
      cubeRootWindowDensity x p .positive P.boundary z ≤ t*dampedPositiveDensity x z)
    (hNeg : ∀ z ∈ ({u,v} : Set ℝ),
      (∀ j ∈ Q.modes, cubeRootWindowDensity x p .negative (Q.window j) z ≤
        (Q.modeDensityBound j+t)*dampedPositiveDensity x z ∧ cubeRootMarkedDensity x p (Q.mark j) z ≤
        (Q.markDensityBound j+t)*dampedPositiveDensity x z) ∧
      cubeRootWindowDensity x p .negative Q.boundary z ≤ t*dampedPositiveDensity x z)
    (hLower : ∀ z ∈ ({u,v} : Set ℝ), lower*dampedPositiveDensity x z ≤
      cubeRootWindowDensity x p .negative (fun _ _ _ => 1) z) :
    cubeRootMarkedAdjustmentDensity x p P Q u v ≤
      cubeRootSmoothedRowCost P.modes Q.modes P.modeDensityBound P.markDensityBound
        Q.modeDensityBound Q.markDensityBound lower t *
          (dampedPositiveDensity x u * dampedPositiveDensity x v) := by
  let a := ∑ i ∈ P.modes, (P.markDensityBound i+t)
  let b := ∑ j ∈ Q.modes, (Q.markDensityBound j+t)
  apply cubeRootMarkedAdjustmentDensity_le_of_rowBounds x p P Q (lower := lower)
    (σ := (P.modes.card + Q.modes.card + 1 : ℝ)*t) (τ := t) (boundaryLoss := 2*t*(a+b))
    (fun z hz => (hPos z hz).1) (fun z hz => (hNeg z hz).1)
  · intro z hz
    let base := dampedPositiveDensity x z
    let A := ∑ i ∈ P.modes, P.modeDensityBound i
    let B := ∑ j ∈ Q.modes, Q.modeDensityBound j
    let M := max (A-lower) B
    have hbase : 0 ≤ base := dampedPositiveDensity_nonneg x z
    have hPlus := fullWindow_le x p P hP .positive (fun i hi => ((hPos z hz).1 i hi).1) (hPos z hz).2
    have hMinus := fullWindow_le x p Q hQ .negative (fun j hj => ((hNeg z hz).1 j hj).1) (hNeg z hz).2
    have hPlus₀ := cubeRootWindowDensity_nonneg x p .positive (fun _ _ _ => 1) (fun _ _ => zero_le_one) z
    rw [cubeRootLogDensity_eq_window_parts x p z, abs_le]
    have hLeft : B * base ≤ M * base := mul_le_mul_of_nonneg_right (le_max_right _ _) hbase
    have hRight : (A-lower)*base ≤ M*base := mul_le_mul_of_nonneg_right (le_max_left _ _) hbase
    have hP₀ : 0 ≤ (P.modes.card:ℝ)*t*base := mul_nonneg (mul_nonneg (Nat.cast_nonneg _) ht) hbase
    have hQ₀ : 0 ≤ (Q.modes.card:ℝ)*t*base := mul_nonneg (mul_nonneg (Nat.cast_nonneg _) ht) hbase
    change _ ≤ (A + (P.modes.card+1 : ℝ)*t)*base at hPlus
    change _ ≤ (B + (Q.modes.card+1 : ℝ)*t)*base at hMinus
    change -((M + _)*base) ≤ _ ∧ _ ≤ (M + _)*base
    have hL := hLower z hz
    change lower*base ≤ _ at hL
    constructor <;> linarith only [hPlus, hMinus, hPlus₀, hLeft, hRight, hP₀, hQ₀, hL]
  · have hu : u ∈ ({u,v} : Set ℝ) := by simp
    have hv : v ∈ ({u,v} : Set ℝ) := by simp
    have hPN := boundaryProduct_le x p P (F := a) (markSum_le x p P (fun i hi => ((hPos u hu).1 i hi).2))
      (cubeRootWindowDensity_nonneg x p .negative _ (fun k => Q.boundary_nonneg k _) v) (hNeg v hv).2
    have hNP := boundaryProduct_le x p Q (F := b) (markSum_le x p Q (fun j hj => ((hNeg u hu).1 j hj).2))
      (cubeRootWindowDensity_nonneg x p .positive _ (fun k => P.boundary_nonneg k _) v) (hPos v hv).2
    linarith only [hPN, hNP]

end LeanGoldbach
