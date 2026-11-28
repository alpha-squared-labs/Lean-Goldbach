/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupRegion13Data
import LeanGoldbach.CubeRootGroupRegion14Data
import LeanGoldbach.CubeRootGroupRegion15Data
import LeanGoldbach.CubeRootGroupRegions16To18
import LeanGoldbach.CubeRootGroupRegions19To21
import LeanGoldbach.CubeRootHighGroupRegions

/-! Exhaustiveness of the grouped closed regions at arities 13 through 24. -/

open Finset

namespace LeanGoldbach

open CubeRootGroupedRegionCertificate
/-- Combines the grouped closed-region coverage over arities thirteen through twenty-four. -/
theorem cubeRoot31_rows_exhaustive_13_to_24 (p : CubeRootParameters .saving31Over200) :
    CubeRoot31ClosedCellsCoverOn p (Icc 13 24) := by
  intro d hd short hValid θ hθ hCoeff
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hd
  by_cases h15 : d + 1 ≤ 15
  · have hLo' : 12 ≤ d := by omega
    have hHi' : d ≤ 14 := by omega
    interval_cases d
    · exact rows_exhaustive_of_checkLayer p region13Certificates region13Checked hValid hθ hCoeff
    · exact rows_exhaustive_of_checkLayer p region14Certificates region14Checked hValid hθ hCoeff
    · exact rows_exhaustive_of_checkLayer p region15Certificates region15Checked hValid hθ hCoeff
  · by_cases h18 : d + 1 ≤ 18
    · exact cubeRoot31_rows_exhaustive_16_to_18 p d (mem_Icc.mpr ⟨by omega, h18⟩) hValid hθ hCoeff
    · by_cases h21 : d + 1 ≤ 21
      · exact cubeRoot31_rows_exhaustive_19_to_21 p d (mem_Icc.mpr ⟨by omega, h21⟩) hValid hθ hCoeff
      · exact cubeRoot31_rows_exhaustive_22_to_24 p d (mem_Icc.mpr ⟨by omega, hHi⟩) hValid hθ hCoeff

end LeanGoldbach
