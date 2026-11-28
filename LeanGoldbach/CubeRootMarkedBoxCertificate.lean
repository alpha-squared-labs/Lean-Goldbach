/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootDirectBoxCertificate

/-! Checked harmonic projections and marked-sum intervals for compensation. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- A row's marked-coordinate boxes, logarithmic bounds and optional duals for the marked sum. -/
structure CubeRootMarkedBoxCertificate (d : ℕ) where
  row : CubeRoot31MarkRow
  boxes : List (CubeRootCellProjectionBox d)
  logs : List (ℕ × ℚ)
  sumDuals : Option (CubeRootCellDual d × CubeRootCellDual d)

namespace CubeRootMarkedBoxCertificate

variable {d : ℕ} (s : CubeRootMarkedBoxCertificate d)
/-- Set of marked coordinate labels whose projection is to be bounded. -/
def selected : Finset (Fin (d+1)) := s.row.marks (d+1)
/-- Precision and rational logarithmic upper bound recorded for one projected box. -/
private def logEntry (i : Fin s.boxes.length) : ℕ × ℚ := s.logs[i.val]?.getD (0, 0)
/-- Factorial-normalized harmonic mass budget for one ordered box. -/
private def logCap (i : Fin s.boxes.length) : ℚ :=
  (s.logEntry i).2^(s.boxes.get i).size / (s.boxes.get i).size.factorial
/-- Product of the harmonic mass budgets for all coordinate boxes. -/
def massCap : ℚ := ∏ i, s.logCap i
/-- Checks whether the rough cofactor cap 40 pays for the marked mass and its smoothing slack. -/
def pays40 : Bool := decide (|(s.row.coefficient : ℚ)| * 40 * (s.massCap + 1/10^28) ≤
  (s.row.compensationUnits : ℚ)/10^12)
/-- Lower bound from the marked-sum dual, with zero as default. -/
def sumLower : ℚ := (s.sumDuals.map fun (lo, _) => -lo.bound s.row).getD 0
/-- Upper bound from the marked-sum dual, with one as default. -/
def sumUpper : ℚ := (s.sumDuals.map fun (_, hi) => hi.bound s.row).getD 1
/-- Checks the recorded logarithmic cap against the box endpoints at its specified precision. -/
private def checkLog (i : Fin s.boxes.length) : Bool :=
  let b := s.boxes.get i
  decide (cubeRootBoxLogBound (s.logEntry i).1 (b.lower s.row) (b.upper s.row) ≤ (s.logEntry i).2)
/-- Linear form with the common coefficient on the selected labels and zero elsewhere. -/
private def sumTarget (v : ℚ) (j : Fin (d+1)) : ℚ := if j ∈ s.selected then v else 0
/-- Checks both duals for the marked sum when present, or the rough cofactor budget otherwise. -/
private def checkSums : Bool := match s.sumDuals with
  | none => s.pays40
  | some (lo, hi) => lo.check s.row (s.sumTarget (-1)) && hi.check s.row (s.sumTarget 1)
/-- Checks the marked labels, decomposition into boxes, logarithmic caps and sum estimates. -/
def valid : Bool :=
  if h : 0 < s.selected.card then
    letI : NeZero s.selected.card := ⟨h.ne'⟩
    decide (CubeRootCellProjectionBox.checkLabels s.boxes s.selected s.row) &&
      (List.finRange s.boxes.length).all s.checkLog && s.checkSums
  else false
/-- A valid marked box selects at least one coordinate. -/
theorem selected_pos (h : s.valid = true) : 0 < s.selected.card := by
  unfold valid at h
  split at h
  · assumption
  · exact Bool.noConfusion h
/-- Validity includes the certificate for marked-sum bounds or the fallback cofactor budget. -/
private theorem checkSums_eq_true (h : s.valid = true) : s.checkSums = true := by
  rw [valid, dite_eq_left (s.selected_pos h)] at h
  simp only [Bool.and_eq_true] at h
  exact h.2
/-- A valid marked box without sum duals passes the cofactor-40 budget. -/
theorem pays40_of_no_sum_duals (h : s.valid = true) (hNone : s.sumDuals = none) : s.pays40 = true := by
  simpa only [checkSums, hNone] using s.checkSums_eq_true h
/-- Converts the cofactor-40 check to a real inequality for the mass and smoothing cost. -/
theorem pays40_budget (h : s.pays40 = true) :
    |(s.row.coefficient : ℝ)| * 40 * ((s.massCap : ℝ) + 1/10^28) ≤ (s.row.compensationUnits : ℝ)/10^12 := by
  have hReal := (Rat.cast_le (K := ℝ)).mpr (of_decide_eq_true h)
  push_cast at hReal
  exact hReal
