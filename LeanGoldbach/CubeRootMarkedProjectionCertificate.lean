/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectionCertificate
import LeanGoldbach.CubeRootBasicCofactorValues

/-! Marked projection and residual-bucket certificates for labelled rows. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Position of the full-cell geometry certificate supplying the shell vertices. -/
inductive CubeRootMarkedVertexIndex
  | simplex (index : ℕ)
  | polytope (index : ℕ)
/-- Marked labels with a projection mass certificate and dual interval bounds for their total sum. -/
structure CubeRootMarkedProjectionCertificate (d : ℕ) where
  row : CubeRoot31MarkRow
  labels : Fin (row.marks (d+1)).card → Fin (d+1)
  projection : CubeRootProjectionCertificate d (row.marks (d+1)).card
  sumBounds : CubeRootCellFormBounds d
  vertexIndex : Option CubeRootMarkedVertexIndex

namespace CubeRootMarkedProjectionCertificate

variable {d : ℕ} (s : CubeRootMarkedProjectionCertificate d)
/-- Certified harmonic mass of the selected coordinate projection. -/
def massCap : ℚ := s.projection.massCap s.row
/-- Certified lower bound for the total marked-coordinate sum. -/
def sumLower : ℚ := s.sumBounds.lower s.row
/-- Certified upper bound for the total marked-coordinate sum. -/
def sumUpper : ℚ := s.sumBounds.upper s.row
/-- Checks that the listed labels are marked and strictly increasing. -/
private def labelsValid : Bool :=
  decide (∀ i, s.labels i ∈ s.row.marks (d+1)) && decide (∀ i j, i < j → s.labels i < s.labels j)
/-- Checks that at least three coordinates are marked and the cofactor and projection mass fit the row's compensation budget. -/
private def budgetValid : Bool := decide (3 ≤ (s.row.marks (d+1)).card) &&
  decide (|(s.row.coefficient : ℚ)| *
    (CubeRootIntervalCofactorCap (1-s.sumUpper-1/10^16) (1-s.sumLower+1/10^16) + 1/10^25) *
    (s.massCap + 1/10^28) ≤ (s.row.compensationUnits : ℚ)/10^12)

/-- Check the selected labels, the recursive linear bounds, and the budget. -/
def valid : Bool := s.labelsValid && s.projection.valid s.row s.labels &&
  s.sumBounds.valid s.row s.labels (fun _ => 1) && s.budgetValid
/-- Valid listed labels agree with the increasing enumeration of the marked set. -/
private theorem labels_eq (h : s.valid = true) :
    s.labels = (s.row.marks (d+1)).orderEmbOfFin rfl := by
  simp only [valid, labelsValid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Finset.orderEmbOfFin_unique rfl h.1.1.1.1 (show StrictMono s.labels from h.1.1.1.2)
/-- The checked projection data bounds the harmonic integral over the actual marked-coordinate image. -/
theorem projection_harmonic_le (h : s.valid = true) (p : CubeRootParameters .saving31Over200)
    (productCheck : CubeRootProjectionCertificate.ProductCheck d)
    (hProduct : ∀ {m} (labels : Fin m → Fin (d+1)) P, productCheck labels P = true →
      ∀ θ ∈ s.row.cell d p 0, (P : ℝ) ≤ ∏ i, θ (labels i))
    (hProducts : s.projection.checkProducts productCheck s.labels = true) :
    (∫ a in cubeRootMarkProjection (s.row.marks (d+1)) '' s.row.cell d p 0, ∏ i, (a i)⁻¹) ≤ (s.massCap : ℝ) := by
  have hLabels := s.labels_eq h
  have hMono : StrictMono s.labels := hLabels ▸ ((s.row.marks (d+1)).orderEmbOfFin rfl).strictMono
  have hProj : cubeRootMarkProjection (s.row.marks (d+1)) = fun θ i => θ (s.labels i) := by
    rw [hLabels]
    rfl
  simp only [valid, Bool.and_eq_true] at h
  rw [hProj]
  exact s.projection.harmonic_le s.row p productCheck hProduct s.labels hMono h.1.1.2 hProducts
/-- The sum of the projected marked coordinates lies in the certified interval. -/
theorem projection_sum_mem (h : s.valid = true) (p : CubeRootParameters .saving31Over200)
    {a : Fin (s.row.marks (d+1)).card → ℝ}
    (ha : a ∈ cubeRootMarkProjection (s.row.marks (d+1)) '' s.row.cell d p 0) :
    (∑ i, a i) ∈ Set.Icc (s.sumLower : ℝ) (s.sumUpper : ℝ) := by
  obtain ⟨θ, hθ, rfl⟩ := ha
  have hLabels := s.labels_eq h
  simp only [valid, Bool.and_eq_true] at h
  simpa only [Rat.cast_one, one_mul, hLabels, cubeRootMarkProjection, Function.comp_apply, sumLower, sumUpper] using
    s.sumBounds.sound s.row s.labels (fun _ => 1) h.1.2 p hθ
/-- The rational budget check implies the corresponding real bound on the full marked cost. -/
theorem budget_of_check (h : s.valid = true) : 3 ≤ (s.row.marks (d+1)).card ∧
    |(s.row.coefficient : ℝ)| *
      ((CubeRootIntervalCofactorCap (1-s.sumUpper-1/10^16) (1-s.sumLower+1/10^16) : ℝ) + 1/10^25) *
      ((s.massCap : ℝ) + 1/10^28) ≤ (s.row.compensationUnits : ℝ)/10^12 := by
  simp only [valid, budgetValid, Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨h.2.1, ?_⟩
  have hBudget := (Rat.cast_le (K := ℝ)).mpr h.2.2
  push_cast at hBudget
  exact hBudget

end CubeRootMarkedProjectionCertificate

end LeanGoldbach
