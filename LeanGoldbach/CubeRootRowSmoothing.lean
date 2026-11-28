/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRowRetention

/-! A single smoothing tolerance for all rows and both boundary terms in (DLV-E58). -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- Read the two density charges using the same natural indices as the marked comparison. -/
def cubeRoot31RowCharge (part : RoughLogPart) (units : CubeRoot31MarkRow → ℕ) (i : ℕ) : ℝ :=
  if hi : i < (cubeRoot31SignedRows part).length then
    (units ((cubeRoot31SignedRows part).get ⟨i, hi⟩).2 : ℝ) / 10^12 else 0
/-- The set of indices of the rows contributing to the selected sign. -/
def cubeRoot31RowModes (part : RoughLogPart) := range (cubeRoot31SignedRows part).length
/-- Identifies the modes of the assembled side with the signed row indices. -/
theorem CubeRoot31RowMarks.side_modes {p η} {hη : 0 < η} {part} (W : CubeRoot31RowMarks p hη part) :
    W.side.modes = cubeRoot31RowModes part := rfl
/-- Identifies the assembled mode-density budgets with the direct charges stored in the rows. -/
theorem CubeRoot31RowMarks.side_directCharge {p η} {hη : 0 < η} {part} (W : CubeRoot31RowMarks p hη part) :
    W.side.modeDensityBound = cubeRoot31RowCharge part CubeRoot31MarkRow.directUnits := rfl
/-- Identifies the assembled mark-density budgets with the compensation charges stored in the rows. -/
theorem CubeRoot31RowMarks.side_markCharge {p η} {hη : 0 < η} {part} (W : CubeRoot31RowMarks p hη part) :
    W.side.markDensityBound = cubeRoot31RowCharge part CubeRoot31MarkRow.compensationUnits := rfl

/-- With each row and each boundary density allowed an additive error t, this
is the normalized charge for the signed square and its two-sided compensation. -/
def cubeRootSmoothedRowCost {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (b d : ι → ℝ) (B D : κ → ℝ) (lower t : ℝ) : ℝ :=
  (max ((∑ i ∈ I, b i) - lower) (∑ j ∈ J, B j) + (I.card + J.card + 1 : ℝ) * t)^2 +
  2 * cubeRootPairedCompensation I J b d B D
    (fun i => b i+t) (fun i => d i+t) (fun j => B j+t) (fun j => D j+t) +
  2 * t * ((∑ i ∈ I, (d i+t)) + ∑ j ∈ J, (D j+t))
/-- At zero smoothing slack the row cost equals one minus the retained fraction. -/
theorem cubeRootSmoothedRowCost_zero {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (b d : ι → ℝ) (B D : κ → ℝ) (lower : ℝ) :
    cubeRootSmoothedRowCost I J b d B D lower 0 = 1 - cubeRootRetention I J b d B D lower := by
  simp only [cubeRootSmoothedRowCost, add_zero, mul_zero, zero_mul, cubeRootRetention,
    cubeRootPairedCompensation, cubeRootPairCost, cubeRootModePairProduct_eq_min]
  ring
/-- Chooses a positive smoothing slack keeping the row cost within a given positive loss of its value at zero. -/
theorem exists_cubeRootSmoothedRowCost_le {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (b d : ι → ℝ) (B D : κ → ℝ) (lower : ℝ) {loss : ℝ} (hLoss : 0 < loss) :
    ∃ t > (0 : ℝ), cubeRootSmoothedRowCost I J b d B D lower t ≤
      1 - cubeRootRetention I J b d B D lower + loss := by
  let f := cubeRootSmoothedRowCost I J b d B D lower
  have hTerm (i j) : Continuous (fun t : ℝ => cubeRootModePairProduct (b i) (d i) (B j) (D j)
      (b i+t) (d i+t) (B j+t) (D j+t)) := by
    unfold cubeRootModePairProduct
    split_ifs <;> fun_prop
  have hF : Continuous f := by
    unfold f cubeRootSmoothedRowCost cubeRootPairedCompensation
    fun_prop (disch := assumption)
  have hZero : f 0 = 1 - cubeRootRetention I J b d B D lower := cubeRootSmoothedRowCost_zero _ _ _ _ _ _ _
  obtain ⟨δ, hδ, hNear⟩ := Metric.continuousAt_iff.mp (hF.continuousAt (x := 0)) loss hLoss
  refine ⟨δ/2, half_pos hδ, ?_⟩
  have hDist := hNear (show dist (δ/2) (0 : ℝ) < δ by simpa [Real.dist_eq, abs_of_pos hδ] using half_lt_self hδ)
  rw [Real.dist_eq] at hDist
  linarith only [(abs_lt.mp hDist).2, hZero]

end LeanGoldbach
