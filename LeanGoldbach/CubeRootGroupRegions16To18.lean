/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupRegions16To18Data
import LeanGoldbach.CubeRootClosedRowComparison

/-! Closed-region classification at arities 16 through 18. -/

open Finset

namespace LeanGoldbach

open CubeRootGroupedRegionCertificate
/-- The grouped certificates cover every nonzero closed-region pattern at arities sixteen through eighteen. -/
theorem cubeRoot31_rows_exhaustive_16_to_18 (p : CubeRootParameters .saving31Over200) :
    CubeRoot31ClosedCellsCoverOn p (Icc 16 18) := by
  intro d hd short hValid θ hθ hCoeff
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hd
  have h : d = 15 ∨ d = 16 ∨ d = 17 := by omega
  rcases h with rfl | rfl | rfl
  · exact rows_exhaustive_of_checkLayer p region16Certificates region16Checked hValid hθ hCoeff
  · exact rows_exhaustive_of_checkLayer p region17Certificates region17Checked hValid hθ hCoeff
  · exact rows_exhaustive_of_checkLayer p region18Certificates region18Checked hValid hθ hCoeff

end LeanGoldbach
