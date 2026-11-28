/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupRegions19To21Data
import LeanGoldbach.CubeRootClosedRowComparison

/-! Closed-region classification at arities 19 through 21. -/

open Finset

namespace LeanGoldbach

open CubeRootGroupedRegionCertificate
/-- The grouped certificates cover every nonzero closed-region pattern at arities nineteen through twenty-one. -/
theorem cubeRoot31_rows_exhaustive_19_to_21 (p : CubeRootParameters .saving31Over200) :
    CubeRoot31ClosedCellsCoverOn p (Icc 19 21) := by
  intro d hd short hValid θ hθ hCoeff
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hd
  have h : d = 18 ∨ d = 19 ∨ d = 20 := by omega
  rcases h with rfl | rfl | rfl
  · exact rows_exhaustive_of_checkLayer p region19Certificates region19Checked hValid hθ hCoeff
  · exact rows_exhaustive_of_checkLayer p region20Certificates region20Checked hValid hθ hCoeff
  · exact rows_exhaustive_of_checkLayer p region21Certificates region21Checked hValid hθ hCoeff

end LeanGoldbach
