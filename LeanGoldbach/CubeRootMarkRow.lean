/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkRegions

/-! The marked labels and short-block patterns of the rational certificate. -/

namespace LeanGoldbach

/-- Encode group selection counts from the first group, using each capacity
plus one as the corresponding radix. -/
def cubeRootGroupCountCode {g : ℕ} (sizes counts : Fin g → ℕ) : ℕ :=
  (List.ofFn fun i => (sizes i, counts i)).foldr (fun digit key => digit.2 + (digit.1 + 1) * key) 0
/-- Peels the first coordinate count from the mixed-radix group code. -/
theorem cubeRootGroupCountCode_succ {g : ℕ} (sizes counts : Fin (g + 1) → ℕ) :
    cubeRootGroupCountCode sizes counts = counts 0 +
      (sizes 0 + 1) * cubeRootGroupCountCode (fun i => sizes i.succ) (fun i => counts i.succ) := by
  simp only [cubeRootGroupCountCode, List.ofFn_succ, List.foldr_cons]
/-- A regional table row encoding its group sizes, short blocks, marked coordinates, multiplier and two cost budgets. -/
structure CubeRoot31MarkRow where
  groupSizes : List ℕ
  shortBits : ℕ
  markBits : ℕ
  coefficient : ℤ
  directUnits : ℕ
  compensationUnits : ℕ
  group : Fin 18
  deriving DecidableEq, Repr

namespace CubeRoot31MarkRow
/-- Counts selected labels in a consecutive interval starting at offset. -/
private def countSelected (offset size : ℕ) (selected : ℕ → Bool) : ℕ :=
  ((List.range size).filter fun j => selected (offset + j)).length

/-- Within a group, the short/long predicate depends only on the number
of selected labels. The radices are one more than the group sizes. -/
private def groupCode (selected : ℕ → Bool) (offset : ℕ) : List ℕ → ℕ
  | [] => 0
  | size :: rest =>
    countSelected offset size selected + (size + 1) * groupCode selected (offset + size) rest
/-- Encodes a selected block by its bitmask or by its counts in the row's consecutive groups. -/
def blockCode (r : CubeRoot31MarkRow) (k : ℕ) (selected : ℕ → Bool) : ℕ :=
  if r.groupSizes.isEmpty then
    ((List.range k).map fun j => if selected j then 2^j else 0).sum
  else groupCode selected 0 r.groupSizes
/-- The recursive code of a selected subset equals its mixed-radix code from the per-group counts. -/
private theorem groupCode_eq_groupCountCode (selected : ℕ → Bool) (offset : ℕ) (sizes : List ℕ) :
    groupCode selected offset sizes = cubeRootGroupCountCode sizes.get fun i =>
      countSelected (offset + (sizes.take i.val).sum) (sizes.get i) selected := by
  induction sizes generalizing offset with
  | nil => rfl
  | cons size rest ih =>
    rw [groupCode, cubeRootGroupCountCode_succ, ih]
    simp only [Fin.val_zero, List.take_zero, List.sum_nil, Nat.add_zero, List.get_cons_zero,
      Fin.val_succ, List.take_succ_cons, List.sum_cons, List.get_cons_succ', Nat.add_assoc]

/-- A grouped row uses the number of selected labels in each consecutive
interval as its mixed-radix digits. -/
theorem blockCode_eq_groupCountCode (r : CubeRoot31MarkRow) (k : ℕ) (selected : ℕ → Bool)
    {sizes : List ℕ} (hSizes : r.groupSizes = sizes) (hSizesNe : sizes ≠ []) :
    r.blockCode k selected = cubeRootGroupCountCode sizes.get fun i =>
      ((List.range (sizes.get i)).filter fun j => selected ((sizes.take i.val).sum + j)).length := by
  rw [blockCode, hSizes]
  have hEmpty : sizes.isEmpty = false := by simpa using hSizesNe
  simp only [hEmpty, Bool.false_eq_true, ite_false, groupCode_eq_groupCountCode, countSelected, zero_add]
/-- Set of labels selected by the row's marking bitmask. -/
def marks (r : CubeRoot31MarkRow) (k : ℕ) : Finset (Fin k) :=
  Finset.univ.filter fun i => r.markBits.testBit i.val
/-- Reads the short-block flag at the code of a particular subset. -/
def shortBlock (r : CubeRoot31MarkRow) {k : ℕ} (S : Finset (Fin k)) : Bool :=
  r.shortBits.testBit (r.blockCode k fun j => if h : j < k then decide (⟨j, h⟩ ∈ S) else false)
/-- The nonempty subsets marked short by this row. -/
def pattern (r : CubeRoot31MarkRow) (k : ℕ) : Finset (Finset (Fin k)) :=
  (cubeRootNonemptyBlocks k).filter (fun S => r.shortBlock S = true)
/-- The row's decoded short-block family is a valid block pattern. -/
theorem pattern_valid (r : CubeRoot31MarkRow) (k : ℕ) : r.pattern k ∈ cubeRootBlockPatterns k :=
  Finset.mem_powerset.mpr (Finset.filter_subset _ _)
/-- Checks group sizes, mark indices and the long complementary block, including the distinguished unmarked quartic row. -/
def admissible (r : CubeRoot31MarkRow) (k : ℕ) : Prop :=
  (r.groupSizes = [] ∨ (0 ∉ r.groupSizes ∧ r.groupSizes.sum = k)) ∧ r.markBits < 2^k ∧
    if r.markBits = 0 then k = 4 ∧ r.coefficient = -6 else
      (r.marks k).Nonempty ∧ (r.marks k) ≠ Finset.univ ∧
        r.shortBlock (Finset.univ \ r.marks k) = false
/-- Decides the admissibility of the group sizes and mark mask, including the unmarked quartic case. -/
instance (r : CubeRoot31MarkRow) (k : ℕ) : Decidable (r.admissible k) := by
  unfold admissible
  infer_instance

/-- The finite check of the complement bit suffices on the whole region. -/
theorem mark_long (r : CubeRoot31MarkRow) {k : ℕ} (hRow : r.admissible k) (hm : r.markBits ≠ 0)
    (p : CubeRootParameters .saving31Over200) {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p (r.pattern k)) :
    p.upper ≤ roughBlockScale θ (Finset.univ \ r.marks k) := by
  have hh := hRow.2.2
  rw [ite_eq_right hm] at hh
  have hRest : (Finset.univ \ r.marks k).Nonempty := by
    by_contra! h
    exact hh.2.1 ((Finset.sdiff_eq_empty_iff_subset.mp h).antisymm (Finset.subset_univ _)).symm
  have hLong : Finset.univ \ r.marks k ∉ r.pattern k := by
    simp only [pattern, Finset.mem_filter, hh.2.2, Bool.false_eq_true, and_false, not_false_eq_true]
  simpa only [ite_eq_right hLong] using hθ.2.2.2 _ (mem_cubeRootNonemptyBlocks.mpr hRest)

end CubeRoot31MarkRow
end LeanGoldbach
