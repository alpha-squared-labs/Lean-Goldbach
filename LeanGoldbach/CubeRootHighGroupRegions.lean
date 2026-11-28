/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootHighGroupRegionsData
import LeanGoldbach.CubeRootClosedRowComparison

/-! Closed-region classification at arities 22 through 24. -/

open Finset

namespace LeanGoldbach

open CubeRootGroupedRegionCertificate

/-- The checked grouped rows exhaust all nonzero closed patterns at arities
22 through 24, including the window-gap boundaries. -/
theorem cubeRoot31_rows_exhaustive_22_to_24 (p : CubeRootParameters .saving31Over200) :
    CubeRoot31ClosedCellsCoverOn p (Icc 22 24) := by
  intro d hd short hValid θ hθ hCoeff
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hd
  have h : d = 21 ∨ d = 22 ∨ d = 23 := by omega
  rcases h with rfl | rfl | rfl
  · exact rows_exhaustive_of_checkLayer p region22Certificates region22Checked hValid hθ hCoeff
  · exact rows_exhaustive_of_checkLayer p region23Certificates region23Checked hValid hθ hCoeff
  · exact rows_exhaustive_of_checkLayer p region24Certificates region24Checked hValid hθ hCoeff

end LeanGoldbach
