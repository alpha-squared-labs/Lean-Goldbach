/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedBoxFamilies
import LeanGoldbach.CubeRootMarkedBoxCost

/-! The numerical compensation budget for each certified marked projection. -/

open Finset

namespace LeanGoldbach

set_option maxRecDepth 16384
set_option maxHeartbeats 0
/-- All ten-factor marked projection boxes satisfy their compensation budgets. -/
private theorem cubeRootMarkedBoxes10_budget : cubeRootMarkedBoxes10.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All eleven-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes11_budget : cubeRootMarkedBoxes11.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All twelve-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes12_budget : cubeRootMarkedBoxes12.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All thirteen-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes13_budget : cubeRootMarkedBoxes13.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All fourteen-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes14_budget : cubeRootMarkedBoxes14.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All fifteen-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes15_budget : cubeRootMarkedBoxes15.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All sixteen-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes16_budget : cubeRootMarkedBoxes16.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All seventeen-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes17_budget : cubeRootMarkedBoxes17.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- All eighteen-factor marked projection boxes satisfy their compensation budgets. -/ private theorem cubeRootMarkedBoxes18_budget : cubeRootMarkedBoxes18.all CubeRootMarkedBoxCertificate.budgetValid = true :=
  by decide +kernel
/-- Selecting the box family by dimension preserves validity of every budget. -/
theorem cubeRootMarkedBoxCertificates_budget {d : ℕ} (hk : d+1 ∈ Icc 10 18) :
    (cubeRootMarkedBoxCertificates d).all CubeRootMarkedBoxCertificate.budgetValid = true := by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  have hMin : 9 ≤ d := by omega
  have hMax : d ≤ 17 := by omega
  interval_cases d
  · exact cubeRootMarkedBoxes10_budget
  · exact cubeRootMarkedBoxes11_budget
  · exact cubeRootMarkedBoxes12_budget
  · exact cubeRootMarkedBoxes13_budget
  · exact cubeRootMarkedBoxes14_budget
  · exact cubeRootMarkedBoxes15_budget
  · exact cubeRootMarkedBoxes16_budget
  · exact cubeRootMarkedBoxes17_budget
  · exact cubeRootMarkedBoxes18_budget
/-- Every row in the covered arity range has a matching marked box with verified geometry and budget. -/
theorem exists_cubeRootMarkedBoxCertificate_with_budget {d : ℕ} (hk : d+1 ∈ Icc 10 18) {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (d+1)) :
    ∃ s : CubeRootMarkedBoxCertificate d, s.row = r ∧ s.valid = true ∧ s.budgetValid = true := by
  obtain ⟨s, hs, hRow, hValid⟩ := exists_cubeRootMarkedBoxCertificate hk hr
  exact ⟨s, hRow, hValid, List.all_eq_true.mp (cubeRootMarkedBoxCertificates_budget hk) s hs⟩

end LeanGoldbach
