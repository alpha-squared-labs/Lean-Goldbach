/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectionBlocks
import LeanGoldbach.CubeRootCellLinearBounds

/-! Checked ordered boxes for any selection of labels in a table cell. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- An ordered block of `tailSize + 1` labels with certified endpoint bounds. -/
structure CubeRootCellProjectionBox (d : ℕ) where
  tailSize : ℕ
  lowerDual : CubeRootCellDual d
  upperDual : CubeRootCellDual d

namespace CubeRootCellProjectionBox

variable {d : ℕ}
/-- Number of consecutive projected coordinates covered by the box. -/
def size (b : CubeRootCellProjectionBox d) : ℕ := b.tailSize + 1
/-- Rational lower endpoint obtained from the dual certificate for the negated coordinate. -/
def lower (b : CubeRootCellProjectionBox d) (r : CubeRoot31MarkRow) : ℚ := -b.lowerDual.bound r
/-- Rational upper endpoint obtained from the upper dual certificate. -/
def upper (b : CubeRootCellProjectionBox d) (r : CubeRoot31MarkRow) : ℚ := b.upperDual.bound r
/-- Factorial-adjusted relative-width bound for the ordered coordinates in this projection box. -/
def ratioCap (b : CubeRootCellProjectionBox d) (r : CubeRoot31MarkRow) : ℚ :=
  ((b.upper r - b.lower r) / b.lower r)^b.size / b.size.factorial
