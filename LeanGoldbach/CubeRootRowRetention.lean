/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRowComparison
import LeanGoldbach.CubeRootDensityBudget

/-! The eighteen-group density budget for the actual row comparison. -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- Read the group of the row at an active natural-number mode index. -/
def cubeRoot31SignedRowGroup (part : RoughLogPart) (i : ℕ) : Fin 18 :=
  if hi : i < (cubeRoot31SignedRows part).length then
    ((cubeRoot31SignedRows part).get ⟨i, hi⟩).2.group else 0
/-- Filtering signed rows by group and dropping the dimension labels recovers the group's table rows. -/
private theorem signedRows_filter_map (part : RoughLogPart) (g : Fin 18) :
    ((cubeRoot31SignedRows part).filter fun a => a.2.group == g).map Prod.snd =
      cubeRoot31MarkRowsInGroup part g := by
  let L := (List.range 28).flatMap (fun d => (cubeRoot31MarkRows (d + 1)).map (fun r => (d, r)))
  let P (r : CubeRoot31MarkRow) := r.group == g &&
    match part with
    | .positive => decide (0 < r.coefficient)
    | .negative => decide (r.coefficient < 0)
  have hRows : L.map Prod.snd = (List.range 29).flatMap cubeRoot31MarkRows := by
    dsimp only [L]
    rw [List.map_flatMap, show List.range 29 = 0 :: (List.range 28).map Nat.succ from List.range_succ_eq_map,
      List.flatMap_cons, List.flatMap_map]
    simp only [show cubeRoot31MarkRows 0 = [] from rfl, List.nil_append, List.map_map, Function.comp_def]
    simp
  change ((L.filter (fun a => match part with
    | .positive => decide (0 < a.2.coefficient)
    | .negative => decide (a.2.coefficient < 0))).filter (fun a => a.2.group == g)).map Prod.snd = _
  rw [List.filter_filter]
  change (L.filter (P ∘ Prod.snd)).map Prod.snd = _
  rw [← List.filter_map, hRows]
  rfl
/-- Summing contributions masked by a group indicator equals summing over the matching rows. -/
private theorem sum_filter_indicators {α R : Type*} [AddCommMonoid R] (rows : List α)
    (group : α → Fin 18) (g : Fin 18) (f : α → R) :
    (rows.map (fun a => if group a = g then f a else 0)).sum =
      ((rows.filter fun a => group a == g).map f).sum := by
  induction rows with
  | nil => rfl
  | cons a rows ih => by_cases h : group a = g <;> simp [h, ih]
/-- Rewrites the group-restricted sum over row indices as a sum over the filtered list. -/
private theorem sum_range_filtered_get {α R : Type*} [AddCommMonoid R] (rows : List α)
    (group : α → Fin 18) (g : Fin 18) (f : α → R) :
    (∑ i ∈ range rows.length,
      if hi : i < rows.length then (if group (rows.get ⟨i, hi⟩) = g then f (rows.get ⟨i, hi⟩) else 0) else 0) =
      ((rows.filter fun a => group a == g).map f).sum := by
  calc
    _ = ∑ i : Fin rows.length, if group (rows.get i) = g then f (rows.get i) else 0 := by
      rw [← Fin.sum_univ_eq_sum_range]
      exact Finset.sum_congr rfl fun i _ => dite_eq_left i.isLt
    _ = (rows.map (fun a => if group a = g then f a else 0)).sum := by
      let F (a : α) := if group a = g then f a else 0
      rw [← List.sum_ofFn]
      change (List.ofFn (F ∘ rows.get)).sum = (rows.map F).sum
      rw [← List.map_ofFn, List.ofFn_get]
    _ = _ := sum_filter_indicators rows group g f
