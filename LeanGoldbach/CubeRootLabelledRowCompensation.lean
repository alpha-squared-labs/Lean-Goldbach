/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedProjectionDensity
import LeanGoldbach.CubeRootMarkedProjectionProducts7
import LeanGoldbach.CubeRootMarkedProjectionProducts8
import LeanGoldbach.CubeRootMarkedProjectionProducts9

/-! Compensation for every labelled row of arity seven to nine. -/

open Finset

namespace LeanGoldbach

open CubeRootMarkedProjectionCertificate (exists_paidNeighborhood_of_table)
/-- Constructs a neighborhood whose direct and compensation costs are both paid for the given labelled row. -/
theorem cubeRoot31_labelled_exists_paidNeighborhood {d : ℕ} {r : CubeRoot31MarkRow}
    (hk : d+1 ∈ Icc 7 9) (hr : r ∈ cubeRoot31MarkRows (d+1))
    (p : CubeRootParameters .saving31Over200) (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30)
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j) :
    Nonempty (CubeRoot31PaidNeighborhood p d r) := by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  have hMin : 6 ≤ d := by omega
  have hMax : d ≤ 8 := by omega
  have hArity : d+1 < 29 := by omega
  interval_cases d
  · exact exists_paidNeighborhood_of_table p hArity hr hCells hGap hBuckets cubeRootMarkedProjections7
      cubeRootMarkedProjections7_rows cubeRootMarkedProjections7_valid cubeRootSevenDirectSimplices_valid
      cubeRootSevenDirectPolytopes_valid cubeRootMarkedProjections7_products
  · exact exists_paidNeighborhood_of_table p hArity hr hCells hGap hBuckets cubeRootMarkedProjections8
      cubeRootMarkedProjections8_rows cubeRootMarkedProjections8_valid cubeRootEightDirectSimplices_valid
      cubeRootEightDirectPolytopes_valid cubeRootMarkedProjections8_products
  · exact exists_paidNeighborhood_of_table p hArity hr hCells hGap hBuckets cubeRootMarkedProjections9
      cubeRootMarkedProjections9_rows cubeRootMarkedProjections9_valid cubeRootNineDirectSimplices_valid
      cubeRootNineDirectPolytopes_valid cubeRootMarkedProjections9_products

end LeanGoldbach
