/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCellProjectionBoxes

/-! Enumerate the selected labels in their natural order for kernel reduction.
Their strict order and membership identify this enumeration with Mathlib's
canonical order embedding of the finite set. -/

open Finset

namespace LeanGoldbach.CubeRootCellProjectionBox

variable {d : ℕ}
/-- Reads the ith marked label in increasing order, using the zero label for an invalid lookup. -/
private def selectedLabel (I : Finset (Fin (d+1))) (i : Fin I.card) : Fin (d+1) :=
  (((List.finRange (d+1)).filter fun j => decide (j ∈ I))[i.val]?).getD 0
/-- Checks that the ordered labels enumerate the mark and that the boxes partition those labels and pass their coordinate tests. -/
def checkLabels (boxes : List (CubeRootCellProjectionBox d)) (I : Finset (Fin (d+1))) [NeZero I.card]
    (r : CubeRoot31MarkRow) : Prop :=
  (∀ j, selectedLabel I j ∈ I) ∧ (∀ a b, a < b → selectedLabel I a < selectedLabel I b) ∧
    Function.Bijective (label boxes I.card) ∧ ∀ i : Fin boxes.length,
      let b := boxes.get i
      let j0 := selectedLabel I (label boxes I.card ⟨i, (0 : Fin (b.tailSize+1))⟩)
      let j1 := selectedLabel I (label boxes I.card ⟨i, Fin.last b.tailSize⟩)
      offset boxes i + b.size ≤ I.card ∧ 0 < b.lower r ∧ b.lower r ≤ b.upper r ∧
        b.lowerDual.check r (fun j => if j = j0 then -1 else 0) = true ∧
        b.upperDual.check r (fun j => if j = j1 then 1 else 0) = true
/-- Decides whether the projection boxes cover the selected labels bijectively and certify their endpoint bounds. -/
instance (boxes : List (CubeRootCellProjectionBox d)) (I : Finset (Fin (d+1))) [NeZero I.card]
    (r : CubeRoot31MarkRow) : Decidable (checkLabels boxes I r) := by
  unfold checkLabels
  infer_instance
/-- The labelled box checks imply the abstract projection-box certificate. -/
theorem check_of_checkLabels {boxes : List (CubeRootCellProjectionBox d)} {I : Finset (Fin (d+1))}
    [NeZero I.card] {r : CubeRoot31MarkRow} (h : checkLabels boxes I r) : check boxes I r := by
  obtain ⟨hMem, hOrder, hBij, hBoxes⟩ := h
  have hLabel := Finset.orderEmbOfFin_unique rfl hMem (show StrictMono (selectedLabel I) from hOrder)
  rw [hLabel] at hBoxes
  exact ⟨hBij, hBoxes⟩

end LeanGoldbach.CubeRootCellProjectionBox