/-- Expresses the density charged to a group as its total tabulated units divided by a trillion. -/
private theorem groupDensity_eq_units (part : RoughLogPart) (g : Fin 18) (units : CubeRoot31MarkRow → ℕ)
    (weight : ℕ → ℝ) (hWeight : ∀ i : Fin (cubeRoot31SignedRows part).length,
      weight i = (units ((cubeRoot31SignedRows part).get i).2 : ℝ) / 10 ^ 12) :
    cubeRootGroupDensity (range (cubeRoot31SignedRows part).length) (cubeRoot31SignedRowGroup part) weight g =
      (((cubeRoot31MarkRowsInGroup part g).map units).sum : ℝ) / 10 ^ 12 := by
  let rows := cubeRoot31SignedRows part
  let u (i : ℕ) : ℕ := if hi : i < rows.length then
    if (rows.get ⟨i, hi⟩).2.group = g then units (rows.get ⟨i, hi⟩).2 else 0 else 0
  have hSum : (∑ i ∈ range rows.length, u i) = ((cubeRoot31MarkRowsInGroup part g).map units).sum := by
    rw [sum_range_filtered_get rows (fun a => a.2.group) g (fun a => units a.2)]
    change ((rows.filter (fun a => a.2.group == g)).map (units ∘ Prod.snd)).sum = _
    rw [← List.map_map, signedRows_filter_map]
  calc
    _ = ((∑ i ∈ range rows.length, u i : ℕ) : ℝ) / 10 ^ 12 := by
      rw [cubeRootGroupDensity, Finset.sum_filter, Nat.cast_sum, Finset.sum_div]
      refine Finset.sum_congr rfl fun i hi => ?_
      have hlt := mem_range.mp hi
      rw [hWeight ⟨i, hlt⟩]
      simp only [cubeRoot31SignedRowGroup, u, rows, dite_eq_left hlt]
      split_ifs <;> simp
    _ = _ := by rw [hSum]
/-- Inflating integer charges by a factor of 10001/10000 gives an upper bound for the original charge. -/
private theorem units_le_inflated (n : ℕ) :
    (n : ℝ) / 10 ^ 12 ≤ ((10001 * n : ℕ) : ℝ) / 10 ^ 16 := by
  rw [Nat.cast_mul, div_le_div_iff₀ (by positivity) (by positivity)]
  norm_num
  nlinarith only [Nat.cast_nonneg (α := ℝ) n]

namespace CubeRoot31RowMarks

variable {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η} {part : RoughLogPart}

/-- Each group of active row indices inherits the two caps from the certified row sums. -/
theorem group_density_caps (W : CubeRoot31RowMarks p hη part) (g : Fin 18) :
    cubeRootGroupDensity W.side.modes (cubeRoot31SignedRowGroup part) W.side.modeDensityBound g ≤
      cubeRoot31GroupedDirectCap part g ∧
    cubeRootGroupDensity W.side.modes (cubeRoot31SignedRowGroup part) W.side.markDensityBound g ≤
      cubeRoot31GroupedCompensationCap part g := by
  obtain ⟨hDirect, hComp⟩ := cubeRoot31MarkRows_group_caps part g
  constructor
  · change cubeRootGroupDensity (range (cubeRoot31SignedRows part).length) (cubeRoot31SignedRowGroup part)
      W.side.modeDensityBound g ≤ _
    rw [groupDensity_eq_units part g CubeRoot31MarkRow.directUnits W.side.modeDensityBound
      (fun i => dite_eq_left i.isLt), cubeRoot31GroupedDirectCap, ← hDirect]
    exact units_le_inflated _
  · change cubeRootGroupDensity (range (cubeRoot31SignedRows part).length) (cubeRoot31SignedRowGroup part)
      W.side.markDensityBound g ≤ _
    rw [groupDensity_eq_units part g CubeRoot31MarkRow.compensationUnits W.side.markDensityBound
      (fun i => dite_eq_left i.isLt), cubeRoot31GroupedCompensationCap, ← hComp]
    exact units_le_inflated _

/-- The actual row-indexed sides supply the required retained proportion with the fixed loss. -/
theorem retention_le (Wpos : CubeRoot31RowMarks p hη .positive) (Wneg : CubeRoot31RowMarks p hη .negative) :
    CubeRootCase.retention .saving31Over200 ≤
      cubeRootRetention Wpos.side.modes Wneg.side.modes Wpos.side.modeDensityBound Wpos.side.markDensityBound
        Wneg.side.modeDensityBound Wneg.side.markDensityBound
        ((cubeRoot31RationalBudget.negativeLower : ℝ) - 1 / 10000) - 1 / 1000 := by
  refine cubeRoot31_retention_le_of_groupedDensityCaps Wpos.side.modes Wneg.side.modes
    (cubeRoot31SignedRowGroup .positive) (cubeRoot31SignedRowGroup .negative)
    Wpos.side.modeDensityBound Wpos.side.markDensityBound Wneg.side.modeDensityBound Wneg.side.markDensityBound
    (fun i _ => ?_) (fun i _ => ?_) (fun g => (Wpos.group_density_caps g).1) (fun g => (Wpos.group_density_caps g).2)
    (fun g => (Wneg.group_density_caps g).1) (fun g => (Wneg.group_density_caps g).2) le_rfl le_rfl
  · simp only [side]; split_ifs <;> positivity
  · simp only [side]; split_ifs <;> positivity

end CubeRoot31RowMarks

end LeanGoldbach
