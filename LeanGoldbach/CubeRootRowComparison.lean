/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSmallRegions
import LeanGoldbach.CubeRootActualMajor
import LeanGoldbach.CubeRootMarkedDeletionSampling

/-! The finite marked comparison built from the rows of the 31/200 table. -/

noncomputable section

open Finset
open scoped ContDiff

namespace LeanGoldbach

/-- Store the dimension after eliminating one coordinate. Thus the row arity is d+1. -/
def cubeRoot31SignedRows (part : RoughLogPart) : List (ℕ × CubeRoot31MarkRow) :=
  ((List.range 28).flatMap (fun d => (cubeRoot31MarkRows (d+1)).map (fun r => (d,r)))).filter
    (fun a => match part with
      | .positive => decide (0 < a.2.coefficient)
      | .negative => decide (a.2.coefficient < 0))
/-- Recovers the arity range, table membership and coefficient sign of a signed row. -/
theorem cubeRoot31SignedRows_mem {part : RoughLogPart} {d : ℕ} {r : CubeRoot31MarkRow}
    (h : (d,r) ∈ cubeRoot31SignedRows part) :
    d+1 < 29 ∧ r ∈ cubeRoot31MarkRows (d+1) ∧
      (match part with | .positive => 0 < r.coefficient | .negative => r.coefficient < 0) := by
  obtain ⟨hs, hSign⟩ := List.mem_filter.mp h
  obtain ⟨d', hd, hs⟩ := List.mem_flatMap.mp hs
  obtain ⟨r', hr, he⟩ := List.mem_map.mp hs
  cases he
  refine ⟨by have := List.mem_range.mp hd; omega, hr, ?_⟩
  cases part <;> simpa using hSign

/-- A marked weight for one raw table window; the mark covers its central discrete coefficients. -/
structure CubeRoot31RowMark (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η)
    (part : RoughLogPart) (d : ℕ) (r : CubeRoot31MarkRow) where
  mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ
  nonneg : ∀ k I θ, 0 ≤ mark k I θ
  shape : CubeRootSamplingMark p mark
  covers : ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) →
    (n : ℝ) ≤ 2*x.X → Squarefree n → cubeRootWindowCoefficient x p part (r.directWindow d p hη) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent mark n
/-- Every signed row admits a compensation mark covering its direct window. -/
theorem cubeRoot31RowMark_nonempty (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η)
    {part : RoughLogPart} {d : ℕ} {r : CubeRoot31MarkRow} (h : (d,r) ∈ cubeRoot31SignedRows part) :
    Nonempty (CubeRoot31RowMark p hη part d r) := by
  obtain ⟨hd,hr,hSign⟩ := cubeRoot31SignedRows_mem h
  have hAdm := cubeRoot31MarkRow_admissible (k := ⟨d+1,hd⟩) hr
  by_cases hZero : r.markBits = 0
  · obtain ⟨hk,hCoeff⟩ := (ite_eq_left hZero ▸ hAdm.2.2)
    change d+1 = 4 at hk
    have he : d = 3 := by omega
    subst d
    cases part with
    | positive => change 0 < r.coefficient at hSign; omega
    | negative =>
      exact ⟨⟨cubeRootQuarticMarkWeight p, cubeRootQuarticMarkWeight_nonneg p, .quartic,
        eventually_cubeRoot31_selectedQuarticRow_covers hr p hη⟩⟩
  · obtain ⟨w,hSmooth,hRange,_,_,Y,hY,hCover⟩ := eventually_cubeRoot31_selectedRow_covers hd hr hZero p hη
      (by norm_num : (0:ℝ) < 1) isOpen_univ (Set.subset_univ _)
    let A := part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ)
    have hA : 0 ≤ A := part.multiplier_nonneg _
    have hMark : (r.marks (d+1)).Nonempty := ((ite_eq_right hZero ▸ hAdm.2.2)).1
    have hW (a) : A * w a ∈ Set.Icc 0 A :=
      ⟨mul_nonneg hA (hRange a).1, mul_le_of_le_one_right hA (hRange a).2⟩
    refine ⟨⟨cubeRootProjectedMarkWeight (fun a => A * w a),
      cubeRootProjectedMarkWeight_nonneg (fun a => (hW a).1),
      .projected _ (card_pos.mpr hMark) (contDiff_const.mul hSmooth) hA (fun a => ?_),
      Y, hY, fun x n hx hlo hhi hSq => hCover x n hx hlo hhi hSq part⟩⟩
    simpa only [abs_of_nonneg (hW a).1] using (hW a).2