/-- Coordinate vector supported on one label with the prescribed rational value. -/
private def unitTarget (i : Fin (d+1)) (v : ℚ) (j : Fin (d+1)) : ℚ := if j = i then v else 0
/-- A passing dual check on a coordinate vector bounds the corresponding scalar coordinate. -/
private theorem unitTarget_le_of_check (c : CubeRootCellDual d) (r : CubeRoot31MarkRow)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0)
    (i : Fin (d+1)) (v : ℚ) (h : c.check r (unitTarget i v) = true) :
    (v : ℝ) * θ i ≤ (c.bound r : ℝ) := by
  have hSum := c.sound r (unitTarget i v) h p hθ
  unfold unitTarget at hSum
  simpa only [apply_ite (fun a : ℚ => (a : ℝ)), Rat.cast_zero, ite_mul, zero_mul,
    sum_ite_eq', mem_univ, ite_true] using hSum

variable (boxes : List (CubeRootCellProjectionBox d))
/-- Number of projected coordinates assigned to earlier boxes in the list. -/
def offset (i : Fin boxes.length) : ℕ := ((boxes.take i.val).map size).sum
/-- Flatten a box index and an index within that box into a label of the projection. -/
def label (k : ℕ) [NeZero k] (a : (i : Fin boxes.length) × Fin (boxes.get i).size) : Fin k :=
  Fin.ofNat k (offset boxes a.1 + a.2.val)
/-- Check that box labels cover the projection bijectively and that each box has certified endpoint bounds. -/
def check (I : Finset (Fin (d+1))) [NeZero I.card] (r : CubeRoot31MarkRow) : Prop :=
  Function.Bijective (label boxes I.card) ∧ ∀ i : Fin boxes.length,
    let b := boxes.get i
    let j0 := I.orderEmbOfFin rfl (label boxes I.card ⟨i, (0 : Fin (b.tailSize+1))⟩)
    let j1 := I.orderEmbOfFin rfl (label boxes I.card ⟨i, Fin.last b.tailSize⟩)
    offset boxes i + b.size ≤ I.card ∧ 0 < b.lower r ∧ b.lower r ≤ b.upper r ∧
      b.lowerDual.check r (unitTarget j0 (-1)) = true ∧ b.upperDual.check r (unitTarget j1 1) = true
/-- The finite label and endpoint tests for a projection-box cover are decidable. -/
instance (I : Finset (Fin (d+1))) [NeZero I.card] (r : CubeRoot31MarkRow) :
    Decidable (check boxes I r) := by
  unfold check
  infer_instance
/-- Multiply the ordered-coordinate caps of the boxes covering a marked projection. -/
def totalCap (r : CubeRoot31MarkRow) : ℚ := ∏ i : Fin boxes.length, (boxes.get i).ratioCap r

/-- Bound the projection onto any nonempty selection of labels by its
certified ordered boxes. The endpoint certificates use the full cell. -/
theorem harmonic_le_caps (p : CubeRootParameters .saving31Over200)
    (r : CubeRoot31MarkRow) (I : Finset (Fin (d+1))) [NeZero I.card] (hCheck : check boxes I r)
    {C : Fin boxes.length → ℝ}
    (hCap : ∀ i, (∫ a in cubeRootOrderedBox (boxes.get i).size ((boxes.get i).lower r : ℝ)
      ((boxes.get i).upper r : ℝ), ∏ j, (a j)⁻¹) ≤ C i) :
    (∫ a in cubeRootMarkProjection I '' r.cell d p 0, ∏ j, (a j)⁻¹) ≤ ∏ i, C i := by
  let e := Equiv.ofBijective (label boxes I.card) hCheck.1
  let K i := cubeRootOrderedBox (boxes.get i).size ((boxes.get i).lower r : ℝ) ((boxes.get i).upper r : ℝ)
  have hPos i : 0 < ((boxes.get i).lower r : ℝ) := Rat.cast_pos.mpr (hCheck.2 i).2.1
  have hSub : ∀ a ∈ cubeRootMarkProjection I '' r.cell d p 0, ∀ i,
      (fun j => a (e ⟨i,j⟩)) ∈ K i := by
    rintro _ ⟨θ, hθ, rfl⟩ i
    let b := boxes.get i
    let z : Fin b.size := (0 : Fin (b.tailSize+1))
    let J (j : Fin b.size) := I.orderEmbOfFin rfl (label boxes I.card ⟨i,j⟩)
    obtain ⟨hEnd, _, _, hLo, hHi⟩ := hCheck.2 i
    have hLabel (j : Fin b.size) : (label boxes I.card ⟨i,j⟩).val = offset boxes i + j.val := by
      simp only [label, Fin.val_ofNat]
      exact Nat.mod_eq_of_lt ((Nat.add_lt_add_left j.isLt _).trans_le hEnd)
    have hMono : Monotone J := by
      intro a c h
      apply (I.orderEmbOfFin rfl).monotone
      apply Fin.le_iff_val_le_val.mpr
      rw [hLabel, hLabel]
      exact Nat.add_le_add_left h _
    have hOct := (r.cell_subset d p 0 hθ).2.1.comp hMono
    have hLower := unitTarget_le_of_check b.lowerDual r p hθ (J z) (-1) hLo
    have hUpper := unitTarget_le_of_check b.upperDual r p hθ (J (Fin.last b.tailSize)) 1 hHi
    have hL : (b.lower r : ℝ) ≤ θ (J z) := by
      norm_num [lower] at hLower ⊢
      linarith only [hLower]
    have hU : θ (J (Fin.last b.tailSize)) ≤ (b.upper r : ℝ) := by simpa [upper] using hUpper
    change (fun j => θ (J j)) ∈ K i
    exact ⟨hOct, fun j => hL.trans (hOct (Fin.le_iff_val_le_val.mpr (Nat.zero_le j.val))),
      fun j => (hOct (Fin.le_last _)).trans hU⟩
  exact cubeRootHarmonicIntegral_le_block_caps e K (fun _ => isCompact_cubeRootOrderedBox _ _ _)
    (fun i b hb j => (hPos i).trans_le (hb.2.1 j)) hSub hCap
/-- A verified projection-box cover bounds the projected harmonic integral by the product of its box caps. -/
theorem harmonic_le_totalCap (p : CubeRootParameters .saving31Over200)
    (r : CubeRoot31MarkRow) (I : Finset (Fin (d+1))) [NeZero I.card] (hCheck : check boxes I r) :
    (∫ a in cubeRootMarkProjection I '' r.cell d p 0, ∏ j, (a j)⁻¹) ≤ (totalCap boxes r : ℝ) := by
  have h := harmonic_le_caps boxes p r I hCheck (fun i =>
    cubeRootOrderedBox_harmonic_le_ratio (boxes.get i).size (Rat.cast_pos.mpr (hCheck.2 i).2.1)
      (Rat.cast_le.mpr (hCheck.2 i).2.2.1))
  unfold totalCap ratioCap
  push_cast
  exact h

end CubeRootCellProjectionBox

end LeanGoldbach