/-- The verified box product bounds the harmonic integral over the marked projection of the row. -/
theorem projection_harmonic_le (h : s.valid = true) (p : CubeRootParameters .saving31Over200) :
    (∫ a in cubeRootMarkProjection s.selected '' s.row.cell d p 0, ∏ j, (a j)⁻¹) ≤ (s.massCap : ℝ) := by
  have hPos := s.selected_pos h
  let : NeZero s.selected.card := ⟨hPos.ne'⟩
  rw [valid, dite_eq_left hPos] at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have hBoxes := CubeRootCellProjectionBox.check_of_checkLabels h.1.1
  have hCap (i : Fin s.boxes.length) :
      (∫ a in cubeRootOrderedBox (s.boxes.get i).size ((s.boxes.get i).lower s.row : ℝ)
        ((s.boxes.get i).upper s.row : ℝ), ∏ j, (a j)⁻¹) ≤ (s.logCap i : ℝ) := by
    obtain ⟨_, hl, hu, _, _⟩ := hBoxes.2 i
    have hLog := cubeRootBox_log_le (s.logEntry i).1 hl hu
    have hCheck := of_decide_eq_true (List.all_eq_true.mp h.1.2 i (List.mem_finRange _))
    have hBound := (Rat.cast_le (K := ℝ)).mpr hCheck
    rw [integral_cubeRootOrderedBox_harmonic _ (Rat.cast_pos.mpr hl) (Rat.cast_le.mpr hu)]
    unfold logCap
    push_cast
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (sub_nonneg.mpr (Real.log_le_log
      (Rat.cast_pos.mpr hl) (Rat.cast_le.mpr hu))) (hLog.trans hBound) _) (Nat.cast_nonneg _)
  have hMass := CubeRootCellProjectionBox.harmonic_le_caps s.boxes p s.row s.selected hBoxes hCap
  unfold massCap
  push_cast
  exact hMass
/-- A checked marked-sum dual bounds the corresponding linear combination on the row cell. -/
private theorem sum_le_of_check (p : CubeRootParameters .saving31Over200)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ s.row.cell d p 0) (v : ℚ) (c : CubeRootCellDual d)
    (hCheck : c.check s.row (s.sumTarget v) = true) :
    (v : ℝ) * roughBlockScale θ s.selected ≤ (c.bound s.row : ℝ) := by
  have h := c.sound s.row (s.sumTarget v) hCheck p hθ
  simpa only [sumTarget, apply_ite (fun a : ℚ => (a : ℝ)), Rat.cast_zero, ite_mul, zero_mul,
    ← sum_filter, filter_mem_eq_of_subset (subset_univ s.selected), ← mul_sum, roughBlockScale] using h
/-- Every projected point has total marked sum between the certified endpoints. -/
theorem projection_sum_mem (h : s.valid = true) (p : CubeRootParameters .saving31Over200)
    {a : Fin s.selected.card → ℝ} (ha : a ∈ cubeRootMarkProjection s.selected '' s.row.cell d p 0) :
    (∑ j, a j) ∈ Set.Icc (s.sumLower : ℝ) (s.sumUpper : ℝ) := by
  obtain ⟨θ, hθ, rfl⟩ := ha
  rw [cubeRootMarkProjection_sum]
  cases hSums : s.sumDuals with
  | none =>
    have hR := s.row.cell_subset d p 0 hθ
    have hNonneg (i : Fin (d+1)) : 0 ≤ θ i := (by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans (hR.1 i).1
    simpa only [sumLower, sumUpper, hSums, Option.map_none, Option.getD_none, Rat.cast_zero, Rat.cast_one] using
      (show roughBlockScale θ s.selected ∈ Set.Icc 0 1 from
        ⟨sum_nonneg (fun j _ => hNonneg j),
          (sum_le_sum_of_subset_of_nonneg (subset_univ s.selected) (fun j _ _ => hNonneg j)).trans_eq hR.2.2.1⟩)
  | some pairs =>
    obtain ⟨lo, hi⟩ := pairs
    have hCheck := s.checkSums_eq_true h
    simp only [checkSums, hSums, Bool.and_eq_true] at hCheck
    have hLo := s.sum_le_of_check p hθ (-1) lo hCheck.1
    have hHi := s.sum_le_of_check p hθ 1 hi hCheck.2
    simp only [Rat.cast_neg, Rat.cast_one, neg_one_mul, one_mul] at hLo hHi
    simpa only [sumLower, sumUpper, hSums, Option.map_some, Option.getD_some, Rat.cast_neg] using
      (show roughBlockScale θ s.selected ∈ Set.Icc (-(lo.bound s.row : ℝ)) (hi.bound s.row : ℝ) from
        ⟨neg_le.mp hLo, hHi⟩)

end CubeRootMarkedBoxCertificate

end LeanGoldbach