/-- On overlapping smooth supports, use the fraction left by the earlier rows.
The remaining product is exactly the boundary window. -/
private def residual (f : ℕ → ℝ) (n : ℕ) : ℝ := ∏ i ∈ range n, (1 - f i)
/-- The successive windows weighted by their residuals and the final residual sum to one. -/
private theorem residual_partition (f : ℕ → ℝ) (n : ℕ) :
    (∑ i ∈ range n, f i * residual f i) + residual f n = 1 := by
  induction n with
  | zero => simp [residual]
  | succ n ih =>
    rw [sum_range_succ, show residual f (n+1) = residual f n * (1 - f n) from prod_range_succ _ n]
    linarith only [ih]
/-- The residual after any finite sequence of unit-interval windows stays in the unit interval. -/
private theorem residual_bounds {f : ℕ → ℝ} (hf : ∀ i, f i ∈ Set.Icc 0 1) (n : ℕ) :
    residual f n ∈ Set.Icc 0 1 := by
  exact ⟨prod_nonneg (fun i _ => sub_nonneg.mpr (hf i).2), prod_le_one₀
    (fun i _ => sub_nonneg.mpr (hf i).2) (fun i _ => sub_le_self _ (hf i).1)⟩

variable {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η} {part : RoughLogPart}
/-- A choice of a compensation mark for every row in the list for one sign. -/
def CubeRoot31RowMarks (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) (part : RoughLogPart) :=
  (i : Fin (cubeRoot31SignedRows part).length) → CubeRoot31RowMark p hη part
    ((cubeRoot31SignedRows part).get i).1 ((cubeRoot31SignedRows part).get i).2
/-- Constructs a simultaneous choice of compensation marks for all rows of either sign. -/
theorem cubeRoot31RowMarks_nonempty (p : CubeRootParameters .saving31Over200) {η : ℝ}
    (hη : 0 < η) (part : RoughLogPart) : Nonempty (CubeRoot31RowMarks p hη part) :=
  ⟨fun i => (cubeRoot31RowMark_nonempty p hη ((cubeRoot31SignedRows part).get_mem i)).some⟩

namespace CubeRoot31RowMarks
/-- The indexed direct row window, extended by zero outside the signed row list. -/
private def rawWindow (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) (part : RoughLogPart)
    (i k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) : ℝ :=
  if hi : i < (cubeRoot31SignedRows part).length then
    let a := (cubeRoot31SignedRows part).get ⟨i,hi⟩
    a.2.directWindow a.1 p hη k j θ else 0
