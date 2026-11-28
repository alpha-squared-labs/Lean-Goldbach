/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLabelledRegionCertificate
import LeanGoldbach.CubeRootLabelledMultipliers
import LeanGoldbach.CubeRootGroupWindows

/-! The checked labelled regions cover the actual rows of the 31/200 table. -/

noncomputable section

namespace LeanGoldbach.CubeRootLabelledRegionCertificate
/-- Accepts a labelled leaf if its pattern has a stored row or a table certifying zero multiplier. -/
def acceptRows (k : ℕ) (zeroTables : List (ℕ × ℕ)) (bits : ℕ) : Bool :=
  (cubeRoot31MarkRows k).any (fun r => r.shortBits == bits) ||
    (zeroTables.map Prod.fst).contains bits
/-- A passing labelled classification returns a matching row, its true multiplier and membership of the point in its cell. -/
theorem rows_exhaustive_of_check (p : CubeRootParameters .saving31Over200)
    {g width : ℕ} (hMin : 6 ≤ g + 1) (hMax : g + 1 ≤ 9)
    (zeroTables : List (ℕ × ℕ)) (tree : ClosedRegionDecisionTree)
    (hTree : check g (acceptRows (g + 1) zeroTables) tree = true)
    (hZeros : zeroTables.all (fun item => checkLogTable (g + 1) item.1 width item.2 0) = true)
    (hGroups : (cubeRoot31MarkRows (g + 1)).all (fun r => r.groupSizes == []) = true)
    {short : Finset (Finset (Fin (g + 1)))} (hValid : short ∈ cubeRootBlockPatterns (g + 1))
    {θ : Fin (g + 1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (hCoeff : cubeRootPatternMultiplier short ≠ 0) (η : ℝ) :
    ∃ r ∈ cubeRoot31MarkRows (g + 1), short = r.pattern (g + 1) ∧
      cubeRootPatternMultiplier short = r.coefficient ∧ θ ∈ r.cell g p η := by
  obtain ⟨bits, hAccept, hPattern⟩ := exists_pattern_of_check p hValid hθ _ tree hTree
  simp only [acceptRows, Bool.or_eq_true, List.any_eq_true, beq_iff_eq, List.contains_iff_mem] at hAccept
  rcases hAccept with ⟨r, hr, hBits⟩ | hZero
  · have hGroup := beq_iff_eq.mp (List.all_eq_true.mp hGroups r hr)
    have hRow : short = r.pattern (g + 1) := by
      rw [hPattern, ← hBits, pattern_eq_row r hGroup]
    refine ⟨r, hr, hRow, ?_, ?_⟩
    · rw [hRow, CubeRoot31MarkRow.labelled_multiplier hMin hMax hr]
    · rw [CubeRoot31MarkRow.cell, ite_eq_left hGroup, ← hRow]
      exact hθ
  · obtain ⟨item, hItem, hi⟩ := List.mem_map.mp hZero
    rw [hPattern, ← hi] at hCoeff
    exact (hCoeff (multiplier_eq_of_checkLogTable (by omega)
      (List.all_eq_true.mp hZeros item hItem))).elim

end LeanGoldbach.CubeRootLabelledRegionCertificate
