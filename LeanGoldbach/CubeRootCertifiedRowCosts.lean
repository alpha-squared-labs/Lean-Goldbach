/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupedDirectCosts
import LeanGoldbach.CubeRootSevenDirectDensity
import LeanGoldbach.CubeRootEightDirectDensity
import LeanGoldbach.CubeRootNineDirectDensity
import LeanGoldbach.CubeRootSixSimplexDensity
import LeanGoldbach.CubeRootRowComparison
import LeanGoldbach.CubeRootWindowDensityPartition

/-! Install the certified final-row mark and reduce the full row bounds to the remaining costs. -/

noncomputable section

open Finset
open scoped ContDiff

namespace LeanGoldbach

variable {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η} {part : RoughLogPart}
/-- Every row at arity 26 has a nonempty set of marks and a negative coefficient. -/
private theorem lastRow_data {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26) :
    0 < (r.marks 26).card ∧ r.coefficient < 0 := by
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  decide +kernel
/-- The specific negative-side mark paying for the last, 26-atom row. -/
private def certifiedLastMark {d : ℕ} {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (hp : part = .negative) (hd : d = 25) :
    CubeRoot31RowMark p hη part d r := by
  subst part
  subst d
  let h := cubeRoot31_lastRow_cover_and_density p hr hη
  let w := h.choose
  have hW := h.choose_spec
  refine ⟨cubeRootProjectedMarkWeight w, cubeRootProjectedMarkWeight_nonneg (fun a => (hW.2.1 a).1),
    .projected w (lastRow_data hr).1 hW.1 (abs_nonneg (r.coefficient : ℝ)) (fun a => ?_), hW.2.2.2⟩
  exact (abs_of_nonneg (hW.2.1 a).1).trans_le (hW.2.1 a).2
/-- The compensation density of the special last-row mark fits its recorded allowance. -/
private theorem certifiedLastMark_density {d : ℕ} {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (hp : part = .negative) (hd : d = 25)
    (x : Scale) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootMarkedDensity x p (certifiedLastMark (p := p) (hη := hη) hr hp hd).mark u ≤
      (x.damping u * roughProductWindow x u) * ((r.compensationUnits : ℝ) / 10^12) := by
  subst part
  subst d
  exact (cubeRoot31_lastRow_cover_and_density p hr hη).choose_spec.2.2.1 x u hu hScale
/-- The row selected from a signed index belongs to the table for its own arity. -/
private theorem rowAt_mem (i : Fin (cubeRoot31SignedRows part).length) :
    let a := (cubeRoot31SignedRows part).get i
    a.2 ∈ cubeRoot31MarkRows (a.1+1) :=
  (cubeRoot31SignedRows_mem ((cubeRoot31SignedRows part).get_mem i)).2.1

/-- Install the certified compensating weight on the last negative row.
Its coverage and sampling properties are part of the same row record. -/
def CubeRoot31RowMarks.completeLast (W : CubeRoot31RowMarks p hη part) : CubeRoot31RowMarks p hη part := by
  classical
  exact fun i =>
    if h : part = .negative ∧ ((cubeRoot31SignedRows part).get i).1 = 25 then
      certifiedLastMark (rowAt_mem i) h.1 h.2
    else W i
/-- Installing the special last-row mark leaves the positive-side family unchanged. -/
@[simp]
theorem CubeRoot31RowMarks.positive_completeLast (W : CubeRoot31RowMarks p hη .positive) :
    W.completeLast = W := by
  funext i
  simp [CubeRoot31RowMarks.completeLast]

/-- Compensating densities and the boundary term for a chosen system of marks. -/
def CubeRoot31RemainingRowCaps (W : CubeRoot31RowMarks p hη part) (τ : ℝ) : Prop :=
  ∃ Y : ℝ, ∀ (x : Scale) (u : ℝ), Y ≤ x.X → x.X / x.log^8 ≤ u → u ≤ 2*x.X →
    (∀ i : Fin (cubeRoot31SignedRows part).length,
      ((cubeRoot31SignedRows part).get i).1 ≠ 25 →
      cubeRootMarkedDensity x p (W.side.mark i) u ≤
        (W.side.markDensityBound i + τ) * dampedPositiveDensity x u) ∧
    cubeRootWindowDensity x p part W.side.boundary u ≤ τ * dampedPositiveDensity x u
/-- A row from a signed family with negative coefficient belongs to the negative side. -/
private theorem part_eq_negative_of_row {d : ℕ} {r : CubeRoot31MarkRow}
    (h : (d,r) ∈ cubeRoot31SignedRows part) (hNeg : r.coefficient < 0) : part = .negative := by
  have hSign := (cubeRoot31SignedRows_mem h).2.2
  cases part with
  | positive =>
    change 0 < r.coefficient at hSign
    omega
  | negative => rfl
/-- A row from a signed family with positive coefficient belongs to the positive side. -/
private theorem part_eq_positive_of_row {d : ℕ} {r : CubeRoot31MarkRow}
    (h : (d,r) ∈ cubeRoot31SignedRows part) (hPos : 0 < r.coefficient) : part = .positive := by
  have hSign := (cubeRoot31SignedRows_mem h).2.2
  cases part with
  | positive => rfl
  | negative =>
    change r.coefficient < 0 at hSign
    omega
/-- Bound the continuous window density of a certified row by its direct units with the allowed slack. -/
private theorem certifiedWindowDensity_le_units {d : ℕ} {r : CubeRoot31MarkRow}
    (hs : (d,r) ∈ cubeRoot31SignedRows part) (hd : d = 3 ∨ d = 4 ∨ d = 25)
    (x : Scale) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  have hr := (cubeRoot31SignedRows_mem hs).2.1
  rcases hd with rfl | rfl | rfl
  · have hNeg : r.coefficient < 0 := by
      simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
      subst r
      decide +kernel
    rw [part_eq_negative_of_row hs hNeg]
    exact r.quartic_windowDensity_le_units hr x p hη hu hScale
  · have hAll : (cubeRoot31MarkRows 5).all (fun row => decide (0 < row.coefficient)) = true := by
      decide +kernel
    have hPos : 0 < r.coefficient := of_decide_eq_true ((List.all_eq_true.mp hAll) r hr)
    rw [part_eq_positive_of_row hs hPos]
    exact r.five_windowDensity_le_units hr x p hη hu hScale
  · rw [part_eq_negative_of_row hs (lastRow_data hr).2]
    exact r.last_windowDensity_le_units hr x p hη hu hScale
/-- Absorb the product cutoff into the damped positive reference at the cost of the specified tolerance. -/
private theorem rowBound_le_damped (x : Scale) {u b τ : ℝ}
    (hu : 0 < u) (hb : 0 ≤ b) (hτ : 0 ≤ τ) :
    (x.damping u * roughProductWindow x u) * b ≤ (b + τ) * dampedPositiveDensity x u := by
  have hDamp : 0 ≤ x.damping u := Real.exp_nonneg _
  rw [dampedPositiveDensity, ite_eq_left hu]
  calc
    _ ≤ x.damping u * b := mul_le_mul_of_nonneg_right
      (mul_le_of_le_one_right hDamp (Real.smoothTransition.le_one _)) hb
    _ = b * x.damping u := mul_comm _ _
    _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hτ) hDamp

/-- The established low-arity direct bounds and last-row weight pay for the
remaining entries of the same central comparison. -/
theorem CubeRoot31RowMarks.central_caps_of_remaining (W : CubeRoot31RowMarks p hη part)
    (hCells : CubeRoot31ClosedCellsCover p) {τ : ℝ} (hτ : 0 ≤ τ) (h : CubeRoot31RemainingRowCaps W τ) :
    ∃ Y : ℝ, ∀ (x : Scale) (u : ℝ), Y ≤ x.X → x.X / x.log^8 ≤ u → u ≤ 2*x.X →
      (∀ i ∈ W.completeLast.side.modes,
        cubeRootWindowDensity x p part (W.completeLast.side.window i) u ≤
          (W.completeLast.side.modeDensityBound i + τ) * dampedPositiveDensity x u ∧
        cubeRootMarkedDensity x p (W.completeLast.side.mark i) u ≤
          (W.completeLast.side.markDensityBound i + τ) * dampedPositiveDensity x u) ∧
      cubeRootWindowDensity x p part W.completeLast.side.boundary u ≤ τ * dampedPositiveDensity x u := by
  classical
  obtain ⟨Y, hY⟩ := h
  obtain ⟨Z, _, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨max Y Z, fun x u hx hLo hHi => ?_⟩
  obtain ⟨hu, hScale⟩ := hCentral x u ((le_max_right _ _).trans hx) hLo hHi
  obtain ⟨hComp, hEdge⟩ := hY x u ((le_max_left _ _).trans hx) hLo hHi
  refine ⟨fun i hi => ?_, hEdge⟩
  let j : Fin (cubeRoot31SignedRows part).length := ⟨i, mem_range.mp hi⟩
  let a := (cubeRoot31SignedRows part).get j
  have hs : (a.1,a.2) ∈ cubeRoot31SignedRows part := (cubeRoot31SignedRows part).get_mem j
  have hUnitD : W.completeLast.side.modeDensityBound i = (a.2.directUnits : ℝ) / 10^12 :=
    dite_eq_left j.isLt
  have hUnitC : W.completeLast.side.markDensityBound i = (a.2.compensationUnits : ℝ) / 10^12 :=
    dite_eq_left j.isLt
  constructor
  · have hMono := cubeRootWindowDensity_le_of_window_le x p part
      (fun k => (W.completeLast.side_smooth.1 i hi).1 k _) (fun k => a.2.contDiff_directWindow a.1 p hη k _)
      (fun k θ => W.completeLast.side_window_le_raw j k _ θ) u
    have hPaid (hRaw : cubeRootWindowDensity x p part (a.2.directWindow a.1 p hη) u ≤
        (x.damping u * roughProductWindow x u) * ((a.2.directUnits : ℝ) / 10^12)) :
        cubeRootWindowDensity x p part (W.completeLast.side.window i) u ≤
          (W.completeLast.side.modeDensityBound i + τ) * dampedPositiveDensity x u := by
      rw [hUnitD]
      exact hMono.trans (hRaw.trans (rowBound_le_damped x (zero_lt_one.trans hu) (by positivity) hτ))
    by_cases hd : a.1 = 3 ∨ a.1 = 4 ∨ a.1 = 25
    · exact hPaid (certifiedWindowDensity_le_units (hη := hη) hs hd x hu hScale)
    obtain ⟨hArity, hMem, _⟩ := cubeRoot31SignedRows_mem hs
    by_cases hSix : a.1 = 5
    · apply hPaid
      rw [hSix] at hMem ⊢
      exact CubeRoot31MarkRow.six_windowDensity_le_units hMem x p part hη hu hScale
    by_cases hSeven : a.1 = 6
    · apply hPaid
      rw [hSeven] at hMem ⊢
      exact CubeRoot31MarkRow.seven_windowDensity_le_units hMem x p part hη hu hScale
    by_cases hEight : a.1 = 7
    · apply hPaid
      rw [hEight] at hMem ⊢
      exact CubeRoot31MarkRow.eight_windowDensity_le_units hMem x p part hη hu hScale
    by_cases hNine : a.1 = 8
    · apply hPaid
      rw [hNine] at hMem ⊢
      exact CubeRoot31MarkRow.nine_windowDensity_le_units hMem x p part hη hu hScale
    have hMin : 3 ≤ a.1 := by
      by_contra! hh
      obtain ⟨d,r⟩ := a
      dsimp only at hh hMem
      interval_cases d <;> simp [cubeRoot31MarkRows] at hMem
    have hTen : 10 ≤ a.1+1 := by omega
    by_cases hMiddle : a.1+1 ≤ 21
    · exact hPaid (a.2.grouped_windowDensity_le_units (mem_Icc.mpr ⟨hTen, hMiddle⟩)
        hMem x p hCells part hη hu hScale)
    have hUpper : a.1+1 ≤ 25 := by
      by_contra! hHigh
      have hLast : a.1+1 = 27 ∨ a.1+1 = 28 := by omega
      rcases hLast with he | he <;> rw [he] at hMem <;> simp [cubeRoot31MarkRows] at hMem
    exact hPaid (a.2.windowDensity_le_units_of_floorPays a.1 (by unfold groupedMaxAtoms; omega) hMem
      (CubeRoot31MarkRow.floorPays_of_22_to_25 (mem_Icc.mpr ⟨by omega, hUpper⟩) hMem) x p hCells part hη hu hScale)
  · rw [show i = (j : ℕ) from rfl, W.completeLast.side_mark_at j]
    by_cases hd : a.1 = 25
    · have hr : a.2 ∈ cubeRoot31MarkRows (a.1+1) := rowAt_mem j
      have hLast : a.2 ∈ cubeRoot31MarkRows 26 := by simpa only [hd] using hr
      have hp := part_eq_negative_of_row hs (lastRow_data hLast).2
      have hChoose : part = .negative ∧ ((cubeRoot31SignedRows part).get j).1 = 25 := ⟨hp, hd⟩
      have hComplete : W.completeLast j = certifiedLastMark hr hp hd := by
        simp only [CubeRoot31RowMarks.completeLast, dite_eq_left hChoose]
      rw [hComplete, hUnitC]
      exact (certifiedLastMark_density (hη := hη) hr hp hd x hu hScale).trans
        (rowBound_le_damped x (zero_lt_one.trans hu) (by positivity) hτ)
    · have hChoose : ¬ (part = .negative ∧ ((cubeRoot31SignedRows part).get j).1 = 25) :=
        fun h => hd h.2
      have hComplete : W.completeLast j = W j := by
        simp only [CubeRoot31RowMarks.completeLast, dite_eq_right hChoose]
      rw [hComplete, ← W.side_mark_at j]
      exact hComp j hd

end LeanGoldbach