/-- Each raw row window takes values between zero and one. -/
private theorem raw_bounds (i k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    rawWindow p hη part i k j θ ∈ Set.Icc 0 1 := by
  unfold rawWindow
  split_ifs with hi
  · let a := (cubeRoot31SignedRows part).get ⟨i,hi⟩
    have h := a.2.directWindow_bounds a.1 p hη k j θ
    refine ⟨h.1, h.2.trans ?_⟩
    by_cases hk : k = a.1+1
    · subst k
      rw [cubeRootOrderedRegionWindow_same]
      exact cubeRootOrderedPatternWindow_le_one p (a.2.pattern_valid _) _
    · simp [cubeRootOrderedRegionWindow, hk]
  · exact ⟨le_rfl, zero_le_one⟩
/-- A raw row window is smooth in the tuple coordinates. -/
private theorem raw_smooth (i k : ℕ) (j : Fin k → ℕ) : ContDiff ℝ ∞ (rawWindow p hη part i k j) := by
  unfold rawWindow
  split_ifs
  · apply CubeRoot31MarkRow.contDiff_directWindow
  · exact contDiff_const
/-- The residual of the first n raw windows is smooth in the tuple coordinates. -/
private theorem residual_smooth (n k : ℕ) (j : Fin k → ℕ) :
    ContDiff ℝ ∞ (fun θ => residual (fun i => rawWindow p hη part i k j θ) n) :=
  contDiff_prod (fun i _ => contDiff_const.sub (raw_smooth i k j))
/-- The selected compensation mark at a row index, extended by zero outside the list. -/
private def markAt (W : CubeRoot31RowMarks p hη part) (i : ℕ) : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ :=
  if hi : i < (cubeRoot31SignedRows part).length then (W ⟨i,hi⟩).mark else fun _ _ _ => 0
/-- Each extended row mark has a permitted sampling shape. -/
private theorem markAt_shape (W : CubeRoot31RowMarks p hη part) (i : ℕ) : CubeRootSamplingMark p (markAt W i) := by
  by_cases hi : i < (cubeRoot31SignedRows part).length
  · simpa only [markAt, dite_eq_left hi] using (W ⟨i,hi⟩).shape
  · simpa only [markAt, dite_eq_right hi] using (CubeRootSamplingMark.zero (p := p))
/-- The marked side formed from the signed row windows, their successive residuals and the chosen compensation marks. -/
def side (W : CubeRoot31RowMarks p hη part) : CubeRootMarkedSide ℕ where
  modes := range (cubeRoot31SignedRows part).length
  window i k j θ := rawWindow p hη part i k j θ * residual (fun l => rawWindow p hη part l k j θ) i
  boundary k j θ := residual (fun l => rawWindow p hη part l k j θ) (cubeRoot31SignedRows part).length
  mark := markAt W
  window_nonneg i k j θ := mul_nonneg (raw_bounds i k j θ).1 (residual_bounds (fun l => raw_bounds l k j θ) i).1
  boundary_nonneg k j θ := (residual_bounds (fun l => raw_bounds l k j θ) _).1
  mark_nonneg i k I θ := by unfold markAt; split_ifs with h; exacts [(W ⟨_,h⟩).nonneg k I θ, le_rfl]
  partition k j θ := residual_partition _ _
  measurable_window i k j := ((raw_smooth i k j).mul (residual_smooth i k j)).continuous.measurable
  measurable_boundary k j := (residual_smooth _ k j).continuous.measurable
  measurable_mark i k I := ((markAt_shape W i).contDiff k I).continuous.measurable
  modeDensityBound i := if hi : i < (cubeRoot31SignedRows part).length then
    (((cubeRoot31SignedRows part).get ⟨i,hi⟩).2.directUnits : ℝ) / 10^12 else 0
  markDensityBound i := if hi : i < (cubeRoot31SignedRows part).length then
    (((cubeRoot31SignedRows part).get ⟨i,hi⟩).2.compensationUnits : ℝ) / 10^12 else 0
/-- Every mark used by the assembled side has a permitted sampling shape. -/
theorem side_shape (W : CubeRoot31RowMarks p hη part) (i : ℕ) :
    CubeRootSamplingMark p (W.side.mark i) := markAt_shape W i
/-- The assembled row side has smooth window, mark and boundary weights. -/
theorem side_smooth (W : CubeRoot31RowMarks p hη part) : W.side.SmoothWeights :=
  ⟨fun i _ => ⟨fun k j => (raw_smooth i k j).mul (residual_smooth i k j), (W.side_shape i).contDiff⟩,
    fun k j => residual_smooth _ k j⟩
/-- A window of the assembled side is bounded by the row's original direct window. -/
theorem side_window_le_raw (W : CubeRoot31RowMarks p hη part)
    (i : Fin (cubeRoot31SignedRows part).length) (k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    let a := (cubeRoot31SignedRows part).get i
    W.side.window i k j θ ≤ a.2.directWindow a.1 p hη k j θ := by
  intro a
  refine (mul_le_of_le_one_right (raw_bounds (p := p) (hη := hη) (part := part) i k j θ).1
    (residual_bounds (fun l => raw_bounds l k j θ) i).2).trans_eq ?_
  simp [rawWindow, i.isLt, a]
/-- At each valid index the assembled side uses the selected row mark. -/
theorem side_mark_at (W : CubeRoot31RowMarks p hη part)
    (i : Fin (cubeRoot31SignedRows part).length) : W.side.mark i = (W i).mark :=
  dite_eq_left i.isLt
/-- Eventually each mode's discrete window coefficient on the central squarefree range is bounded by its compensation coefficient. -/
theorem side_covers (W : CubeRoot31RowMarks p hη part) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X →
      Squarefree n → ∀ i ∈ W.side.modes, cubeRootWindowCoefficient x p part (W.side.window i) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (W.side.mark i) n := by
  have hEach : ∀ᶠ Y : ℝ in Filter.atTop, ∀ i ∈ W.side.modes, ∀ (x : Scale) (n : ℕ), Y ≤ x.X →
      x.X / x.log^8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X → Squarefree n →
      cubeRootWindowCoefficient x p part (W.side.window i) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (W.side.mark i) n := by
    apply (Filter.eventually_all_finset _).mpr
    intro i hi
    obtain hlt := mem_range.mp hi
    obtain ⟨Y, _, hCover⟩ := (W ⟨i,hlt⟩).covers
    filter_upwards [Filter.eventually_ge_atTop Y] with Z hZ x n hx hlo hhi hSq
    rw [W.side_mark_at ⟨i,hlt⟩]
    exact (cubeRootWindowCoefficient_le_of_window_le x p part (W.side_window_le_raw ⟨i,hlt⟩) n).trans
      (hCover x n (hZ.trans hx) hlo hhi hSq)
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp ((Filter.eventually_ge_atTop (2:ℝ)).and hEach)
  exact ⟨Y, (hY Y le_rfl).1, fun x n hx hlo hhi hSq i hi => (hY Y le_rfl).2 i hi x n hx hlo hhi hSq⟩

end CubeRoot31RowMarks
end LeanGoldbach
