/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSixSimplexData
import LeanGoldbach.CubeRootTableSimplex
import LeanGoldbach.CubeRootLabelledMultipliers

/-! Direct harmonic budgets on the 29 labelled six-atom simplices. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- The six-atom table row at one of its 29 indices. -/
private def sixRow (i : Fin 29) : CubeRoot31MarkRow := (cubeRoot31MarkRows 6)[i.val]'(by exact i.isLt)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
/-- Checks that each of the 29 certified simplices contains the corresponding six-atom cell. -/ private theorem sixHullChecks : ∀ i : Fin 29, (cubeRootSixCellSimplex i).checkHull (sixRow i) := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
/-- Checks each six-atom simplex density budget at subdivision depth five. -/ private theorem sixCostChecks : ∀ i : Fin 29, (cubeRootSixCellSimplex i).checkCost (sixRow i) 5 := by
  decide +kernel
/-- Bounds the direct-window density of every six-atom row by its tabulated charge on the central scale. -/
theorem CubeRoot31MarkRow.six_windowDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 6)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow 5 p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  obtain ⟨i, hi⟩ := List.mem_iff_get.mp hr
  let n : Fin 29 := ⟨i, i.isLt⟩
  have he : sixRow n = r := hi
  let cert : CubeRootTableSimplex 5 := ⟨r, 5, cubeRootSixCellSimplex n⟩
  have hValid : cert.valid = true := by
    simp only [cert, CubeRootTableSimplex.valid, Bool.and_eq_true, decide_eq_true_eq, ← he]
    exact ⟨sixHullChecks n, sixCostChecks n⟩
  exact cert.windowDensity_le_units (by decide) hValid (r.six_multiplier hr) x p part hη hu hScale

end LeanGoldbach
