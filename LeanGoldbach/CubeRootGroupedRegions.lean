/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupRegion10Data
import LeanGoldbach.CubeRootGroupRegion11Data
import LeanGoldbach.CubeRootGroupRegion12Data
import LeanGoldbach.CubeRootGroupedRegions13To24

/-! Exhaustiveness of the grouped closed regions at arities 10 through 24. -/

open Finset

namespace LeanGoldbach

open CubeRootGroupedRegionCertificate
/-- The combined certificates exhaust the nonzero closed-region patterns with ten through twenty-four labels. -/
theorem cubeRoot31_rows_exhaustive_10_to_24 (p : CubeRootParameters .saving31Over200) :
    CubeRoot31ClosedCellsCoverOn p (Icc 10 24) := by
  intro d hd short hValid θ hθ hCoeff
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hd
  by_cases h12 : d + 1 ≤ 12
  · have hLo' : 9 ≤ d := by omega
    have hHi' : d ≤ 11 := by omega
    interval_cases d
    · exact rows_exhaustive_of_checkLayer p region10Certificates region10Checked hValid hθ hCoeff
    · exact rows_exhaustive_of_checkLayer p region11Certificates region11Checked hValid hθ hCoeff
    · exact rows_exhaustive_of_checkLayer p region12Certificates region12Checked hValid hθ hCoeff
  · exact cubeRoot31_rows_exhaustive_13_to_24 p d (mem_Icc.mpr ⟨by omega, hHi⟩) hValid hθ hCoeff

end LeanGoldbach
