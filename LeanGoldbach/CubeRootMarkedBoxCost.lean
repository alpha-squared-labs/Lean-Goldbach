/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedBoxCertificate
import LeanGoldbach.CubeRootBasicCofactorValues

/-! Compensation costs from a marked projection and the residual buckets. -/

namespace LeanGoldbach.CubeRootMarkedBoxCertificate

variable {d : ℕ} (s : CubeRootMarkedBoxCertificate d)
/-- Lower endpoint for the residual cofactor sum after allowing slack in the marked sum. -/
def residualLower : ℚ := 1 - s.sumUpper - 1/10^16
/-- Upper endpoint for the residual cofactor sum after allowing slack in the marked sum. -/
def residualUpper : ℚ := 1 - s.sumLower + 1/10^16
/-- Selects a uniform or interval-sensitive cofactor density budget according to the available sum bounds. -/
def cofactorCap : ℚ :=
  if s.sumDuals.isNone then 40 else CubeRootIntervalCofactorCap s.residualLower s.residualUpper + 1/10^25
/-- Checks that the row marks at least three coordinates and its compensation units pay the full marked cost. -/
def budgetValid : Bool := decide (3 ≤ s.selected.card) &&
  decide (|(s.row.coefficient : ℚ)| * s.cofactorCap * (s.massCap + 1/10^28) ≤
    (s.row.compensationUnits : ℚ)/10^12)
/-- Extracts the real compensation inequality and the minimum marked cardinality from the budget check. -/
theorem budget_of_check (h : s.budgetValid = true) : 3 ≤ s.selected.card ∧
    |(s.row.coefficient : ℝ)| * (s.cofactorCap : ℝ) * ((s.massCap : ℝ) + 1/10^28) ≤
      (s.row.compensationUnits : ℝ)/10^12 := by
  simp only [budgetValid, Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1, ?_⟩
  have hCost := (Rat.cast_le (K := ℝ)).mpr h.2
  push_cast at hCost
  exact hCost

end LeanGoldbach.CubeRootMarkedBoxCertificate
