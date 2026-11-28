/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedBoxes10
import LeanGoldbach.CubeRootMarkedBoxes11
import LeanGoldbach.CubeRootMarkedBoxes12
import LeanGoldbach.CubeRootMarkedBoxes13
import LeanGoldbach.CubeRootMarkedBoxes14
import LeanGoldbach.CubeRootMarkedBoxes15
import LeanGoldbach.CubeRootMarkedBoxes16
import LeanGoldbach.CubeRootMarkedBoxes17
import LeanGoldbach.CubeRootMarkedBoxes18

/-! Certified marked projections for all table rows at arities 10 through 18. -/

open Finset

namespace LeanGoldbach
/-- Selects the stored marked projection box certificates for a given dimension. -/
def cubeRootMarkedBoxCertificates : (d : ℕ) → List (CubeRootMarkedBoxCertificate d)
  | 9 => cubeRootMarkedBoxes10
  | 10 => cubeRootMarkedBoxes11
  | 11 => cubeRootMarkedBoxes12
  | 12 => cubeRootMarkedBoxes13
  | 13 => cubeRootMarkedBoxes14
  | 14 => cubeRootMarkedBoxes15
  | 15 => cubeRootMarkedBoxes16
  | 16 => cubeRootMarkedBoxes17
  | 17 => cubeRootMarkedBoxes18
  | _ => []
/-- Every certificate in the selected marked-box family passes the geometric checks. -/
theorem cubeRootMarkedBoxCertificates_valid {d : ℕ} (hk : d+1 ∈ Icc 10 18) :
    (cubeRootMarkedBoxCertificates d).all CubeRootMarkedBoxCertificate.valid = true := by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  have hMin : 9 ≤ d := by omega
  have hMax : d ≤ 17 := by omega
  interval_cases d
  · exact cubeRootMarkedBoxes10_valid
  · exact cubeRootMarkedBoxes11_valid
  · exact cubeRootMarkedBoxes12_valid
  · exact cubeRootMarkedBoxes13_valid
  · exact cubeRootMarkedBoxes14_valid
  · exact cubeRootMarkedBoxes15_valid
  · exact cubeRootMarkedBoxes16_valid
  · exact cubeRootMarkedBoxes17_valid
  · exact cubeRootMarkedBoxes18_valid
/-- The row projections of the selected box certificates recover the prescribed table in the supported dimensions. -/
theorem cubeRootMarkedBoxCertificates_rows {d : ℕ} (hk : d+1 ∈ Icc 10 18) :
    (cubeRootMarkedBoxCertificates d).map (·.row) = cubeRoot31MarkRows (d+1) := by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  have hMin : 9 ≤ d := by omega
  have hMax : d ≤ 17 := by omega
  interval_cases d
  · exact cubeRootMarkedBoxes10_rows
  · exact cubeRootMarkedBoxes11_rows
  · exact cubeRootMarkedBoxes12_rows
  · exact cubeRootMarkedBoxes13_rows
  · exact cubeRootMarkedBoxes14_rows
  · exact cubeRootMarkedBoxes15_rows
  · exact cubeRootMarkedBoxes16_rows
  · exact cubeRootMarkedBoxes17_rows
  · exact cubeRootMarkedBoxes18_rows
/-- Finds the valid marked-box certificate corresponding to a row of the table. -/
theorem exists_cubeRootMarkedBoxCertificate {d : ℕ} (hk : d+1 ∈ Icc 10 18) {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (d+1)) :
    ∃ s : CubeRootMarkedBoxCertificate d, s ∈ cubeRootMarkedBoxCertificates d ∧ s.row = r ∧ s.valid = true := by
  rw [← cubeRootMarkedBoxCertificates_rows hk] at hr
  obtain ⟨s, hs, he⟩ := List.mem_map.mp hr
  exact ⟨s, hs, he, List.all_eq_true.mp (cubeRootMarkedBoxCertificates_valid hk) s hs⟩

end LeanGoldbach
